import 'package:audio_service/audio_service.dart' show AudioServiceRepeatMode;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rp_music/app/expanded_player.dart';
import 'package:rp_music/app/library_controller.dart';
import 'package:rp_music/app/music_app.dart';
import 'package:rp_music/app/music_theme.dart';
import 'package:rp_music/data/music_files.dart';
import 'package:rp_music/domain/track.dart';
import 'package:rp_music/l10n/l10n.dart';
import 'package:rp_music/playback/music_handler.dart';
import 'package:rp_music/themes/theme_library.dart';

import 'playback_and_ui_test.dart' show FakePlayer, MemoryStore;

void _mockOutputRoute(WidgetTester tester) {
  const route = MethodChannel('rp_music/audio_output/route');
  final messenger = tester.binding.defaultBinaryMessenger;
  messenger.setMockMethodCallHandler(route, (_) async => null);
  addTearDown(() => messenger.setMockMethodCallHandler(route, null));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    for (final entry in {
      'MaterialIcons': 'fonts/MaterialIcons-Regular.otf',
      'Inter': 'assets/fonts/Inter.ttf',
      'Plus Jakarta Sans': 'assets/fonts/PlusJakartaSans.ttf',
    }.entries) {
      await (FontLoader(
        entry.key,
      )..addFont(rootBundle.load(entry.value))).load();
    }
  });

  for (final variant in [
    (name: 'Original oscuro', dark: true, amoled: false, glass: false),
    (name: 'Original claro', dark: false, amoled: false, glass: false),
    (name: 'Negro AMOLED', dark: true, amoled: true, glass: false),
    (name: 'Liquid Glass', dark: true, amoled: false, glass: true),
  ]) {
    testWidgets('renderiza reproductor editorial en ${variant.name}', (
      tester,
    ) async {
      _mockOutputRoute(tester);
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 820);
      addTearDown(tester.view.reset);

      final library = LibraryController(MemoryStore(), MusicFiles())
        ..loading = false
        ..dark = variant.dark
        ..amoled = variant.amoled;
      if (variant.glass) {
        library.themes.active = MusicAppearance.glass;
      }
      final audio = MusicHandler(player: FakePlayer(liveStates: true));
      await audio.select(const [
        Track(
          id: '/music/aurora.flac',
          title: 'Aurora Nocturna',
          artist: 'Nébula Sur',
          album: 'Frecuencias de Medianoche',
          folder: '.',
        ),
      ], 0, autoplay: false);

      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('es'),
          theme: musicTheme(
            variant.dark ? Brightness.dark : Brightness.light,
            null,
            appearance: variant.glass ? MusicAppearance.glass : null,
            amoled: variant.amoled,
          ),
          home: Scaffold(
            body: PlayerPanel(audio: audio, library: library),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Aurora Nocturna').first);
      await tester.pumpAndSettle();

      expect(find.byType(ExpandedPlayer), findsOneWidget);
      expect(find.byTooltip('Minimizar reproductor'), findsOneWidget);
      expect(find.byTooltip('Opciones del reproductor'), findsOneWidget);
      expect(find.text('Ahora suena'), findsOneWidget);
      expect(find.text('Frecuencias de Medianoche'), findsOneWidget);
      expect(find.text('FLAC'), findsOneWidget);
      expect(find.byTooltip('Letras'), findsOneWidget);
      expect(find.byTooltip('Cola'), findsOneWidget);
      expect(find.byTooltip('Salida de audio'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(const SizedBox());
      await tester.runAsync(audio.close);
      library.dispose();
    });
  }

  testWidgets('minimizar, abrir álbum, shuffle, repeat y escala de portada', (
    tester,
  ) async {
    _mockOutputRoute(tester);
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 820);
    addTearDown(tester.view.reset);

    final library = LibraryController(MemoryStore(), MusicFiles())
      ..loading = false;
    final audio = MusicHandler(player: FakePlayer(liveStates: true));
    const track = Track(
      id: '/music/pista.flac',
      title: 'Pulso Nocturno',
      artist: 'Línea Cero',
      album: 'Horizonte',
      folder: '.',
    );
    await audio.select(const [track], 0, autoplay: false);

    Track? openedAlbumTrack;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('es'),
        theme: musicTheme(Brightness.dark, null),
        home: MediaQuery(
          data: const MediaQueryData(
            size: Size(390, 820),
            disableAnimations: false,
          ),
          child: Scaffold(
            body: ExpandedPlayer(
              audio: audio,
              library: library,
              onOpenAlbum: (selected) => openedAlbumTrack = selected,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    AnimatedScale artworkScale() => tester.widget<AnimatedScale>(
      find.descendant(
        of: find.byType(ExpandedPlayer),
        matching: find.byType(AnimatedScale),
      ),
    );

    expect(artworkScale().scale, 0.94);
    await tester.tap(find.byTooltip('Reproducir'));
    await tester.pumpAndSettle();
    expect(artworkScale().scale, 1.0);
    await tester.tap(find.byTooltip('Pausar'));
    await tester.pumpAndSettle();
    expect(artworkScale().scale, 0.94);

    expect(audio.shuffle, isFalse);
    await tester.tap(find.byTooltip('Aleatorio'));
    await tester.pumpAndSettle();
    expect(audio.shuffle, isTrue);

    expect(audio.repeatMode, AudioServiceRepeatMode.all);
    await tester.tap(find.byTooltip('Repetir todo'));
    await tester.pumpAndSettle();
    expect(audio.repeatMode, AudioServiceRepeatMode.one);
    await tester.tap(find.byTooltip('Repetir canción'));
    await tester.pumpAndSettle();
    expect(audio.repeatMode, AudioServiceRepeatMode.none);

    // Con disableAnimations: true la escala se mantiene en 1.0 aunque esté en pausa.
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('es'),
        theme: musicTheme(Brightness.dark, null),
        home: MediaQuery(
          data: const MediaQueryData(
            size: Size(390, 820),
            disableAnimations: true,
          ),
          child: Scaffold(
            body: ExpandedPlayer(
              audio: audio,
              library: library,
              onOpenAlbum: (selected) => openedAlbumTrack = selected,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(artworkScale().scale, 1.0);

    // Probar abrir álbum desde la cabecera y cerrar con Minimizar dentro de ruta.
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('es'),
        theme: musicTheme(Brightness.dark, null),
        home: Scaffold(
          body: PlayerPanel(
            audio: audio,
            library: library,
            onOpenAlbum: (selected) => openedAlbumTrack = selected,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Pulso Nocturno').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Horizonte'));
    await tester.pumpAndSettle();
    expect(openedAlbumTrack?.id, track.id);
    expect(find.byType(ExpandedPlayer), findsNothing);

    await tester.tap(find.text('Pulso Nocturno').first);
    await tester.pumpAndSettle();
    expect(find.byType(ExpandedPlayer), findsOneWidget);
    await tester.tap(find.byTooltip('Minimizar reproductor'));
    await tester.pumpAndSettle();
    expect(find.byType(ExpandedPlayer), findsNothing);

    await tester.pumpWidget(const SizedBox());
    await tester.runAsync(audio.close);
    library.dispose();
  });

  for (final spec in [
    (size: const Size(320, 568), scale: 1.0),
    (size: const Size(360, 640), scale: 1.0),
    (size: const Size(390, 820), scale: 1.8),
    (size: const Size(800, 360), scale: 1.0),
  ]) {
    testWidgets(
      'responsivo sin desbordes en ${spec.size} con escala ${spec.scale}',
      (tester) async {
        _mockOutputRoute(tester);
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = spec.size;
        addTearDown(tester.view.reset);

        final library = LibraryController(MemoryStore(), MusicFiles())
          ..loading = false;
        final audio = MusicHandler(player: FakePlayer(liveStates: true));
        await audio.select(const [
          Track(
            id: '/music/larga.mp3',
            title: 'Título suficientemente largo para probar desplazamiento',
            artist: 'Artista de prueba',
            album: 'Álbum de prueba',
            folder: '.',
          ),
        ], 0, autoplay: false);

        await tester.pumpWidget(
          MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('es'),
            theme: musicTheme(Brightness.dark, null),
            home: MediaQuery(
              data: MediaQueryData(
                size: spec.size,
                textScaler: TextScaler.linear(spec.scale),
              ),
              child: Scaffold(
                body: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 4,
                    ),
                    child: ExpandedPlayer(audio: audio, library: library),
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 400));

        for (final tip in ['Anterior', 'Siguiente', 'Reproducir']) {
          final target = find.byTooltip(tip);
          expect(target.hitTestable(), findsOneWidget);
          final bounds = tester.getRect(target);
          expect(bounds.top, greaterThanOrEqualTo(0));
          expect(bounds.bottom, lessThanOrEqualTo(spec.size.height));
        }
        expect(tester.takeException(), isNull);

        await tester.pumpWidget(const SizedBox());
        await tester.runAsync(audio.close);
        library.dispose();
      },
    );
  }
}
