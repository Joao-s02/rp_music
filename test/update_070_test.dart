import 'package:rp_music/app/mix_editor.dart';
import 'package:rp_music/domain/mix_tone.dart';
import 'package:rp_music/domain/mix_pattern.dart';
import 'package:flutter/rendering.dart';
import 'package:rp_music/app/library_controller.dart';
import 'package:rp_music/app/rewind_view.dart';
import 'package:rp_music/data/music_files.dart';
import 'package:rp_music/playback/music_handler.dart';

import 'playback_and_ui_test.dart' show FakePlayer, MemoryStore;

import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rp_music/app/lyric_preview.dart';
import 'package:rp_music/app/music_theme.dart';
import 'package:rp_music/artists/artist_portraits.dart';
import 'package:rp_music/playback/listening_stats.dart';
import 'package:rp_music/domain/track.dart';
import 'package:rp_music/data/local_store.dart';

void main() {
  testWidgets(
    'el preajuste de una lista se guarda sin activar el mixer global',
    (tester) async {
      final audio = MusicHandler(player: FakePlayer());
      const tracks = [
        Track(id: 'a', title: 'Salida A', folder: '.', durationMs: 60000),
        Track(id: 'b', title: 'Entrada B', folder: '.', durationMs: 90000),
      ];
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () =>
                  openMixEditor(context, audio, tracks, 0, playlist: 'Prueba'),
              child: const Text('Abrir'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Abrir'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Subida'));
      await tester.tap(find.text('Subida'));
      await tester.pump();
      await tester.tap(find.text('Guardar mezcla'));
      await tester.pump();
      expect(audio.styleFor(tracks.first, tracks.last)?.incoming.sweep, -85);
      expect(audio.mixerEnabled, isFalse);
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.tap(find.text('Abrir'));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<ChoiceChip>(find.widgetWithText(ChoiceChip, 'Subida'))
            .selected,
        isTrue,
      );
      Future<void> choose(String label) async {
        final chip = find.text(label);
        await tester.ensureVisible(chip);
        await tester.tap(chip);
        await tester.pumpAndSettle();
      }

      await choose('Crescendo');
      await choose('Entrada tardía');
      await choose('Ecualizador');
      await choose('Entrada');
      await choose('Resaltar medios');
      await choose('Efectos');
      await choose('Pasa-alto suave');
      await choose('Guardar mezcla');
      final saved = audio.styleFor(tracks.first, tracks.last)!;
      expect(saved.name, 'Personalizado');
      expect(saved.inShape, 2.5);
      expect(saved.incoming.values, [-3, 5, -2, 45]);
      expect(saved.outgoing.values, [0, 0, 0, 0]);
      await tester.pumpWidget(const SizedBox());
    },
  );
  test('el estilo conserva compases, duración y rampas independientes', () {
    const style = MixStyle(
      name: 'Barrido',
      bars: 8,
      durationMs: 19968,
      incoming: MixTone(sweep: -80),
      outgoing: MixTone(low: -12),
    );
    final copy = MixStyle.read(style.json);
    expect(copy.durationMs, 19968);
    expect(copy.bars, 8);
    expect(copy.outgoing.at(.5), (-6, 0, 0, 0));
    expect(copy.incoming.at(.5), (0, 0, 0, -40));
    expect(copy.incoming.at(0), (0, 0, 0, 0));
  });
  test('la paleta conserva el gris y el oliva de las portadas', () async {
    for (final value in [0xff717171, 0xff727729]) {
      final recorder = ui.PictureRecorder();
      Canvas(recorder).drawColor(Color(value), BlendMode.src);
      final picture = recorder.endRecording();
      final image = await picture.toImage(12, 12);
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      expect(await artworkAccent(data!.buffer.asUint8List()), Color(value));
      image.dispose();
      picture.dispose();
    }
  });
  test('dos canciones comparten la consulta en curso del artista', () async {
    final dir = await Directory.systemTemp.createTemp('rp-portrait-');
    final portraits = ArtistPortraits(
      dir,
      request: (_) => throw const SocketException('offline'),
    );
    try {
      final a = portraits.photo('Luna', trackTitle: 'Mar');
      final b = portraits.photo('Luna', trackTitle: 'Sol');
      expect(identical(a, b), isTrue);
      await a;
    } finally {
      await dir.delete(recursive: true);
    }
  });
  test('Rewind 2026 toma los días documentados desde diciembre', () async {
    final dir = await Directory.systemTemp.createTemp('rp-rewind-');
    final stats = ListeningStats(LocalStore(dir));
    try {
      for (final day in [
        DateTime(2026, 11, 30),
        DateTime(2026, 12, 2),
        DateTime(2027, 1, 1),
      ]) {
        stats.record(const Track(id: 'a', title: 'Tema', folder: '.'), day);
      }
      expect(stats.rewindDays.map((d) => d.month), [12, 1]);
      expect(
        stats
            .tracksFor(stats.rewindDays.where((d) => d.year == 2026).toList())
            .single
            .track
            .count,
        1,
      );
      await Future<void>.delayed(const Duration(milliseconds: 100));
    } finally {
      stats.dispose();
      await dir.delete(recursive: true);
    }
  });
  test('una transición guarda una duración y una curva para ese par', () async {
    final audio = MusicHandler(player: FakePlayer());
    const a = Track(id: '1', title: 'A', folder: '.'),
        b = Track(id: '2', title: 'B', folder: '.');
    await audio.configureTransition(
      a,
      b,
      9,
      false,
      startMs: 83000,
      entryMs: 4200,
      pattern: MixPattern.alternating().change(true, 3, 25),
    );
    expect(audio.cuesFor(a, b), (start: 83000, entry: 4200));
    expect(audio.cuesFor(b, a), isNull);
    final pattern = audio.patternFor(a, b)!;
    expect(
      [for (var i = 0; i < 8; i++) pattern.gain(false, (i + .5) / 8)],
      [1, 0, 1, 0, 1, 0, 1, 0],
    );
    expect(pattern.gain(true, 3.5 / 8), .25);
    expect(pattern.gain(true, 1), 1);
    expect(audio.patternFor(b, a), isNull);
    expect(audio.mixerEnabled, isTrue);
    expect(audio.transitionFor(a, b), (seconds: 9, equalPower: false));
    expect(audio.transitionFor(b, a), (seconds: 5, equalPower: true));
    await audio.resetTransition(a, b);
    expect(audio.patternFor(a, b), isNull);
    expect(audio.cuesFor(a, b), isNull);
    expect(audio.transitionFor(a, b), (seconds: 5, equalPower: true));
    await audio.setCrossfade(enabled: false);
    expect(audio.mixerEnabled, isFalse);
  });
  testWidgets('la tarjeta Rewind se pinta a los tres tamaños de exportación', (
    tester,
  ) async {
    final store = MemoryStore();
    final stats = ListeningStats(store)
      ..recordPlayback(const Duration(minutes: 4), DateTime(2026, 12, 2, 12));
    final library = LibraryController(store, MusicFiles())
      ..animateTabChanges = false;
    await tester.pumpWidget(
      MaterialApp(
        home: RewindView(year: 2026, stats: stats, library: library),
      ),
    );
    await tester.pump();
    final next = find.byIcon(Icons.chevron_right);
    for (var i = 0; i < 3; i++) {
      await tester.tap(next);
      await tester.pumpAndSettle();
    }
    for (final (name, h) in [
      ('Historia', 1920),
      ('Cuadrado', 1080),
      ('Vertical', 1350),
    ]) {
      await tester.tap(find.text(name));
      await tester.pumpAndSettle();
      final boundary = find.byWidgetPredicate(
        (w) =>
            w is RepaintBoundary &&
            w.child is SizedBox &&
            (w.child as SizedBox).width == 1080,
      );
      final render = tester.renderObject<RenderRepaintBoundary>(boundary);
      expect(render.size, Size(1080, h.toDouble()));
      await tester.runAsync(() async {
        final image = await render.toImage();
        try {
          expect(image.width, 1080);
          expect(image.height, h);
          expect(
            await image.toByteData(format: ui.ImageByteFormat.png),
            isNotNull,
          );
        } finally {
          image.dispose();
        }
      });
    }
    await tester.pumpWidget(const SizedBox());
    stats.dispose();
    library.dispose();
  });
  testWidgets(
    'el selector de letras reproduce los mismos dos versos en los cuatro estilos',
    (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: LyricPreview(initial: 'Original RP', animate: true),
          ),
        ),
      );
      for (final name in ['Original RP', 'Karaoke', 'Enfoque suave', 'Pulso']) {
        await tester.tap(find.text(name));
        await tester.pump(const Duration(milliseconds: 350));
        expect(find.text('Suena la ciudad'), findsOneWidget);
        expect(find.text('Y sigo el compás'), findsOneWidget);
      }
      await tester.pumpWidget(const SizedBox());
    },
  );
}
