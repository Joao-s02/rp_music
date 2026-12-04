import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rp_music/app/app_icon.dart';
import 'package:rp_music/app/daily_mix_view.dart';
import 'package:rp_music/app/library_controller.dart';
import 'package:rp_music/app/music_app.dart';
import 'package:rp_music/app/now_playing_bars.dart';
import 'package:rp_music/data/music_files.dart';
import 'package:rp_music/domain/daily_mix.dart';
import 'package:rp_music/domain/track.dart';
import 'package:rp_music/playback/music_handler.dart';

import 'playback_and_ui_test.dart' show FakePlayer, MemoryStore;

final tracks = [
  for (var i = 0; i < 26; i++)
    Track(
      id: '/mix-$i.mp3',
      title: 'Canción $i',
      artist: 'Artista ${i % 7}',
      folder: 'Local',
      genre: 'Cumbia',
    ),
];

void main() {
  test('el icono automático cambia al terminar diciembre de 2026', () {
    expect(
      AppIcon.automatic.resolve(DateTime(2026, 12, 31)),
      AppIcon.christmas,
    );
    expect(AppIcon.automatic.resolve(DateTime(2027, 1, 1)), AppIcon.original);
    expect(AppIcon.christmas.resolve(DateTime(2027, 1, 1)), AppIcon.christmas);
    expect(AppIcon.fromName(null), AppIcon.automatic);
  });

  test(
    'el mix es estable por día y al día siguiente alterna género y ánimo',
    () {
      final counts = {tracks.first.id: 3};
      final mix = DailyMix.generate(20000, tracks, counts);
      expect(mix.ids, hasLength(20));
      expect(mix.ids.toSet(), hasLength(20));
      expect(mix.ids.first, tracks.first.id);
      expect(DailyMix.generate(20000, tracks.reversed, counts).ids, mix.ids);
      expect(DailyMix.fromJson(mix.toJson())?.ids, mix.ids);
      final next = DailyMix.generate(20001, tracks, counts, previous: mix);
      expect({next.title, mix.title}, {'Cumbia', 'Alegría'});
      expect(next.ids, isNot(mix.ids));
    },
  );

  testWidgets('una portada arranca el mix y guardarlo conserva su orden', (
    tester,
  ) async {
    final library = LibraryController(MemoryStore(), MusicFiles())
      ..animateTabChanges = false
      ..loading = false
      ..root = 'Local'
      ..tracks = tracks;
    final audio = MusicHandler(player: FakePlayer())..shuffle = true;
    await tester.pumpWidget(MusicApp(library: library, audio: audio));
    await tester.tap(find.text('Mix diario').hitTestable().first);
    await tester.pumpAndSettle();
    final mix = DailyMix.fromJson(library.dailyMix)!;
    final song = tracks.firstWhere((track) => track.id == mix.ids[1]);
    await tester.tap(find.byTooltip('Reproducir ${song.title}'));
    await tester.pumpAndSettle();
    expect(audio.index, 1);
    expect(audio.tracks.map((track) => track.id), mix.ids);
    final row = find.byWidgetPredicate(
      (w) => w is ListTile && w.selected && w.trailing is TrackPlaybackBars,
    );
    // On compact screens the selected row is outside the lazy list viewport.
    final scrollable = find.descendant(
      of: find.byType(DailyMixView),
      matching: find.byType(Scrollable),
    );
    await tester.scrollUntilVisible(row, 120, scrollable: scrollable);
    final tile = tester.widget<ListTile>(row.first);
    expect(tile.selected, isTrue);
    expect(tile.trailing, isA<TrackPlaybackBars>());
    final shuffle = find.byTooltip('Reproducir mix en aleatorio');
    await tester.scrollUntilVisible(shuffle, -120, scrollable: scrollable);
    await tester.tap(shuffle);
    await tester.pumpAndSettle();
    expect(audio.shuffle, isTrue);
    expect(audio.index, 0);
    expect(audio.tracks.map((track) => track.id), unorderedEquals(mix.ids));
    final save = find.byTooltip('Guardar como lista');
    await tester.scrollUntilVisible(
      save,
      150,
      scrollable: find.descendant(
        of: find.byType(DailyMixView),
        matching: find.byType(Scrollable),
      ),
    );
    await tester.tap(save);
    await tester.pumpAndSettle();
    expect(find.byType(TextField), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'Mi mix');
    await tester.tap(find.text('Guardar'));
    await tester.pumpAndSettle();
    expect(library.playlists['Mi mix'], mix.ids);
    await tester.pumpWidget(const SizedBox());
    await audio.close();
    library.dispose();
  });

  testWidgets('Apariencia ofrece cuatro vistas previas y permite rotar', (
    tester,
  ) async {
    final library = LibraryController(MemoryStore(), MusicFiles())
      ..loading = false
      ..root = 'Local'
      ..tracks = tracks;
    final audio = MusicHandler(player: FakePlayer());
    await tester.pumpWidget(MusicApp(library: library, audio: audio));
    await tester.tap(find.text('Ajustes'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Apariencia'));
    await tester.pumpAndSettle();
    final chooser = find.text('Estilo del collage');
    await tester.scrollUntilVisible(chooser, 200);
    await tester.pumpAndSettle();
    await tester.ensureVisible(chooser);
    await tester.pumpAndSettle();
    await tester.tap(chooser.hitTestable());
    await tester.pumpAndSettle();
    final sheet = find.byType(BottomSheet);
    expect(
      find.descendant(of: sheet, matching: find.byType(MixCollage)),
      findsNWidgets(4),
    );
    await tester.tap(find.text('Órbita'));
    await tester.pumpAndSettle();
    expect(library.mixCollage, MixCollageStyle.orbit.name);
    final rotation = find.text('Cambiar el estilo cada día');
    await tester.ensureVisible(rotation);
    await tester.pumpAndSettle();
    await tester.tap(rotation.hitTestable());
    await tester.pumpAndSettle();
    expect(library.rotateMixCollage, isTrue);
    await tester.pumpWidget(const SizedBox());
    await audio.close();
    library.dispose();
  });
}
