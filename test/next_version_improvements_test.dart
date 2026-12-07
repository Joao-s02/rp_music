import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rp_music/artists/artist_portraits.dart';
import 'package:rp_music/app/album_detail_view.dart';
import 'package:rp_music/app/expanded_player.dart';
import 'package:rp_music/app/library_controller.dart';
import 'package:rp_music/app/music_app.dart';
import 'package:rp_music/app/music_search.dart';
import 'package:rp_music/app/profile_view.dart';
import 'package:rp_music/app/statistics_view.dart';
import 'package:rp_music/data/local_store.dart';
import 'package:rp_music/data/music_files.dart';
import 'package:rp_music/domain/track.dart';
import 'package:rp_music/l10n/l10n.dart';
import 'package:rp_music/playback/listening_stats.dart';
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
  testWidgets(
    'Expanded player uses editorial header, icon-only bottom dock, and favorite aligned with title',
    (tester) async {
      _mockOutputRoute(tester);
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 820);
      addTearDown(tester.view.reset);

      final library = LibraryController(MemoryStore(), MusicFiles())
        ..loading = false
        ..root = '/Music'
        ..tracks = const [
          Track(
            id: '/Music/song.flac',
            title: 'Nocturne',
            artist: 'Sora',
            album: 'Moonlight',
            folder: '.',
          ),
        ];
      final audio = MusicHandler(player: FakePlayer());
      await audio.select(library.tracks, 0, autoplay: false);

      await tester.pumpWidget(MusicApp(library: library, audio: audio));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Abrir reproductor'));
      await tester.pumpAndSettle();

      expect(find.byType(ExpandedPlayer), findsOneWidget);
      expect(find.byTooltip('Cerrar reproductor'), findsNothing);
      expect(find.text('FLAC'), findsOneWidget);

      // Bottom buttons must show icons + tooltips without visible text labels.
      expect(find.byTooltip('Letras'), findsOneWidget);
      expect(find.byTooltip('Cola'), findsOneWidget);
      expect(find.byTooltip('Salida de audio'), findsOneWidget);
      expect(find.text('Letras'), findsNothing);
      expect(find.text('Cola'), findsNothing);
      expect(find.text('Volumen'), findsNothing);

      // Header shows minimize on left, context + album in center, options on right.
      final minimize = find.byTooltip('Minimizar reproductor');
      final options = find.byTooltip('Opciones del reproductor');
      final favorite = find.byTooltip('Favorito');
      final title = find.descendant(
        of: find.byType(ExpandedPlayer),
        matching: find.text('Nocturne'),
      );
      expect(minimize, findsOneWidget);
      expect(options, findsOneWidget);
      expect(favorite, findsOneWidget);
      expect(find.text('Ahora suena'), findsOneWidget);
      expect(find.text('Moonlight'), findsOneWidget);

      final minimizeCenter = tester.getCenter(minimize);
      final optionsCenter = tester.getCenter(options);
      final favoriteCenter = tester.getCenter(favorite);
      final titleCenter = tester.getCenter(title);
      expect(optionsCenter.dx, greaterThan(minimizeCenter.dx));
      expect((optionsCenter.dy - minimizeCenter.dy).abs(), lessThan(12));
      expect(optionsCenter.dy, lessThan(titleCenter.dy));
      expect((favoriteCenter.dy - titleCenter.dy).abs(), lessThan(28));

      // Options menu includes Volume and Go to Album.
      await tester.tap(options);
      await tester.pumpAndSettle();
      expect(find.text('Volumen'), findsOneWidget);
      expect(find.text('Ir al álbum'), findsOneWidget);

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();

      await tester.pumpWidget(const SizedBox());
      await tester.runAsync(audio.close);
      library.dispose();
    },
  );

  testWidgets(
    'Navigation has 3 tabs and Statistics live inside Settings -> Profile',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 820);
      addTearDown(tester.view.reset);

      final stats = ListeningStats(MemoryStore());
      final library = LibraryController(MemoryStore(), MusicFiles())
        ..loading = false
        ..root = '/Music'
        ..tracks = const [
          Track(
            id: '/Music/a.mp3',
            title: 'track A',
            artist: 'Artist A',
            album: 'Album A',
            folder: '.',
          ),
        ];
      final audio = MusicHandler(player: FakePlayer(), listeningStats: stats);

      await tester.pumpWidget(MusicApp(library: library, audio: audio));
      await tester.pumpAndSettle();

      final nav = tester.widget<NavigationBar>(find.byType(NavigationBar));
      expect(nav.destinations.length, 3);
      expect(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text('Estadísticas'),
        ),
        findsNothing,
      );

      await tester.tap(find.text('Ajustes'));
      await tester.pumpAndSettle();
      expect(find.text('Tu perfil, estadísticas y RP Rewind'), findsOneWidget);

      await tester.tap(find.text('Perfil'));
      await tester.pumpAndSettle();

      expect(find.byType(ProfileView), findsOneWidget);
      expect(find.byType(StatisticsView), findsOneWidget);
      expect(find.text('Bienvenido a tus estadísticas'), findsOneWidget);
      expect(find.text('Tiempo de reproducción'), findsOneWidget);

      await tester.tap(find.byTooltip('Editar perfil').first);
      await tester.pumpAndSettle();
      expect(find.byType(ProfileEditorView), findsOneWidget);
      expect(find.text('Guardar perfil'), findsOneWidget);

      await tester.pumpWidget(const SizedBox());
      await tester.runAsync(audio.close);
      library.dispose();
    },
  );

  testWidgets(
    'Liquid Glass search preserves extendBody and search bar sits above navigation without black gap',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 820);
      addTearDown(tester.view.reset);

      final library = LibraryController(MemoryStore(), MusicFiles())
        ..loading = false
        ..root = '/Music'
        ..tracks = const [
          Track(id: '/Music/uno.mp3', title: 'Uno', folder: '.'),
        ];
      library.themes.active = MusicAppearance.glass;
      final audio = MusicHandler(player: FakePlayer());

      await tester.pumpWidget(MusicApp(library: library, audio: audio));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Buscar canciones'));
      await tester.pumpAndSettle();

      final homeScaffold = tester.widget<Scaffold>(find.byType(Scaffold).last);
      expect(homeScaffold.extendBody, isTrue);

      final field = find.byKey(const ValueKey('library-search-field'));
      expect(field, findsOneWidget);
      expect(
        tester.getBottomLeft(field).dy,
        lessThan(tester.getTopLeft(find.byType(NavigationBar)).dy),
      );

      await tester.pumpWidget(const SizedBox());
      await tester.runAsync(audio.close);
      library.dispose();
    },
  );

  testWidgets(
    'Search shows ArtistPhoto when artistPhotosEnabled is true and fallback icon when false',
    (tester) async {
      final library = LibraryController(MemoryStore(), MusicFiles())
        ..loading = false
        ..root = '/Music'
        ..tracks = const [
          Track(
            id: '/Music/daft.mp3',
            title: 'Around the World',
            artist: 'Daft Punk',
            album: 'Homework',
            folder: '.',
          ),
        ];

      Widget buildSearch() => MaterialApp(
        home: Scaffold(
          body: ListenableBuilder(
            listenable: library,
            builder: (_, _) => MusicResults(
              library: library,
              query: 'daft',
              repeat: (_) {},
              open: (_, _) {},
              play: (_, _) {},
              menu: (_) {},
            ),
          ),
        ),
      );

      await tester.pumpWidget(buildSearch());
      await tester.pumpAndSettle();
      expect(find.byType(ArtistPhoto), findsNothing);

      await library.setArtistPhotosEnabled(true);
      await tester.pumpWidget(buildSearch());
      await tester.pump();
      expect(find.byType(ArtistPhoto), findsOneWidget);

      library.dispose();
    },
  );

  testWidgets(
    'Closing album, artist, or playlist opened from Search returns to Search with preserved query',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 820);
      addTearDown(tester.view.reset);

      final library = LibraryController(MemoryStore(), MusicFiles())
        ..loading = false
        ..root = '/Music'
        ..tracks = const [
          Track(
            id: '/Music/luz.mp3',
            title: 'Brillo Solar',
            artist: 'Luz Roja',
            album: 'Disco Luz',
            folder: '.',
          ),
        ]
        ..playlists = {
          'Lista Viaje': ['/Music/luz.mp3'],
        };
      final audio = MusicHandler(player: FakePlayer());

      await tester.pumpWidget(MusicApp(library: library, audio: audio));
      await tester.pumpAndSettle();

      // Open Search and enter 'Luz'
      await tester.tap(find.byTooltip('Buscar'));
      await tester.pumpAndSettle();
      final field = find.byKey(const ValueKey('library-search-field'));
      await tester.enterText(field, 'Luz');
      await tester.pump(const Duration(milliseconds: 250));
      await tester.pumpAndSettle();

      // 1. Open Album from Search and close it -> returns to Search with 'Luz'
      await tester.tap(find.text('Disco Luz').last);
      await tester.pumpAndSettle();
      expect(find.byType(AlbumDetailView), findsOneWidget);
      expect(field, findsNothing);

      await tester.tap(
        find.byWidgetPredicate((w) => w is ThemeIcon && w.slot == 'back'),
      );
      await tester.pumpAndSettle();
      expect(find.byType(MusicResults), findsOneWidget);
      expect(tester.widget<TextField>(field).controller!.text, 'Luz');

      // 2. Open Artist from Search and close it -> returns to Search with 'Luz'
      await tester.tap(find.text('Luz Roja').last);
      await tester.pumpAndSettle();
      expect(find.byType(MusicResults), findsNothing);
      expect(find.text('Brillo Solar'), findsOneWidget);

      await tester.tap(
        find.byWidgetPredicate((w) => w is ThemeIcon && w.slot == 'back'),
      );
      await tester.pumpAndSettle();
      expect(find.byType(MusicResults), findsOneWidget);
      expect(tester.widget<TextField>(field).controller!.text, 'Luz');

      // 3. Search Playlist 'Lista Viaje', open and close -> returns to Search
      await tester.enterText(field, 'Lista Viaje');
      await tester.pump(const Duration(milliseconds: 250));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Lista Viaje').last);
      await tester.pumpAndSettle();
      expect(find.byType(MusicResults), findsNothing);

      await tester.tap(
        find.byWidgetPredicate((w) => w is ThemeIcon && w.slot == 'back'),
      );
      await tester.pumpAndSettle();
      expect(find.byType(MusicResults), findsOneWidget);
      expect(tester.widget<TextField>(field).controller!.text, 'Lista Viaje');

      await tester.pumpWidget(const SizedBox());
      await tester.runAsync(audio.close);
      library.dispose();
    },
  );

  testWidgets(
    'Supports all 8 languages, switches live, falls back to English for unsupported locale, and persists languageCode',
    (tester) async {
      for (final code in ['es', 'en', 'pt', 'fr', 'de', 'it', 'ru', 'ja']) {
        final l10n = lookupAppLocalizations(Locale(code));
        expect(l10n.navLibrary, isNotEmpty);
        expect(l10n.navSettings, isNotEmpty);
        expect(l10n.language, isNotEmpty);
      }

      // Unsupported system locale (Korean) must fall back to English, not 'de'.
      tester.platformDispatcher.localeTestValue = const Locale('ko');
      tester.platformDispatcher.localesTestValue = const [Locale('ko')];

      late Directory dir;
      await tester.runAsync(() async {
        dir = await Directory.systemTemp.createTemp('rp_lang_test_');
      });
      final store = LocalStore(dir);
      final library = LibraryController(store, MusicFiles())..loading = false;
      final audio = MusicHandler(player: FakePlayer());

      await tester.pumpWidget(MusicApp(library: library, audio: audio));
      await tester.pumpAndSettle();

      expect(find.text('Library'), findsWidgets);
      expect(find.text('Settings'), findsWidgets);

      await tester.runAsync(() => library.setLanguageCode('pt'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Ajustes'));
      await tester.pumpAndSettle();
      expect(find.text('Preferências'), findsOneWidget);

      await tester.runAsync(() => library.setLanguageCode('ja'));
      await tester.pumpAndSettle();
      expect(find.text('ライブラリ'), findsWidgets);
      expect(find.text('設定'), findsWidgets);

      final reloaded = LibraryController(LocalStore(dir), MusicFiles());
      await tester.runAsync(reloaded.initialize);
      expect(reloaded.languageCode, 'ja');
      expect(reloaded.locale, const Locale('ja'));

      await tester.pumpWidget(const SizedBox());
      await tester.runAsync(() async {
        await audio.close();
        library.dispose();
        reloaded.dispose();
        await dir.delete(recursive: true);
      });
    },
  );
}
