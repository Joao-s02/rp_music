import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rp_music/app/lyric_stage.dart';
import 'package:rp_music/app/lyrics_view.dart';
import 'package:rp_music/app/music_theme.dart';
import 'package:rp_music/data/music_files.dart';
import 'package:rp_music/domain/lyrics.dart';
import 'package:rp_music/domain/track.dart';
import 'package:rp_music/l10n/l10n.dart';
import 'package:rp_music/lyrics/lyrics_controller.dart';
import 'package:rp_music/playback/music_handler.dart';
import 'package:rp_music/themes/theme_library.dart';

import 'playback_and_ui_test.dart' show FakePlayer;

class _FakeLyricsFiles extends MusicFiles {
  @override
  Future<String?> embeddedLyrics(String id) async => '[00:01]Línea $id';
}

class PositionPlayer extends FakePlayer {
  final positions = StreamController<Duration>.broadcast();
  @override
  Stream<Duration> get positionStream => positions.stream;
  @override
  Future<void> dispose() async {
    await super.dispose();
    unawaited(positions.close());
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  testWidgets(
    'la palabra gana luz por fotograma y admite movimiento reducido',
    (tester) async {
      final line = Lyrics.parse('[00:01]<00:01>Hola <00:02>mundo').lines.single;
      const cue = Duration(seconds: 1);
      var position = cue;
      Widget view({required bool animate}) => MaterialApp(
        theme: ThemeData.dark(),
        home: LyricPhrase(
          line: line,
          position: cue,
          active: true,
          animate: animate,
          readPlayingPosition: () => position,
        ),
      );
      double opacity() {
        final text = tester.widget<Text>(find.text('Hola mundo'));
        return (text.textSpan! as TextSpan).children!.first.style!.color!.a;
      }

      await tester.pumpWidget(view(animate: true));
      final start = opacity();
      position = cue + const Duration(milliseconds: 80);
      await tester.pump(const Duration(milliseconds: 80));
      expect(opacity(), greaterThan(start));
      expect(opacity(), lessThan(1));
      await tester.pumpWidget(view(animate: false));
      expect(opacity(), 1);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );

  testWidgets('letra guardada sigue posición, retroceso y cambio de canción', (
    tester,
  ) async {
    const id = '/a.mp3';
    final root = (await tester.runAsync(() async {
      final directory = await Directory.systemTemp.createTemp('lyrics_test_');
      final file = File(
        '${directory.path}/lyrics/${sha256.convert(utf8.encode(id))}.lrc',
      );
      await file.parent.create();
      await file.writeAsString('[00:00]Primera\n[00:02]Segunda');
      return directory;
    }))!;
    addTearDown(() => tester.runAsync(() => root.delete(recursive: true)));
    final player = PositionPlayer();
    final audio = MusicHandler(player: player);
    await audio.select([
      const Track(id: id, title: 'A', folder: '.'),
      const Track(id: '/b.mp3', title: 'B', folder: '.'),
    ], 0);
    await tester.pumpWidget(
      MaterialApp(
        home: LyricsView(audio: audio, directory: () async => root),
      ),
    );
    for (var i = 0; i < 10 && find.text('Primera').evaluate().isEmpty; i++) {
      await tester.pump();
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
    }
    await tester.pumpAndSettle();
    expect(
      find.text('Primera'),
      findsOneWidget,
      reason: tester
          .widgetList<Text>(find.byType(Text))
          .map((t) => t.data)
          .join(' | '),
    );
    player.positions.add(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<ListTile>(
            find.ancestor(
              of: find.text('Segunda'),
              matching: find.byType(ListTile),
            ),
          )
          .selected,
      isTrue,
    );
    player.positions.add(Duration.zero);
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<ListTile>(
            find.ancestor(
              of: find.text('Primera'),
              matching: find.byType(ListTile),
            ),
          )
          .selected,
      isTrue,
    );
    await tester.tap(find.text('Segunda'));
    expect(player.position, const Duration(seconds: 2));
    await audio.skipToNext();
    await tester.pumpAndSettle();
    expect(find.text('Primera'), findsNothing);
    expect(find.text('B'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    await tester.runAsync(audio.close);
  });

  testWidgets(
    'sin título "Letras", minimiza con flecha abajo y desacopla ticks de posición',
    (tester) async {
      const id = '/a.mp3';
      final root = (await tester.runAsync(() async {
        final directory = await Directory.systemTemp.createTemp('lyrics_opt_');
        final file = File(
          '${directory.path}/lyrics/${sha256.convert(utf8.encode(id))}.lrc',
        );
        await file.parent.create();
        await file.writeAsString('[00:00]Verso uno\n[00:05]Verso dos');
        return directory;
      }))!;
      addTearDown(() => tester.runAsync(() => root.delete(recursive: true)));

      final player = PositionPlayer();
      final audio = MusicHandler(player: player);
      await audio.select(const [
        Track(id: id, title: 'Tema Prueba', artist: 'Artista', folder: '.'),
      ], 0);

      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('es'),
          theme: musicTheme(Brightness.dark, null),
          home: Builder(
            builder: (context) => Scaffold(
              body: Center(
                child: ElevatedButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) =>
                          LyricsView(audio: audio, directory: () async => root),
                    ),
                  ),
                  child: const Text('Abrir'),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Abrir'));
      await tester.pumpAndSettle();
      for (
        var i = 0;
        i < 10 && find.text('Verso uno').evaluate().isEmpty;
        i++
      ) {
        await tester.pump();
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 50)),
        );
      }
      await tester.pumpAndSettle();

      expect(find.text('Letras'), findsNothing);
      final minimize = find.byTooltip('Minimizar reproductor');
      expect(minimize, findsOneWidget);
      expect(
        find.descendant(
          of: minimize,
          matching: find.byIcon(Icons.keyboard_arrow_down_rounded),
        ),
        findsOneWidget,
      );

      final backdropBefore = tester.widget<LyricBackdrop>(
        find.byType(LyricBackdrop),
      );
      final headerBefore = tester.widget<LyricSongHeader>(
        find.byType(LyricSongHeader),
      );

      // Ticks dentro del mismo verso no reconstruyen backdrop ni cabecera.
      player.positions.add(const Duration(seconds: 1));
      await tester.pump();
      player.positions.add(const Duration(seconds: 3));
      await tester.pump();
      expect(
        identical(
          tester.widget<LyricBackdrop>(find.byType(LyricBackdrop)),
          backdropBefore,
        ),
        isTrue,
      );
      expect(
        identical(
          tester.widget<LyricSongHeader>(find.byType(LyricSongHeader)),
          headerBefore,
        ),
        isTrue,
      );

      // Al cruzar al siguiente verso se actualiza el ListTile seleccionado.
      player.positions.add(const Duration(seconds: 6));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<ListTile>(
              find.ancestor(
                of: find.text('Verso dos'),
                matching: find.byType(ListTile),
              ),
            )
            .selected,
        isTrue,
      );

      await tester.tap(minimize);
      await tester.pumpAndSettle();
      expect(find.byType(LyricsView), findsNothing);

      await tester.pumpWidget(const SizedBox());
      await tester.runAsync(audio.close);
    },
  );

  test(
    'Lyrics.parse omite plain en LRC sincronizado y LyricsController limita caché a 20',
    () async {
      final synced = Lyrics.parse('[00:01]Hola\n[00:02]Mundo');
      expect(synced.lines, hasLength(2));
      expect(synced.plain, isEmpty);

      final dir = await Directory.systemTemp.createTemp('lyrics_cache_');
      addTearDown(() => dir.delete(recursive: true));
      final controller = LyricsController(dir, _FakeLyricsFiles());
      addTearDown(controller.dispose);

      for (var i = 0; i < 25; i++) {
        await controller.ensure(Track(id: '/t$i.mp3', title: 'T$i', folder: '.'));
      }
      expect(controller.values.length, lessThanOrEqualTo(20));
    },
  );

  for (final variant in [
    (name: 'Original oscuro', dark: true, amoled: false, glass: false),
    (name: 'Original claro', dark: false, amoled: false, glass: false),
    (name: 'Negro AMOLED', dark: true, amoled: true, glass: false),
    (name: 'Liquid Glass', dark: true, amoled: false, glass: true),
  ]) {
    testWidgets('renderiza LyricsView en ${variant.name}', (tester) async {
      final audio = MusicHandler(player: FakePlayer());
      await audio.select(const [
        Track(id: '/song.flac', title: 'Noche', artist: 'Luz', folder: '.'),
      ], 0);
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
          home: LyricsView(audio: audio),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(LyricsView), findsOneWidget);
      expect(find.text('Letras'), findsNothing);
      expect(find.byTooltip('Minimizar reproductor'), findsOneWidget);
      if (variant.amoled) {
        final box = tester.widget<DecoratedBox>(
          find
              .descendant(
                of: find.byType(LyricBackdrop),
                matching: find.byType(DecoratedBox),
              )
              .first,
        );
        expect((box.decoration as BoxDecoration).color, Colors.black);
      }
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(const SizedBox());
      await tester.runAsync(audio.close);
    });
  }
}
