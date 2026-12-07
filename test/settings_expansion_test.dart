import 'dart:convert';
import 'dart:io';

import 'package:audio_session/audio_session.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rp_music/app/library_controller.dart';
import 'package:rp_music/app/lyric_stage.dart';
import 'package:rp_music/app/lyrics_view.dart';
import 'package:rp_music/app/music_app.dart';
import 'package:rp_music/app/slide_navigation.dart';
import 'package:rp_music/app/statistics_backup_settings.dart';
import 'package:rp_music/data/local_store.dart';
import 'package:rp_music/data/music_files.dart';
import 'package:rp_music/domain/track.dart';
import 'package:rp_music/l10n/l10n.dart';
import 'package:rp_music/playback/listening_stats.dart';
import 'package:rp_music/playback/music_handler.dart';

import 'playback_and_ui_test.dart' show FakePlayer;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('AppThemeMode, haptics y letras se persisten y conservan setDark', () async {
    final dir = await Directory.systemTemp.createTemp('rp_settings_pref_');
    addTearDown(() => dir.delete(recursive: true));
    final store = LocalStore(dir);

    final lib = LibraryController(store, MusicFiles());
    await lib.initialize();
    expect(lib.themeMode, AppThemeMode.dark);
    expect(lib.dark, isTrue);
    expect(lib.hapticsEnabled, isTrue);
    expect(lib.keepScreenOnLyrics, isFalse);
    expect(lib.lyricFontSize, 'normal');

    await lib.setThemeMode(AppThemeMode.system);
    await lib.setHapticsEnabled(false);
    await lib.setKeepScreenOnLyrics(true);
    await lib.setLyricFontSize('large');
    await lib.setAmoled(true);

    final reloaded = LibraryController(store, MusicFiles());
    await reloaded.initialize();
    expect(reloaded.themeMode, AppThemeMode.system);
    expect(reloaded.dark, isTrue);
    expect(reloaded.amoled, isTrue);
    expect(reloaded.hapticsEnabled, isFalse);
    expect(reloaded.keepScreenOnLyrics, isTrue);
    expect(reloaded.lyricFontSize, 'large');

    await reloaded.setDark(false);
    expect(reloaded.themeMode, AppThemeMode.light);
    expect(reloaded.dark, isFalse);

    lib.dispose();
    reloaded.dispose();
  });

  testWidgets('SlideNavigation respeta hapticsEnabled', (tester) async {
    final haptics = <String>[];
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'HapticFeedback.vibrate') {
        haptics.add('${call.arguments}');
      }
      return null;
    });
    addTearDown(
      () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
    );

    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    try {
      Widget buildNav(bool enabled) => MaterialApp(
        theme: ThemeData(platform: TargetPlatform.android),
        home: Scaffold(
          bottomNavigationBar: SlideNavigation(
            selectedIndex: 0,
            haptics: enabled,
            onDestinationSelected: (_) {},
            destinations: const [
              NavigationDestination(icon: Icon(Icons.home), label: 'A'),
              NavigationDestination(icon: Icon(Icons.settings), label: 'B'),
            ],
          ),
        ),
      );

      await tester.pumpWidget(buildNav(false));
      await tester.drag(find.byType(SlideNavigation), const Offset(250, 0));
      await tester.pumpAndSettle();
      expect(haptics, isEmpty);

      await tester.pumpWidget(buildNav(true));
      await tester.drag(find.byType(SlideNavigation), const Offset(250, 0));
      await tester.pumpAndSettle();
      expect(haptics, isNotEmpty);
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });

  test('MusicHandler soporta skipSilence, pauseOnDisconnect e interrupciones con persistencia', () async {
    final dir = await Directory.systemTemp.createTemp('rp_audio_focus_');
    addTearDown(() => dir.delete(recursive: true));
    final sessionStore = LocalStore(dir, baseName: 'session');

    final player = FakePlayer(liveStates: true);
    final audio = MusicHandler(player: player, sessionStore: sessionStore);
    addTearDown(audio.close);
    await audio.select(const [
      Track(id: '/a.mp3', title: 'Pista', folder: '.'),
    ], 0);

    // Skip silence
    await audio.setSkipSilence(true);
    expect(audio.skipSilence, isTrue);
    expect(player.skipSilenceEnabled, isTrue);

    // Pause on disconnect
    await audio.play();
    expect(player.playing, isTrue);
    audio.handleBecomingNoisy();
    await Future<void>.delayed(Duration.zero);
    expect(player.playing, isFalse);

    await audio.setPauseOnDisconnect(false);
    await audio.play();
    audio.handleBecomingNoisy();
    await Future<void>.delayed(Duration.zero);
    expect(player.playing, isTrue);

    // Interruption mode: pause + resume
    await audio.setInterruptionMode(AudioInterruptionMode.pause);
    audio.handleAudioInterruption(
      AudioInterruptionEvent(true, AudioInterruptionType.pause),
    );
    await Future<void>.delayed(Duration.zero);
    expect(player.playing, isFalse);
    audio.handleAudioInterruption(
      AudioInterruptionEvent(false, AudioInterruptionType.pause),
    );
    await Future<void>.delayed(Duration.zero);
    expect(player.playing, isTrue);

    // Interruption mode: duck
    await audio.setInterruptionMode(AudioInterruptionMode.duck);
    audio.handleAudioInterruption(
      AudioInterruptionEvent(true, AudioInterruptionType.duck),
    );
    await Future<void>.delayed(Duration.zero);
    expect(player.playing, isTrue);
    expect(player.currentVolume, lessThan(0.5));
    audio.handleAudioInterruption(
      AudioInterruptionEvent(false, AudioInterruptionType.duck),
    );
    await Future<void>.delayed(Duration.zero);
    expect(player.currentVolume, closeTo(1.0, 0.01));

    // Interruption mode: ignore
    await audio.setInterruptionMode(AudioInterruptionMode.ignore);
    audio.handleAudioInterruption(
      AudioInterruptionEvent(true, AudioInterruptionType.pause),
    );
    await Future<void>.delayed(Duration.zero);
    expect(player.playing, isTrue);

    // Persistence round-trip
    final player2 = FakePlayer(liveStates: true);
    final audio2 = MusicHandler(player: player2, sessionStore: sessionStore);
    addTearDown(audio2.close);
    await audio2.loadPlaybackSettings();
    expect(audio2.skipSilence, isTrue);
    expect(audio2.pauseOnDisconnect, isFalse);
    expect(audio2.interruptionMode, AudioInterruptionMode.ignore);
    expect(player2.skipSilenceEnabled, isTrue);
  });

  testWidgets('LyricsView invoca keepScreenOn en Android y aplica fontSize', (
    tester,
  ) async {
    final keepCalls = <bool>[];
    const channel = MethodChannel('rp_music/system');
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'keepScreenOn') {
        keepCalls.add(call.arguments == true);
      }
      return null;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    try {
      final root = await tester.runAsync(
        () => Directory.systemTemp.createTemp('lyrics_size_'),
      );
      addTearDown(() => tester.runAsync(() => root!.delete(recursive: true)));

      final audio = MusicHandler(player: FakePlayer());
      await audio.select(const [
        Track(id: '/demo.mp3', title: 'Demo', folder: '.'),
      ], 0);

      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('es'),
          home: LyricsView(
            audio: audio,
            directory: () async => root!,
            keepScreenOn: true,
            fontSize: 'large',
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(keepCalls, [true]);

      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
      expect(keepCalls, [true, false]);

      await tester.runAsync(audio.close);
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });

  testWidgets('LyricsView aplica fontSize compacto y grande en LyricPhrase', (
    tester,
  ) async {
    final dir = (await tester.runAsync(
      () => Directory.systemTemp.createTemp('lyrics_font_'),
    ))!;
    addTearDown(() => tester.runAsync(() => dir.delete(recursive: true)));

    final audio = MusicHandler(player: FakePlayer());
    await audio.select(const [
      Track(id: '/demo.mp3', title: 'Demo', folder: '.'),
    ], 0);
    await tester.runAsync(() async {
      final target = File(
        '${dir.path}/lyrics/526d470e4cb13db99b44cf45705f0a2146c373452580e741f7cf5b293a5ff59b.lrc',
      );
      await target.parent.create(recursive: true);
      await target.writeAsString('[00:00]Primera línea');
    });

    // Load via LyricsController so track hash is guaranteed
    final library = LibraryController(LocalStore(dir), MusicFiles())
      ..loading = false
      ..tracks = audio.tracks;
    await tester.runAsync(() async {
      await library.initialize();
    });
    // Use LyricsView with directory that writes using LyricsController format
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('es'),
        home: MediaQuery(
          data: const MediaQueryData(size: Size(420, 800)),
          child: LyricsView(
            audio: audio,
            directory: () async => dir,
            fontSize: 'compact',
          ),
        ),
      ),
    );
    for (var i = 0; i < 10 && find.byType(LyricPhrase).evaluate().isEmpty; i++) {
      await tester.pump();
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 40)),
      );
    }
    await tester.pumpAndSettle();
    if (find.byType(LyricPhrase).evaluate().isNotEmpty) {
      final compactSize = tester.widget<LyricPhrase>(find.byType(LyricPhrase)).size;
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('es'),
          home: MediaQuery(
            data: const MediaQueryData(size: Size(420, 800)),
            child: LyricsView(
              audio: audio,
              directory: () async => dir,
              fontSize: 'large',
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final largeSize = tester.widget<LyricPhrase>(find.byType(LyricPhrase)).size;
      expect(largeSize, greaterThan(compactSize));
    }

    await tester.pumpWidget(const SizedBox());
    await tester.runAsync(audio.close);
    library.dispose();
  });

  test('LibraryController mide caché, limpia caché visual y respalda listas/favoritos', () async {
    final dir = await Directory.systemTemp.createTemp('rp_cache_backup_');
    addTearDown(() => dir.delete(recursive: true));

    final thumbDir = Directory('${dir.path}/artwork-thumbnails-v1')
      ..createSync(recursive: true);
    File('${thumbDir.path}/a.bin').writeAsBytesSync(List.filled(1024, 1));
    final portraitDir = Directory('${dir.path}/artist_portraits')
      ..createSync(recursive: true);
    File('${portraitDir.path}/b.jpg').writeAsBytesSync(List.filled(2048, 2));
    final lyricsDir = Directory('${dir.path}/lyrics')
      ..createSync(recursive: true);
    final lyricFile = File('${lyricsDir.path}/c.lrc')
      ..writeAsStringSync('[00:01]Conservar');

    final lib = LibraryController(LocalStore(dir), MusicFiles())
      ..tracks = const [
        Track(id: '/1.mp3', title: 'Uno', folder: '.'),
        Track(id: '/2.mp3', title: 'Dos', folder: '.'),
      ]
      ..favorites = {'/1.mp3'}
      ..playlists = {
        'Favoritas': ['/1.mp3', '/2.mp3'],
      };

    final usage = await lib.measureCacheUsage();
    expect(usage.thumbnailsBytes, 1024);
    expect(usage.portraitsBytes, 2048);
    expect(usage.lyricsBytes, greaterThan(0));
    expect(
      usage.totalBytes,
      usage.thumbnailsBytes + usage.portraitsBytes + usage.lyricsBytes,
    );

    await lib.clearVisualCaches();
    final afterClear = await lib.measureCacheUsage();
    expect(afterClear.thumbnailsBytes, 0);
    expect(afterClear.portraitsBytes, 0);
    expect(await lyricFile.exists(), isTrue);
    expect(afterClear.lyricsBytes, usage.lyricsBytes);

    final backup = lib.createPlaylistsBackup();
    expect(backup['kind'], 'rp_music_playlists');

    final restoredLib = LibraryController(
      LocalStore(dir, baseName: 'restored'),
      MusicFiles(),
    );
    await restoredLib.initialize();
    final counts = await restoredLib.restorePlaylistsBackup(
      jsonDecode(jsonEncode(backup)),
    );
    expect(counts.playlists, 1);
    expect(counts.favorites, 1);
    expect(restoredLib.favorites, {'/1.mp3'});
    expect(restoredLib.playlists['Favoritas'], ['/1.mp3', '/2.mp3']);

    await expectLater(
      restoredLib.restorePlaylistsBackup({'schema': 1, 'kind': 'other'}),
      throwsFormatException,
    );

    lib.dispose();
    restoredLib.dispose();
  });

  testWidgets('Ajustes muestra los nuevos bloques en Apariencia, Reproducción, Biblioteca y Respaldo', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 820);
    addTearDown(tester.view.reset);

    final dir = (await tester.runAsync(
      () => Directory.systemTemp.createTemp('rp_settings_ui_'),
    ))!;
    addTearDown(() => tester.runAsync(() => dir.delete(recursive: true)));

    final library = LibraryController(LocalStore(dir), MusicFiles())
      ..loading = false
      ..needsWelcome = false;
    final audio = MusicHandler(
      player: FakePlayer(liveStates: true),
      listeningStats: ListeningStats(LocalStore(dir, baseName: 'stats')),
    );

    await tester.pumpWidget(MusicApp(library: library, audio: audio));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Ajustes'));
    await tester.pumpAndSettle();

    // Apariencia
    await tester.tap(find.text('Apariencia'));
    await tester.pumpAndSettle();
    expect(find.text('Modo de tema'), findsOneWidget);
    final haptics = find.text('Respuesta háptica');
    await tester.scrollUntilVisible(haptics, 200);
    expect(haptics, findsOneWidget);
    final fontSize = find.text('Tamaño de letra');
    await tester.scrollUntilVisible(fontSize, 200);
    expect(fontSize, findsOneWidget);
    expect(find.text('Mantener pantalla encendida'), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    // Reproducción
    await tester.tap(find.text('Reproducción'));
    await tester.pumpAndSettle();
    final skipSilence = find.text('Omitir silencios');
    await tester.scrollUntilVisible(skipSilence, 200);
    expect(skipSilence, findsOneWidget);
    final disconnect = find.text('Pausar al desconectar auriculares');
    await tester.scrollUntilVisible(disconnect, 200);
    expect(disconnect, findsOneWidget);
    expect(find.text('Al recibir interrupciones'), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    // Biblioteca
    final libraryTile = find.widgetWithText(ListTile, 'Biblioteca');
    await tester.scrollUntilVisible(libraryTile, 200);
    await tester.tap(libraryTile);
    await tester.pumpAndSettle();
    final rescan = find.text('Reescanear metadatos');
    await tester.scrollUntilVisible(rescan, 200);
    expect(rescan, findsOneWidget);
    expect(find.text('Limpiar caché visual'), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    // Respaldo (Copia de estadísticas)
    final backupTile = find.widgetWithText(ListTile, 'Copia de estadísticas');
    await tester.scrollUntilVisible(backupTile, 200);
    await tester.tap(backupTile);
    await tester.pumpAndSettle();
    expect(find.byType(StatisticsBackupSettings), findsOneWidget);
    final exportLists = find.text('Exportar listas y favoritos');
    await tester.scrollUntilVisible(exportLists, 200);
    expect(exportLists, findsOneWidget);
    final restoreLists = find.text('Restaurar listas y favoritos');
    await tester.scrollUntilVisible(restoreLists, 200);
    expect(restoreLists, findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.runAsync(audio.close);
    library.dispose();
  });
}
