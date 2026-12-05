import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rp_music/app/library_controller.dart';
import 'package:rp_music/app/daily_mix_view.dart';
import 'package:rp_music/app/music_app.dart';
import 'package:rp_music/app/playback_queue.dart';
import 'package:rp_music/data/music_files.dart';
import 'package:rp_music/domain/daily_mix.dart';
import 'package:rp_music/domain/track.dart';
import 'package:rp_music/playback/music_handler.dart';

import 'playback_and_ui_test.dart' show FakePlayer, MemoryStore;
import 'lyrics_view_test.dart' show PositionPlayer;

class Snapshot extends MemoryStore {
  Map<String, dynamic> data = {};
  @override
  Future<void> save(Map<String, dynamic> value) async {
    data = value;
  }

  @override
  Future<Map<String, dynamic>> load() async => data;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final songs = [
    for (var i = 0; i < 50; i++)
      Track(
        id: '$i',
        title: 'Canción $i',
        artist: 'Música $i',
        album: 'Disco $i',
        folder: '.',
      ),
  ];
  LibraryController library() => LibraryController(MemoryStore(), MusicFiles())
    ..loading = false
    ..root = 'Local'
    ..tracks = songs;
  test('Navigation and feedback survive restart independently', () async {
    final nav = Snapshot(), store = Snapshot();
    final a = LibraryController(store, MusicFiles(), navigationStore: nav);
    a.rememberView(4);
    for (var i = 0; i < 15; i++) {
      a.rememberSearch('Tema $i');
    }
    a.rememberSearch('tema 12');
    a.lessOften.add('42');
    await a.persist();
    final b = LibraryController(store, MusicFiles(), navigationStore: nav);
    await b.initialize();
    expect(b.lastView, 4);
    expect(b.recentSearches, hasLength(10));
    expect(b.recentSearches.first, 'tema 12');
    expect(b.lessOften, contains('42'));
    b.clearSearches();
    expect(nav.data['searches'], isEmpty);
    a.dispose();
    b.dispose();
  });
  test('Recent plays influence ranking and negative feedback lowers it', () {
    final mix = DailyMix.generate(
      500,
      songs,
      {},
      recentListens: {'42': 20, '43': 20},
      lessOften: {'43'},
    );
    expect(mix.ids, contains('42'));
    expect(mix.ids, isNot(contains('43')));
    expect(artworkDecodeWidth(40, 1), 64);
    expect(artworkDecodeWidth(40, 3), 128);
    expect(artworkDecodeWidth(900, 2), 600);
  });
  test('Hidden playhead suppresses events and resumes immediately', () async {
    final player = PositionPlayer();
    final audio = MusicHandler(player: player);
    await audio.select(songs, 0);
    final frames = <Duration>[];
    final sub = audio.positionStream.listen(frames.add);
    audio.setVisualsActive(false);
    player.positions.add(const Duration(seconds: 5));
    await Future<void>.delayed(Duration.zero);
    expect(frames, isEmpty);
    audio.setVisualsActive(true);
    await Future<void>.delayed(Duration.zero);
    expect(frames.last, player.position);
    await sub.cancel();
    await audio.close();
  });
  testWidgets(
    'Search ignores accents and opens artist, with reusable history',
    (tester) async {
      final lib = library();
      final audio = MusicHandler(player: FakePlayer());
      await tester.pumpWidget(MusicApp(library: lib, audio: audio));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Buscar'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const ValueKey('library-search-field')),
        'musica 42',
      );
      await tester.pump(const Duration(milliseconds: 250));
      await tester.pumpAndSettle();
      expect(find.text('Canción 42'), findsOneWidget);
      await tester.tap(find.text('Música 42').last);
      await tester.pumpAndSettle();
      expect(lib.lastView, 2);
      expect(lib.recentSearches, ['musica 42']);
      await tester.pumpWidget(const SizedBox());
      await tester.runAsync(audio.close);
      lib.dispose();
    },
  );
  testWidgets(
    'Retapping the active destination scrolls the library to the top',
    (tester) async {
      final lib = library();
      final audio = MusicHandler(player: FakePlayer());
      await tester.pumpWidget(MusicApp(library: lib, audio: audio));
      await tester.pumpAndSettle();
      final list = find.byType(ListView).first;
      await tester.drag(list, const Offset(0, -900));
      await tester.pumpAndSettle();
      await tester.drag(list, const Offset(0, 90));
      await tester.pumpAndSettle();
      expect(find.text('Canción 0').hitTestable(), findsNothing);
      await tester.tap(find.text('Biblioteca').last);
      await tester.pumpAndSettle();
      expect(find.text('Canción 0').hitTestable(), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
      await tester.runAsync(audio.close);
      lib.dispose();
    },
  );
  testWidgets('Removing a favorite can be undone', (tester) async {
    final lib = library()..favorites.add('1');
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => toggleFavoriteWithUndo(context, lib, '1'),
              child: const Text('Quitar'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Quitar'));
    await tester.pumpAndSettle();
    expect(lib.favorites, isEmpty);
    await tester.tap(find.text('Deshacer'));
    await tester.pumpAndSettle();
    expect(lib.favorites, contains('1'));
    lib.dispose();
  });
  testWidgets('Opening an album from a song result clears the search filter', (
    tester,
  ) async {
    final lib = library();
    final audio = MusicHandler(player: FakePlayer());
    await tester.pumpWidget(MusicApp(library: lib, audio: audio));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Buscar'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('library-search-field')),
      'cancion 42',
    );
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Opciones de la canción'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ir al álbum · Disco 42'));
    await tester.pumpAndSettle();
    expect(lib.lastView, 1);
    expect(find.text('Disco 42'), findsWidgets);
    expect(find.byKey(const ValueKey('library-search-field')), findsNothing);
    await tester.pumpWidget(const SizedBox());
    await tester.runAsync(audio.close);
    lib.dispose();
  });
  testWidgets(
    'Restored favorites and ticker visibility follow the app lifecycle',
    (tester) async {
      final lib = library()..lastView = 4;
      final audio = MusicHandler(player: FakePlayer());
      await tester.pumpWidget(MusicApp(library: lib, audio: audio));
      await tester.pumpAndSettle();
      expect(find.text('Favoritos'), findsOneWidget);
      final observer =
          tester.state(find.byType(MusicApp)) as WidgetsBindingObserver;
      observer.didChangeAppLifecycleState(AppLifecycleState.hidden);
      await tester.pump();
      expect(
        TickerMode.valuesOf(tester.element(find.byType(MusicHome))).enabled,
        isFalse,
      );
      observer.didChangeAppLifecycleState(AppLifecycleState.resumed);
      await tester.pumpAndSettle();
      expect(
        TickerMode.valuesOf(tester.element(find.byType(MusicHome))).enabled,
        isTrue,
      );
      await tester.pumpWidget(const SizedBox());
      await tester.runAsync(audio.close);
      lib.dispose();
    },
  );
  testWidgets(
    'Regenerate and undo feedback without changing the playback queue',
    (tester) async {
      final lib = library();
      final audio = MusicHandler(player: FakePlayer());
      await tester.pumpWidget(MusicApp(library: lib, audio: audio));
      await tester.tap(find.text('Mix diario').first);
      await tester.pumpAndSettle();
      final first = DailyMix.fromJson(lib.dailyMix)!;
      final scroll = find.descendant(
        of: find.byType(DailyMixView),
        matching: find.byType(Scrollable),
      );
      await tester.scrollUntilVisible(
        find.byTooltip('Regenerar mix'),
        150,
        scrollable: scroll,
      );
      await tester.tap(find.byTooltip('Regenerar mix'));
      await tester.pumpAndSettle();
      final second = DailyMix.fromJson(lib.dailyMix)!;
      expect(second.ids.first, isNot(first.ids.first));
      final id = second.ids.first;
      final row = find.text('Canción $id').last;
      await tester.scrollUntilVisible(row, 100, scrollable: scroll);
      await tester.pumpAndSettle();
      await tester.longPress(row);
      await tester.pumpAndSettle();
      await tester.tap(find.text('No me interesa'));
      await tester.pumpAndSettle();
      expect(lib.lessOften, contains(id));
      expect(DailyMix.fromJson(lib.dailyMix)!.ids, isNot(contains(id)));
      await tester.tap(find.text('Deshacer'));
      await tester.pumpAndSettle();
      expect(lib.lessOften, isEmpty);
      expect(DailyMix.fromJson(lib.dailyMix)!.ids, second.ids);
      expect(audio.tracks, isEmpty);
      await tester.pumpWidget(const SizedBox());
      await tester.runAsync(audio.close);
      lib.dispose();
    },
  );
}
