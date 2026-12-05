import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rp_music/app/library_controller.dart';
import 'package:rp_music/app/music_app.dart';
import 'package:rp_music/data/music_files.dart';
import 'package:rp_music/domain/daily_mix.dart';
import 'package:rp_music/domain/track.dart';
import 'package:rp_music/playback/music_handler.dart';

import 'playback_and_ui_test.dart' show FakePlayer, MemoryStore;

void main() {
  final songs = [
    for (var i = 0; i < 80; i++)
      Track(
        id: '$i',
        title: 'Tema $i',
        artist: 'Artista ${i % 10}',
        folder: '.',
      ),
  ];
  test(
    'El mix favorece escuchas y favoritos, rota y conserva el historial',
    () {
      final counts = {for (var i = 0; i < 40; i++) '$i': 40};
      final first = DailyMix.generate(100, songs, counts, favorites: {'70'});
      // A favorite gets a boost even before its first recorded play.
      expect(
        DailyMix.generate(100, songs, {}, favorites: {'70'}).ids.first,
        '70',
      );
      expect(
        first.ids.where(counts.containsKey).length,
        greaterThanOrEqualTo(18),
      );
      final next = DailyMix.generate(
        101,
        songs,
        counts,
        previous: DailyMix.fromJson(first.toJson()),
      );
      expect(
        next.ids.toSet().difference(first.ids.toSet()).length,
        greaterThan(10),
      );
      expect(DailyMix.fromJson(next.toJson())!.recent[first.ids.first], 100);
      final later = DailyMix.generate(105, songs, counts, previous: next);
      expect(later.recent, isEmpty);
    },
  );
  test('Sin historial hay rotación y no se duplican canciones', () {
    final first = DailyMix.generate(100, songs, {});
    final next = DailyMix.generate(101, songs, {}, previous: first);
    expect(next.ids.toSet().intersection(first.ids.toSet()), isEmpty);
    expect(next.ids.toSet(), hasLength(20));
  });
  testWidgets(
    'Orden de biblioteca, navegación al soltar y búsqueda sin tildes',
    (tester) async {
      final library = LibraryController(MemoryStore(), MusicFiles())
        ..loading = false
        ..root = 'Local'
        ..tracks = songs;
      final audio = MusicHandler(player: FakePlayer());
      await tester.pumpWidget(MusicApp(library: library, audio: audio));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Vista de biblioteca'));
      await tester.pumpAndSettle();
      final rows = [
        'Canciones',
        'Favoritos',
        'Listas',
        'Álbumes',
        'Artistas',
        'Carpetas',
      ].map((name) => tester.getCenter(find.text(name).last).dy).toList();
      expect(rows, orderedEquals([...rows]..sort()));
      Navigator.of(tester.element(find.text('Favoritos').last)).pop();
      await tester.pumpAndSettle();
      final start = tester.getCenter(find.text('Biblioteca').last);
      final end = tester.getCenter(find.text('Ajustes').last);
      final canceled = await tester.startGesture(start);
      await canceled.moveTo(end);
      await canceled.cancel();
      await tester.pumpAndSettle();
      expect(
        tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex,
        0,
      );
      final drag = await tester.startGesture(start);
      await drag.moveTo(Offset.lerp(start, end, .5)!);
      await tester.pump();
      await drag.moveTo(end);
      await tester.pump();
      expect(
        tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex,
        3,
      );
      expect(find.text('Buscar en ajustes'), findsNothing);
      await drag.up();
      await tester.pumpAndSettle();
      await tester.tap(find.text('Buscar en ajustes'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'normalizacion');
      await tester.pumpAndSettle();
      expect(find.text('Reproducción'), findsOneWidget);
      expect(find.text('Apariencia'), findsNothing);
      expect(
        find.text('Normalización de volumen (ReplayGain)'),
        findsOneWidget,
      );
      await tester.tap(find.text('Reproducción'));
      await tester.pumpAndSettle();
      expect(find.byType(BackButton), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
      await tester.runAsync(audio.close);
      library.dispose();
    },
  );
}
