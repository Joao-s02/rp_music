import 'mix_editor.dart';
import 'slide_navigation.dart';
import 'music_search.dart';
import 'lyric_preview.dart';

import 'package:flutter/services.dart' show MethodChannel;

import 'statistics_view.dart';
import 'statistics_backup_settings.dart';
import '../data/replay_gain.dart';
import 'playback_queue.dart';
import 'daily_mix_view.dart';
import 'now_playing_bars.dart';
import 'song_transition.dart';
import '../artists/artist_portraits.dart';
import 'pulse_surface.dart';
import 'expanded_player.dart';
import 'album_detail_view.dart';
import 'track_swipe.dart';
import 'collection_header.dart';
import 'option_menu.dart';
import 'player_keyboard.dart';

import 'dart:async';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' show ImageFilter;

import 'package:audio_service/audio_service.dart' show AudioServiceRepeatMode;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollCacheExtent, ScrollDirection;

import '../domain/track.dart';
import '../domain/track_sort.dart';
import 'playlist_cover.dart';
import '../platform/home_widget.dart';
import '../playback/music_handler.dart';
import 'library_controller.dart';
import 'app_icon.dart';
import 'music_theme.dart';
import '../themes/theme_library.dart';
import 'empty_library.dart';
import 'about_view.dart';
import 'settings_section.dart';
import 'profile_view.dart';
import 'interface_scale.dart';
import 'welcome_view.dart';
import '../platform/playback_diagnostics.dart';
import '../updates/update_controller.dart';
import '../updates/update_widgets.dart';
import '../platform/android_notifications.dart';

import 'dart:io';

class MusicApp extends StatefulWidget {
  const MusicApp({
    super.key,
    required this.library,
    required this.audio,
    this.notifications,
    this.updates,
  });
  final LibraryController library;
  final MusicHandler audio;
  final AndroidNotifications? notifications;
  final UpdateController? updates;
  @override
  State<MusicApp> createState() => _MusicAppState();
}

class _MusicAppState extends State<MusicApp> with WidgetsBindingObserver {
  LibraryController? _accentLibrary;
  String? _accentTrack;
  int? _accentStamp;
  Future<Color?>? _coverAccent;
  (MusicAppearance?, int?, bool, bool)? _themeKey;
  late ThemeData _lightTheme;
  late ThemeData _darkTheme;

  @override
  void didHaveMemoryPressure() {
    widget.library.releaseImageCaches();
  }

  bool _visible = true;
  Timer? _trimTimer;
  AppIcon _automaticIcon = AppIcon.automatic.resolve(DateTime.now());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final visible =
        state == AppLifecycleState.resumed ||
        state == AppLifecycleState.inactive;
    if (visible != _visible) {
      setState(() => _visible = visible);
      widget.audio.setVisualsActive(visible);
      _trimTimer?.cancel();
      if (!visible) {
        _trimTimer = Timer(const Duration(seconds: 20), () {
          widget.library.releaseImageCaches();
          PaintingBinding.instance.imageCache.clear();
        });
      }
    }
    if (state != AppLifecycleState.resumed) return;
    final icon = AppIcon.automatic.resolve(DateTime.now());
    if (icon != _automaticIcon) setState(() => _automaticIcon = icon);
    unawaited(widget.library.syncAppIcon());
  }

  @override
  void dispose() {
    _trimTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<Color?>? _accentFor(String? id) {
    final stamp = id == null ? null : widget.library.thumbnailStamp(id);
    if (_accentTrack != id ||
        _accentStamp != stamp ||
        _accentLibrary != widget.library) {
      _accentStamp = stamp;
      _accentLibrary = widget.library;
      _accentTrack = id;
      _coverAccent = id == null ? null : _readAccent(id);
    }
    return _coverAccent;
  }

  Future<Color?> _readAccent(String id) async {
    try {
      return (await widget.library.coverPalette(id)).firstOrNull;
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final library = widget.library;
    final audio = widget.audio;
    return ListenableBuilder(
      listenable: Listenable.merge([library, library.themes]),
      builder: (context, _) {
        final theme = library.themes.active;
        return StreamBuilder(
          stream: library.artworkColors ? audio.mediaItem : null,
          initialData: audio.mediaItem.value,
          builder: (context, item) {
            final trackId = library.artworkColors
                ? audio.mediaItem.value?.id
                : null;
            return FutureBuilder<Color?>(
              future: _accentFor(trackId),
              builder: (context, cover) {
                final accent =
                    (cover.connectionState == ConnectionState.done
                            ? cover.data
                            : null)
                        ?.toARGB32() ??
                    (musicAccentOptions.containsKey(library.accentColor) &&
                            library.accentColor != 0
                        ? library.accentColor
                        : null);
                final fromCover =
                    trackId != null &&
                    cover.connectionState == ConnectionState.done &&
                    cover.hasData;
                final key = (theme, accent, fromCover, library.amoled);
                if (_themeKey != key) {
                  _lightTheme = musicTheme(
                    Brightness.light,
                    accent,
                    appearance: theme,
                    fromArtwork: fromCover,
                  );
                  _darkTheme = musicTheme(
                    Brightness.dark,
                    accent,
                    appearance: theme,
                    fromArtwork: fromCover,
                    amoled: library.amoled,
                  );
                  _themeKey = key;
                }
                return MaterialApp(
                  title: 'RP Music',
                  debugShowCheckedModeBanner: false,
                  theme: _lightTheme,
                  darkTheme: _darkTheme,
                  themeAnimationDuration: library.animateTabChanges
                      ? kThemeAnimationDuration
                      : Duration.zero,
                  themeMode: library.dark ? ThemeMode.dark : ThemeMode.light,
                  builder: (context, child) => AppIconScope(
                    icon: library.appIconPreference == AppIcon.automatic
                        ? _automaticIcon
                        : library.appIconPreference,
                    child: InterfaceScale(
                      scale: library.interfaceScalePercent / 100,
                      child: DefaultTextHeightBehavior(
                        textHeightBehavior: const TextHeightBehavior(
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                        child: TickerMode(
                          enabled: _visible,
                          child: ThemeBackdrop(child: child!),
                        ),
                      ),
                    ),
                  ),
                  home: library.needsWelcome
                      ? WelcomeView(
                          library: library,
                          notifications: widget.notifications,
                        )
                      : MusicHome(
                          library: library,
                          audio: audio,
                          notifications: widget.notifications,
                          updates: widget.updates,
                        ),
                );
              },
            );
          },
        );
      },
    );
  }
}

class MusicHome extends StatefulWidget {
  const MusicHome({
    super.key,
    required this.library,
    required this.audio,
    this.notifications,
    this.updates,
  });
  final LibraryController library;
  final MusicHandler audio;
  final AndroidNotifications? notifications;
  final UpdateController? updates;
  @override
  State<MusicHome> createState() => _MusicHomeState();
}

class _MusicHomeState extends State<MusicHome>
    with WidgetsBindingObserver, TickerProviderStateMixin {
  late final _tabTransition = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 220),
    value: 1,
  );
  late final _tabProgress = _tabTransition.drive(
    CurveTween(curve: Curves.easeOutCubic),
  );
  late final _tabOpacity = _tabProgress.drive(Tween(begin: .76, end: 1.0));
  late final _tabOffset = _tabProgress.drive(
    Tween(begin: const Offset(0, .012), end: Offset.zero),
  );

  late final _categoryTransition = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 280),
    value: 1,
  );
  late final _categoryProgress = _categoryTransition.drive(
    CurveTween(curve: Curves.easeOutCubic),
  );
  late final _categoryOpacity = _categoryProgress.drive(
    Tween(begin: .86, end: 1.0),
  );
  late final _categoryFromRight = _categoryProgress.drive(
    Tween(begin: const Offset(.085, 0), end: Offset.zero),
  );
  late final _categoryFromLeft = _categoryProgress.drive(
    Tween(begin: const Offset(-.085, 0), end: Offset.zero),
  );
  bool _categoryForward = true;

  bool get _fluidAnimations =>
      library.animateTabChanges && !MediaQuery.disableAnimationsOf(context);

  int page = 0;
  bool hideNavigation = false;
  int view = 0;
  double _librarySwipeDistance = 0;
  bool sortPlaylistsByCount = false;
  bool playlistsAscending = true;
  String query = '';
  bool searchExpanded = false;
  final searchFocus = FocusNode();
  String? group;
  Timer? debounce;
  Timer? _navigationTimer;
  Timer? _libraryCountTimer;
  bool _showLibraryCount = false;
  bool _wasScanning = false;

  bool _restoreWhenReady = false;
  void _watchLibraryScan() {
    if (_restoreWhenReady && !library.loading) {
      _restoreWhenReady = false;
      if (categoryOrder.contains(library.lastView)) {
        setState(() => view = library.lastView);
      }
    }
    if (_wasScanning == library.scanning) return;
    _wasScanning = library.scanning;
    _libraryCountTimer?.cancel();
    setState(() => _showLibraryCount = true);
    if (!library.scanning) {
      _libraryCountTimer = Timer(const Duration(seconds: 3), () {
        if (mounted) setState(() => _showLibraryCount = false);
      });
    }
  }

  StreamSubscription<String>? errors;
  final search = TextEditingController();
  LibraryController get library => widget.library;
  MusicHandler get audio => widget.audio;
  static const labels = ['Biblioteca', 'Estadísticas', 'Mix diario', 'Ajustes'];
  static const iconSlots = ['library', 'statistics', 'dailyMix', 'settings'];
  static const icons = [
    Icons.library_music_outlined,
    Icons.bar_chart_rounded,
    Icons.auto_awesome_rounded,
    Icons.settings_outlined,
  ];
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (categoryOrder.contains(library.lastView)) view = library.lastView;
    _restoreWhenReady = library.loading;
    _wasScanning = _showLibraryCount = library.scanning;
    library.addListener(_watchLibraryScan);
    errors = audio.errors.stream.listen((text) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(text)));
      }
    });
  }

  @override
  void dispose() {
    _tabTransition.dispose();
    _categoryTransition.dispose();
    WidgetsBinding.instance.removeObserver(this);
    library.removeListener(_watchLibraryScan);
    _navigationTimer?.cancel();
    _libraryCountTimer?.cancel();
    errors?.cancel();
    debounce?.cancel();
    search.dispose();
    searchFocus.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    audio.recordEvent('Ciclo de vida: ${state.name}');
    if (state != AppLifecycleState.resumed) unawaited(audio.saveSession());
    if (state == AppLifecycleState.resumed) {
      widget.notifications?.refresh();
    }
  }

  WeakReference<ScrollableState>? _lastScroll;
  void navigate(int value) => setState(() {
    if (page == value) {
      final scroll = _lastScroll?.target;
      final position = scroll != null && scroll.mounted
          ? scroll.position
          : null;
      if (position != null &&
          position.hasPixels &&
          position.hasContentDimensions) {
        if (_fluidAnimations) {
          position.animateTo(
            position.minScrollExtent,
            duration: const Duration(milliseconds: 320),
            curve: Curves.easeOutCubic,
          );
        } else {
          position.jumpTo(position.minScrollExtent);
        }
      }
      hideNavigation = false;
      _navigationTimer?.cancel();
      return;
    }
    _lastScroll = null;
    _navigationTimer?.cancel();
    searchFocus.unfocus();
    hideNavigation = false;
    if (page != value) {
      _categoryTransition.value = 1;
      if (_fluidAnimations) {
        _tabTransition.forward(from: 0);
      } else {
        _tabTransition.value = 1;
      }
    }
    page = value;
    group = null;
  });

  void openPlayingAlbum(Track track) {
    _navigationTimer?.cancel();
    debounce?.cancel();
    search.clear();
    searchFocus.unfocus();
    setState(() {
      _tabTransition.value = 1;
      _categoryTransition.value = 1;
      page = 0;
      library.rememberView(1);
      view = 1;
      group = track.albumKey;
      query = '';
      searchExpanded = false;
      hideNavigation = false;
    });
  }

  static const playlistsCategory = 5;
  bool get showingPlaylists => page == 0 && view == playlistsCategory;

  bool get showingAlbum => page == 0 && view == 1 && group != null;

  void toggleSearch() {
    setState(() {
      _navigationTimer?.cancel();
      hideNavigation = false;
      _lastScroll = null;
      searchExpanded = !searchExpanded;
      if (searchExpanded) group = null;
      if (!searchExpanded) {
        library.rememberSearch(search.text);
        debounce?.cancel();
        search.clear();
        query = '';
      }
    });
    if (searchExpanded) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && searchExpanded && !showingAlbum) {
          searchFocus.requestFocus();
        }
      });
    } else {
      searchFocus.unfocus();
    }
  }

  bool dismissHome() {
    if (group != null) {
      selectGroup(null);
    } else if (searchExpanded && page == 0) {
      toggleSearch();
    } else {
      return false;
    }
    return true;
  }

  void selectGroup(String? value) => setState(() {
    _lastScroll = null;
    _navigationTimer?.cancel();
    _categoryTransition.value = 1;
    group = value;
    hideNavigation = false;
  });

  bool onContentScroll(UserScrollNotification event) {
    if (event.depth == 0 &&
        event.metrics.axis == Axis.vertical &&
        event.direction != ScrollDirection.idle) {
      final hide =
          event.direction == ScrollDirection.reverse &&
          event.metrics.maxScrollExtent > event.metrics.minScrollExtent;
      _navigationTimer?.cancel();
      if (hide != hideNavigation) setState(() => hideNavigation = hide);
      if (!hide &&
          event.metrics.maxScrollExtent > event.metrics.minScrollExtent) {
        _navigationTimer = Timer(const Duration(seconds: 5), () {
          if (mounted && page < 3 && !searchFocus.hasFocus) {
            setState(() => hideNavigation = true);
          }
        });
      }
    }
    return false;
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, size) {
      final desktop = size.maxWidth >= 850;
      final keyboard = MediaQuery.viewInsetsOf(context).bottom > 0;
      final glass =
          Theme.of(context).extension<MusicAppearance>()?.isGlass == true;
      final floating = glass && !desktop && !keyboard;
      final overlayContent =
          floating &&
          !(page == 0 && searchExpanded) &&
          (page == 2 ||
              (page == 0 && view == 0 && group == null && !showingAlbum));
      Widget mini() => PlayerPanel(
        audio: audio,
        library: library,
        onOpenAlbum: openPlayingAlbum,
      );
      final scaffold = Scaffold(
        extendBody: overlayContent,
        body: SafeArea(
          bottom: !overlayContent,
          child: Row(
            children: [
              if (desktop)
                GlassNavigation(
                  child: NavigationRail(
                    extended: true,
                    minExtendedWidth: 240,
                    leading: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 28),
                      child: Text(
                        'RP Music',
                        style: TextStyle(
                          letterSpacing: -0.5,
                          fontSize: 24,
                          color: Color(0xff47efe0),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    destinations: [
                      for (var i = 0; i < labels.length; i++)
                        NavigationRailDestination(
                          icon: ThemeIcon(iconSlots[i], icons[i]),
                          label: Text(labels[i]),
                        ),
                    ],
                    selectedIndex: page,
                    onDestinationSelected: navigate,
                  ),
                ),
              if (desktop) const VerticalDivider(width: 1),
              Expanded(
                child: Column(
                  children: [
                    if (!showingAlbum)
                      ClipRect(
                        child: AnimatedAlign(
                          key: showingPlaylists
                              ? const ValueKey('playlist-tools')
                              : null,
                          alignment: Alignment.topCenter,
                          heightFactor:
                              showingPlaylists &&
                                  (group != null ||
                                      (!desktop && hideNavigation))
                              ? 0
                              : 1,
                          duration: MediaQuery.disableAnimationsOf(context)
                              ? Duration.zero
                              : const Duration(milliseconds: 180),
                          child: Padding(
                            padding: EdgeInsets.fromLTRB(
                              desktop ? 24 : 12,
                              desktop ? 20 : 4,
                              desktop ? 16 : 4,
                              4,
                            ),
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                border: glass
                                    ? Border(
                                        bottom: BorderSide(
                                          color: Theme.of(context).dividerColor
                                              .withValues(alpha: .18),
                                          width: .7,
                                        ),
                                      )
                                    : null,
                              ),
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(
                                  minHeight: 48,
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          if (page == 0 &&
                                              group == null &&
                                              (library.hasLibrary ||
                                                  showingPlaylists ||
                                                  library.playlists.isNotEmpty))
                                            libraryViewSelector()
                                          else
                                            Text(
                                              page == 0
                                                  ? 'Biblioteca'
                                                  : labels[page],
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: glass
                                                  ? Theme.of(context)
                                                        .textTheme
                                                        .titleLarge
                                                        ?.copyWith(
                                                          fontWeight:
                                                              FontWeight.w700,
                                                          fontSize: 21,
                                                        )
                                                  : headerTextStyle,
                                            ),
                                          if (page == 0 && _showLibraryCount)
                                            Text(
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              'Biblioteca · ${library.tracks.length} pistas${library.scanning ? ' · Metadatos ${library.scanProcessed}/${library.scanTotal}' : ''}',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall,
                                            ),
                                        ],
                                      ),
                                    ),
                                    if (page == 0 &&
                                        !glass &&
                                        (!showingPlaylists || group == null))
                                      IconButton(
                                        tooltip: searchExpanded
                                            ? 'Cerrar búsqueda'
                                            : 'Buscar',
                                        icon: searchExpanded
                                            ? const Icon(Icons.close)
                                            : const ThemeIcon(
                                                'search',
                                                Icons.search,
                                              ),
                                        onPressed: toggleSearch,
                                      ),
                                    if (showingPlaylists &&
                                        group == null &&
                                        !searchExpanded) ...[
                                      playlistOrderingControls(),
                                      IconButton(
                                        tooltip: 'Nueva lista',
                                        onPressed: createPlaylist,
                                        icon: const ThemeIcon('add', Icons.add),
                                      ),
                                    ],
                                    if (page == 0) libraryOptions(),
                                    if (page == 0 && desktop)
                                      FilledButton.tonalIcon(
                                        onPressed:
                                            library.scanning || library.choosing
                                            ? null
                                            : library.chooseRoot,
                                        icon: const ThemeIcon(
                                          'folder',
                                          Icons.folder_open,
                                        ),
                                        label: Text(
                                          desktop
                                              ? 'Elegir carpeta'
                                              : 'Carpeta',
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    if (!showingAlbum && !glass) librarySearchBar(),
                    if (widget.updates != null)
                      UpdateNotice(
                        updates: widget.updates!,
                        beforeInstall: audio.saveSession,
                      ),
                    if (library.scanning || library.loading)
                      const LinearProgressIndicator(minHeight: 2),
                    if (library.message != null)
                      MaterialBanner(
                        content: Text(library.message!),
                        actions: [
                          TextButton(
                            onPressed: () {
                              library.message = null;
                              setState(() {});
                            },
                            child: const Text('Entendido'),
                          ),
                        ],
                      ),
                    Expanded(
                      child: NotificationListener<ScrollNotification>(
                        onNotification: (event) {
                          if (event.depth == 0 &&
                              event.metrics.axis == Axis.vertical &&
                              event.context != null) {
                            final scroll = Scrollable.maybeOf(event.context!);
                            if (scroll != null &&
                                scroll != _lastScroll?.target) {
                              _lastScroll = WeakReference(scroll);
                            }
                          }
                          return !desktop &&
                              page < 3 &&
                              event is UserScrollNotification &&
                              onContentScroll(event);
                        },
                        child: ClipRect(
                          child: FadeTransition(
                            opacity: _fluidAnimations
                                ? _tabOpacity
                                : const AlwaysStoppedAnimation(1.0),
                            child: SlideTransition(
                              position: _fluidAnimations
                                  ? _tabOffset
                                  : const AlwaysStoppedAnimation(Offset.zero),
                              child: switch (page) {
                                0 => libraryView(),
                                1 => StatisticsView(
                                  stats: audio.listeningStats,
                                  library: library,
                                  audio: audio,
                                ),
                                2 => DailyMixView(
                                  library: library,
                                  audio: audio,
                                  saveAsPlaylist: saveMixAsPlaylist,
                                ),
                                _ => settingsView(),
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (glass &&
                        !showingAlbum &&
                        page == 0 &&
                        (!showingPlaylists || group == null))
                      if (searchExpanded)
                        TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0, end: 1),
                          duration:
                              library.animateTabChanges &&
                                  !MediaQuery.disableAnimationsOf(context)
                              ? const Duration(milliseconds: 220)
                              : Duration.zero,
                          builder: (context, t, child) => Transform.translate(
                            offset: Offset(0, 18 * (1 - t)),
                            child: Opacity(opacity: t, child: child),
                          ),
                          child: librarySearchBar(glass: true),
                        )
                      else if (desktop)
                        Align(
                          alignment: Alignment.centerRight,
                          child: IconButton(
                            tooltip: 'Buscar canciones',
                            icon: const Icon(Icons.search),
                            onPressed: toggleSearch,
                          ),
                        ),
                    if (!keyboard && !floating)
                      Padding(
                        padding: EdgeInsets.fromLTRB(
                          desktop ? 20 : 12,
                          8,
                          desktop ? 20 : 12,
                          8,
                        ),
                        child: PlayerPanel(
                          audio: audio,
                          library: library,
                          onOpenAlbum: openPlayingAlbum,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: desktop || keyboard
            ? null
            : BackdropGroup(
                child: SafeArea(
                  top: false,
                  bottom: floating,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (floating)
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 3,
                          ),
                          child: hideNavigation
                              ? Row(
                                  children: [
                                    GlassSurface(
                                      child: IconButton(
                                        tooltip: 'Mostrar navegación',
                                        icon: Icon(icons[page]),
                                        onPressed: () => setState(
                                          () => hideNavigation = false,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Expanded(child: mini()),
                                    if (page == 0 &&
                                        !showingAlbum &&
                                        (!showingPlaylists || group == null) &&
                                        !searchExpanded) ...[
                                      const SizedBox(width: 6),
                                      GlassSurface(
                                        child: IconButton(
                                          tooltip: 'Buscar canciones',
                                          icon: const Icon(Icons.search),
                                          onPressed: toggleSearch,
                                        ),
                                      ),
                                    ],
                                  ],
                                )
                              : Row(
                                  children: [
                                    Expanded(child: mini()),
                                    if (page == 0 &&
                                        !showingAlbum &&
                                        (!showingPlaylists || group == null) &&
                                        !searchExpanded) ...[
                                      const SizedBox(width: 6),
                                      GlassSurface(
                                        child: IconButton(
                                          tooltip: 'Buscar canciones',
                                          icon: const Icon(Icons.search),
                                          onPressed: toggleSearch,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                        ),
                      ClipRect(
                        child: AnimatedAlign(
                          key: const ValueKey('library-bottom-navigation'),
                          alignment: Alignment.topCenter,
                          heightFactor: hideNavigation ? 0 : 1,
                          duration: MediaQuery.disableAnimationsOf(context)
                              ? Duration.zero
                              : const Duration(milliseconds: 230),
                          curve: Curves.easeInOut,
                          child: IgnorePointer(
                            ignoring: hideNavigation,
                            child: ExcludeSemantics(
                              excluding: hideNavigation,
                              child: GlassNavigation(
                                child: SlideNavigation(
                                  selectedIndex: page,
                                  onDestinationSelected: navigate,
                                  destinations: [
                                    for (var i = 0; i < labels.length; i++)
                                      NavigationDestination(
                                        icon: ThemeIcon(iconSlots[i], icons[i]),
                                        label: labels[i],
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
      );
      return PopScope(
        canPop: group == null && !(page == 0 && searchExpanded),
        onPopInvokedWithResult: (didPop, _) {
          if (didPop) return;
          dismissHome();
        },
        child: PlayerKeyboard(
          audio: audio,
          onEscape: dismissHome,
          onSearch: page == 0 && !showingAlbum
              ? () {
                  if (searchExpanded) {
                    searchFocus.requestFocus();
                  } else {
                    toggleSearch();
                  }
                }
              : null,
          child: SafeArea(top: false, bottom: !desktop, child: scaffold),
        ),
      );
    },
  );

  Widget empty(String text, IconData icon, {Widget? action}) => Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!library.hasLibrary && page == 0) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                AppIconScope.of(context).asset,
                width: 96,
                height: 96,
              ),
            ),
            const SizedBox(height: 16),
          ],
          Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary
                  .withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(28),
            ),
            child: Icon(
              icon,
              size: 64,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            text,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          if (action != null)
            Padding(padding: const EdgeInsets.only(top: 20), child: action),
        ],
      ),
    ),
  );

  // Keep category IDs stable for group routing and playlist shortcuts.
  static const categoryOrder = [0, 4, playlistsCategory, 1, 2, 3];
  static const libraryViews = [
    'Canciones',
    'Álbumes',
    'Artistas',
    'Carpetas',
    'Favoritos',
    'Listas',
  ];

  TextStyle? get headerTextStyle => MediaQuery.sizeOf(context).width >= 850
      ? Theme.of(context).textTheme.headlineMedium
      : Theme.of(context).textTheme.titleLarge;

  static const viewIcons = [
    Icons.music_note_rounded,
    Icons.album_outlined,
    Icons.person_outline_rounded,
    Icons.folder_outlined,
    Icons.favorite_outline,
    Icons.queue_music,
  ];

  Widget librarySearchBar({bool glass = false}) {
    Widget fieldInput() => TextField(
      key: const ValueKey('library-search-field'),
      controller: search,
      focusNode: searchFocus,
      decoration: InputDecoration(
        filled: glass ? false : null,
        border: glass ? InputBorder.none : null,
        enabledBorder: glass ? InputBorder.none : null,
        focusedBorder: glass ? InputBorder.none : null,
        suffixIcon: glass
            ? IconButton(
                onPressed: toggleSearch,
                tooltip: 'Cerrar búsqueda',
                icon: const Icon(Icons.close),
              )
            : null,
        prefixIcon: ThemeIcon('search', Icons.search),
        hintText: 'Buscar en tu música',
      ),
      textInputAction: TextInputAction.search,
      onSubmitted: (value) {
        debounce?.cancel();
        library.rememberSearch(value);
        setState(() => query = searchKey(value));
      },
      onChanged: (value) {
        debounce?.cancel();
        debounce = Timer(const Duration(milliseconds: 180), () {
          if (mounted) {
            setState(() {
              query = searchKey(value);
              if (page == 0 && view != 1) {
                group = null;
              }
            });
          }
        });
      },
    );
    final field = page == 0 && searchExpanded
        ? Padding(
            key: const ValueKey('library-search'),
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
            child: glass
                ? GlassSurface(radius: 24, child: fieldInput())
                : fieldInput(),
          )
        : const SizedBox.shrink();
    if (MediaQuery.disableAnimationsOf(context)) return field;
    return AnimatedSize(
      alignment: Alignment.topCenter,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeInOut,
      child: field,
    );
  }

  void selectLibraryView(int value) {
    setState(() {
      _navigationTimer?.cancel();
      hideNavigation = false;
      if (value != view && _fluidAnimations) {
        _categoryForward =
            categoryOrder.indexOf(value) > categoryOrder.indexOf(view);
        _categoryTransition.forward(from: 0);
      } else {
        _categoryTransition.value = 1;
      }
      if (searchExpanded) {
        library.rememberSearch(search.text);
        debounce?.cancel();
        search.clear();
        searchFocus.unfocus();
        searchExpanded = false;
        query = '';
      }
      _lastScroll = null;
      library.rememberView(value);
      view = value;
      group = null;
    });
  }

  Future<void> openLibraryViewSelector() async {
    final selected = await showOptionSheet<int>(
      context: context,
      showDragHandle: true,
      scrollControlDisabledMaxHeightRatio: .85,
      builder: (sheet) {
        final colors = Theme.of(sheet).colorScheme;
        return SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  title: Text(
                    'Vista de biblioteca',
                    style: Theme.of(sheet).textTheme.titleMedium,
                  ),
                ),
                for (final index in categoryOrder)
                  ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    selected: index == view,
                    selectedTileColor: colors.primaryContainer,
                    selectedColor: colors.onPrimaryContainer,
                    leading: Icon(viewIcons[index]),
                    title: Text(
                      libraryViews[index],
                      style: index == view
                          ? const TextStyle(fontWeight: FontWeight.w700)
                          : null,
                    ),
                    onTap: () => Navigator.pop(sheet, index),
                  ),
              ],
            ),
          ),
        );
      },
    );
    if (mounted && selected != null) selectLibraryView(selected);
  }

  Widget libraryViewSelector() => Tooltip(
    message: 'Vista de biblioteca',
    child: Semantics(
      button: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: openLibraryViewSelector,
        child: SizedBox(
          height: 48,
          child: Row(
            children: [
              if (glassStyle)
                Icon(
                  Icons.keyboard_arrow_down_rounded,
                  size: 18,
                  color: Theme.of(context).colorScheme.primary,
                ),
              if (glassStyle) const SizedBox(width: 6),
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    libraryViews[view],
                    maxLines: 1,
                    style: headerTextStyle?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -.6,
                    ),
                  ),
                ),
              ),
              if (!glassStyle) ...[
                const SizedBox(width: 4),
                Icon(
                  Icons.expand_more_rounded,
                  size: 22,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ],
            ],
          ),
        ),
      ),
    ),
  );

  Widget libraryOptions() => IconButton(
    tooltip: 'Opciones de biblioteca',
    icon: const ThemeIcon('more', Icons.more_vert),
    onPressed: openLibraryOptions,
  );

  Future<void> openLibraryOptions() async {
    final hasRoot = library.hasLibrary;
    final canFilter =
        hasRoot &&
        !showingPlaylists &&
        (view == 0 || view == 4 || (view != 1 && group != null));
    final collection = group != null && (view == 2 || view == 3)
        ? tracksInOpenGroup(library.tracks.where(matchesSearch))
        : const <Track>[];
    final action = await showOptionSheet<VoidCallback>(
      context: context,
      showDragHandle: true,
      builder: (sheet) => SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (canFilter)
                ListTile(
                  leading: const ThemeIcon('filter', Icons.filter_list),
                  title: const Text('Filtrado'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.pop(sheet, openTrackOrdering),
                ),
              if (collection.isNotEmpty) ...[
                ListTile(
                  leading: const Icon(Icons.playlist_play_rounded),
                  title: const Text('Reproducir a continuación'),
                  onTap: () => Navigator.pop(sheet, () {
                    enqueueTracks(library.ordered(collection), next: true);
                  }),
                ),
                ListTile(
                  leading: const Icon(Icons.playlist_add_rounded),
                  title: const Text('Añadir al final de la cola'),
                  onTap: () => Navigator.pop(sheet, () {
                    enqueueTracks(library.ordered(collection), next: false);
                  }),
                ),
              ],
              ListTile(
                leading: const Icon(Icons.refresh_rounded),
                title: const Text('Actualizar'),
                enabled: hasRoot && !library.scanning,
                onTap: hasRoot && !library.scanning
                    ? () => Navigator.pop(sheet, () {
                        library.refresh();
                      })
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
    if (mounted) action?.call();
  }

  Future<void> openTrackOrdering() => showOrderingSheet(
    title: 'Ordenar canciones',
    options: trackSortOptions,
    selected: library.sort,
    onSelected: library.setSort,
    ascending: library.ascending,
    toggleDirection: library.toggleSortDirection,
  );

  Future<void> showOrderingSheet<T>({
    required String title,
    required List<(T, String, IconData)> options,
    required T selected,
    required ValueChanged<T> onSelected,
    required bool ascending,
    required VoidCallback toggleDirection,
  }) async {
    final action = await showOptionSheet<VoidCallback>(
      context: context,
      showDragHandle: true,
      scrollControlDisabledMaxHeightRatio: .85,
      builder: (sheet) => SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(
                  title,
                  style: Theme.of(sheet).textTheme.titleMedium,
                ),
              ),
              ListTile(
                leading: Icon(
                  ascending
                      ? Icons.arrow_downward_rounded
                      : Icons.arrow_upward_rounded,
                ),
                title: Text(ascending ? 'Descendente' : 'Ascendente'),
                onTap: () => Navigator.pop(sheet, toggleDirection),
              ),
              const Divider(height: 12),
              for (final (value, label, icon) in options)
                ListTile(
                  leading: Icon(icon),
                  title: Text(label),
                  selected: value == selected,
                  trailing: value == selected
                      ? const Icon(Icons.check_rounded)
                      : null,
                  onTap: () => Navigator.pop(sheet, () => onSelected(value)),
                ),
            ],
          ),
        ),
      ),
    );
    if (mounted) action?.call();
  }

  Widget orderingControls<T>({
    required String title,
    required List<(T, String, IconData)> options,
    required T selected,
    required ValueChanged<T> onSelected,
    required bool ascending,
    required VoidCallback toggleDirection,
  }) => IconButton(
    tooltip: 'Ordenar',
    icon: const ThemeIcon('filter', Icons.filter_list),
    onPressed: () => showOrderingSheet(
      title: title,
      options: options,
      selected: selected,
      onSelected: onSelected,
      ascending: ascending,
      toggleDirection: toggleDirection,
    ),
  );

  List<(TrackSort, String, IconData)> get trackSortOptions => [
    for (final value in TrackSort.values)
      (
        value,
        value.label,
        switch (value) {
          TrackSort.title => Icons.sort_by_alpha,
          TrackSort.artist => Icons.person_outline,
          TrackSort.album => Icons.album_outlined,
          TrackSort.duration => Icons.timer_outlined,
          TrackSort.modified => Icons.calendar_today_outlined,
          TrackSort.size => Icons.data_usage_outlined,
          TrackSort.filename => Icons.insert_drive_file_outlined,
        },
      ),
  ];

  Widget trackOrderingControls() => orderingControls(
    title: 'Ordenar canciones',
    selected: library.sort,
    options: trackSortOptions,
    onSelected: library.setSort,
    ascending: library.ascending,
    toggleDirection: library.toggleSortDirection,
  );

  bool matchesSearch(Track track) =>
      searchKey('${track.title} ${track.artist} ${track.album} ${track.folder}')
          .contains(query);

  Widget libraryView() {
    if (library.loading) {
      return empty('Abriendo tu biblioteca…', Icons.library_music_outlined);
    }
    if (searchExpanded) {
      return MusicResults(
        key: ValueKey(query),
        library: library,
        query: query,
        repeat: (term) {
          debounce?.cancel();
          search.text = term;
          setState(() => query = searchKey(term));
        },
        open: (category, key) {
          toggleSearch();
          selectLibraryView(category);
          selectGroup(key);
        },
        play: (songs, index) {
          library.rememberSearch(search.text);
          searchFocus.unfocus();
          audio.select(songs, index);
        },
        menu: (track) {
          library.rememberSearch(search.text);
          openTrackMenu(track, favorite: true);
        },
      );
    }
    if (!library.hasLibrary && !showingPlaylists) {
      return EmptyLibrary(
        onChoose: library.choosing ? null : library.chooseRoot,
        onScanDevice: library.choosing ? null : library.useDeviceLibrary,
        busy: library.choosing,
      );
    }
    if (view == 1 && group != null) {
      final detail = AlbumDetailView(
        key: ValueKey(group),
        tracks: library.tracks.where((t) => groupKey(t) == group).toList(),
        audio: audio,
        library: library,
        onBack: () => selectGroup(null),
        onTrackContext: (track, _) => openTrackMenu(track, favorite: true),
        onEnqueue: (tracks, next) => enqueueTracks(tracks, next: next),
        onSave: () => addAlbumToPlaylist(
          library.tracks.where((t) => groupKey(t) == group).toList(),
        ),
      );
      if (!_fluidAnimations) return detail;
      return ClipRect(
        child: TweenAnimationBuilder<double>(
          key: ValueKey(('album-entrance', group)),
          tween: Tween(begin: 0, end: 1),
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeOutCubic,
          child: detail,
          builder: (context, progress, child) => Opacity(
            opacity: .65 + .35 * progress,
            child: Transform.translate(
              offset: Offset(0, 12 * (1 - progress)),
              child: child,
            ),
          ),
        ),
      );
    }
    final filtered = library.tracks.where(matchesSearch);
    final content = switch (view) {
      playlistsCategory => playlistView(),
      0 => trackList(filtered.toList(), allowPullToRefresh: true),
      4 => trackList(
        filtered
            .where((track) => library.favorites.contains(track.id))
            .toList(),
        allowPullToRefresh: true,
        empty: 'Tus canciones favoritas aparecerán aquí.',
      ),
      _ => groupedTracks(filtered.toList()),
    };
    if (group != null) return content;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      dragStartBehavior: DragStartBehavior.down,
      onHorizontalDragStart: (_) => _librarySwipeDistance = 0,
      onHorizontalDragUpdate: (event) =>
          _librarySwipeDistance += event.delta.dx,
      onHorizontalDragEnd: (event) {
        final velocity = event.primaryVelocity ?? 0;
        if (_librarySwipeDistance.abs() < 64 && velocity.abs() < 650) return;
        final direction = _librarySwipeDistance.abs() >= 64
            ? _librarySwipeDistance
            : velocity;
        final target = categoryOrder.indexOf(view) + (direction < 0 ? 1 : -1);
        if (target >= 0 && target < categoryOrder.length) {
          selectLibraryView(categoryOrder[target]);
        }
      },
      child: RefreshIndicator(
        onRefresh: () => library.refresh(),
        semanticsLabel: 'Actualizar biblioteca',
        child: ClipRect(
          child: FadeTransition(
            opacity: _fluidAnimations
                ? _categoryOpacity
                : const AlwaysStoppedAnimation(1.0),
            child: SlideTransition(
              position: _fluidAnimations
                  ? (_categoryForward ? _categoryFromRight : _categoryFromLeft)
                  : const AlwaysStoppedAnimation(Offset.zero),
              child: content,
            ),
          ),
        ),
      ),
    );
  }

  Future<void> addAlbumToPlaylist(List<Track> album) async {
    final ids = album.map((t) => t.id).toList();
    final names =
        library.playlists.keys
            .where((name) => !library.automaticPlaylist(name))
            .toList()
          ..sort();
    (String?, bool)? target;
    if (names.isNotEmpty) {
      target = await showOptionSheet<(String?, bool)>(
        context: context,
        showDragHandle: true,
        builder: (context) => SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(context).height * 0.65,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'Añadir álbum a una lista',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    children: [
                      for (final name in names)
                        ListTile(
                          leading: const ThemeIcon(
                            'playlistAdd',
                            Icons.playlist_add,
                          ),
                          title: Text(name),
                          onTap: () => Navigator.pop(context, (name, false)),
                        ),
                    ],
                  ),
                ),
                ListTile(
                  leading: const ThemeIcon('add', Icons.add),
                  title: const Text('Crear nueva lista'),
                  onTap: () => Navigator.pop(context, (null, true)),
                ),
              ],
            ),
          ),
        ),
      );
      if (target == null || !mounted) return;
    } else {
      target = (null, true);
    }
    try {
      if (target.$2) {
        final name = await showDialog<String>(
          context: context,
          builder: (_) => const _PlaylistDialog(),
        );
        if (name == null) return;
        await library.createPlaylistWithTracks(name, ids);
      } else {
        await library.addTracksToPlaylist(target.$1!, ids);
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Álbum añadido a la lista')),
        );
      }
    } on FormatException catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.message.toString())));
      }
    }
  }

  void enqueueTracks(List<Track> tracks, {required bool next}) {
    final undo = audio.enqueue(tracks, next: next);
    if (undo == null) return;
    showQueueUndo(
      context,
      next ? 'Añadido a continuación' : 'Añadido a la cola',
      undo,
    );
  }

  Future<void> openTrackMenu(
    Track track, {
    bool favorite = false,
    String? playlist,
  }) async {
    final action = await showOptionSheet<String>(
      context: context,
      showDragHandle: true,
      scrollControlDisabledMaxHeightRatio: .85,
      builder: (sheet) => SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Artwork(id: track.id, library: library),
                title: Text(
                  track.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(sheet).textTheme.titleMedium,
                ),
                subtitle: track.artist.isEmpty
                    ? null
                    : Text(
                        track.artist,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
              ),
              const Divider(height: 12),
              for (final (value, label, icon, enabled) in trackOptions(
                track,
                favorite,
                playlist,
              ))
                ListTile(
                  leading: Icon(icon),
                  enabled: enabled,
                  title: Text(label),
                  onTap: enabled ? () => Navigator.pop(sheet, value) : null,
                ),
            ],
          ),
        ),
      ),
    );
    if (!mounted || action == null) return;
    if (action == 'remove-from-playlist' && playlist != null) {
      final undo = library.detachPlaylistTrack(playlist, track.id);
      if (undo != null) showQueueUndo(context, 'Quitada de la lista', undo);
    } else {
      runTrackAction(track, action);
    }
  }

  void runTrackAction(Track track, String value) {
    switch (value) {
      case 'queue-next':
        enqueueTracks([track], next: true);
      case 'queue-end':
        enqueueTracks([track], next: false);
      case 'favorite':
        toggleFavoriteWithUndo(context, library, track.id);
      case 'playlist':
        addSongToPlaylists(track);
      case 'details':
        showSongDetails(context, track);
      case 'delete':
        deleteTrack(track);
    }
  }

  List<(String, String, IconData, bool)> trackOptions(
    Track track,
    bool favorite,
    String? playlist,
  ) {
    final isFavorite = library.favorites.contains(track.id);
    return [
      if (playlist != null && !library.automaticPlaylist(playlist))
        (
          'remove-from-playlist',
          'Quitar de esta lista',
          Icons.playlist_remove,
          true,
        ),
      ('queue-next', 'Reproducir a continuación', Icons.queue_play_next, true),
      (
        'queue-end',
        'Añadir al final de la cola',
        Icons.queue_music_rounded,
        true,
      ),
      if (favorite && track.sourceId == null)
        (
          'favorite',
          isFavorite ? 'Quitar de favoritos' : 'Añadir a favoritos',
          isFavorite ? Icons.favorite : Icons.favorite_border,
          true,
        ),
      ('playlist', 'Añadir a una lista', Icons.playlist_add, true),
      ('details', 'Detalles de la canción', Icons.info_outline, true),
      if (track.sourceId == null &&
          !(Platform.isAndroid && library.scanWholeDevice))
        (
          'delete',
          'Eliminar del dispositivo',
          Icons.delete_outline,
          !library.scanning && !library.deleting,
        ),
    ];
  }

  Future<void> addSongToPlaylists(Track track) async {
    final names = library.playlists.keys
        .where((name) => !library.automaticPlaylist(name))
        .toList();
    final selected = <String>{};
    String? newName;
    String? validation;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, update) => AlertDialog(
          title: const Text('Añadir a una lista'),
          scrollable: true,
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final name in names)
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(name),
                  value:
                      selected.contains(name) ||
                      (library.playlists[name]?.contains(track.id) ?? false),
                  onChanged:
                      (library.playlists[name]?.contains(track.id) ?? false)
                      ? null
                      : (checked) => update(() {
                          if (checked == true) {
                            selected.add(name);
                          } else {
                            selected.remove(name);
                          }
                        }),
                ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const ThemeIcon('add', Icons.add),
                title: Text(newName ?? 'Crear lista'),
                onTap: () async {
                  final name = await showDialog<String>(
                    context: context,
                    builder: (_) => const _PlaylistDialog(),
                  );
                  if (!context.mounted || name == null) return;
                  final clean = name.trim();
                  update(() {
                    if (clean.isEmpty ||
                        clean.length > 80 ||
                        library.playlists.containsKey(clean)) {
                      validation = 'Elige un nombre nuevo para la lista.';
                    } else {
                      newName = clean;
                      validation = null;
                    }
                  });
                },
              ),
              if (validation != null) Text(validation!),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: selected.isEmpty && newName == null
                  ? null
                  : () => Navigator.pop(context, true),
              child: const Text('Añadir'),
            ),
          ],
        ),
      ),
    );
    if (!mounted || confirmed != true) return;
    try {
      await library.addSongToPlaylists(track.id, selected, newName: newName);
    } on FormatException catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.message.toString())));
      }
    }
  }

  String groupKey(Track t) => switch (view) {
    1 => t.albumKey,
    2 => t.artist,
    _ => t.folder,
  };
  List<Track> tracksInOpenGroup(Iterable<Track> tracks) => tracks
      .where(
        (track) => view == 2
            ? track.artists.any(
                (name) => Track.artistKey(name) == Track.artistKey(group!),
              )
            : groupKey(track) == group,
      )
      .toList();

  Widget groupedTracks(List<Track> tracks) {
    if (group != null) {
      final grouped = tracksInOpenGroup(tracks);
      return Column(
        children: [
          ListTile(
            leading: const ThemeIcon('back', Icons.arrow_back),
            title: Text(group!.split('\n').first),
            onTap: () => selectGroup(null),
          ),
          Expanded(child: trackList(grouped)),
        ],
      );
    }
    final groups = <String, List<Track>>{};
    final artistNames = <String, String>{};
    for (final track in tracks) {
      for (final name in view == 2 ? track.artists : [groupKey(track)]) {
        final key = view == 2
            ? artistNames.putIfAbsent(Track.artistKey(name), () => name)
            : name;
        groups.putIfAbsent(key, () => []).add(track);
      }
    }
    final keys = groups.keys.toList()
      ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
    if (keys.isEmpty) {
      return refreshableLibraryEmpty(
        empty('No hay resultados.', Icons.search_off),
      );
    }
    if (view == 1) {
      return LayoutBuilder(
        builder: (context, constraints) {
          final columns = max(2, ((constraints.maxWidth - 40) / 260).ceil());
          final tileWidth =
              (constraints.maxWidth - 40 - (columns - 1) * 12) / columns;
          return GridView.builder(
            key: PageStorageKey('library-grid-$view'),
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              mainAxisExtent:
                  tileWidth +
                  60 +
                  (MediaQuery.textScalerOf(context).scale(14) - 14) * 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: keys.length,
            itemBuilder: (context, index) {
              final key = keys[index];
              final items = groups[key]!;
              return PulseSurface(
                index: index,
                child: Card(
                  shape: libraryTileShape,
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => setState(() {
                      _categoryTransition.value = 1;
                      group = key;
                      hideNavigation = false;
                      debounce?.cancel();
                      search.clear();
                      query = '';
                      searchExpanded = false;
                      searchFocus.unfocus();
                    }),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                Artwork(
                                  id: items.first.id,
                                  library: library,
                                  size: double.infinity,
                                  cornerRadius: 16,
                                ),
                                Positioned(
                                  right: 6,
                                  bottom: 6,
                                  child: IconButton.filled(
                                    tooltip: 'Reproducir álbum',
                                    onPressed: () => audio.select(items, 0),
                                    icon: const ThemeIcon(
                                      'play',
                                      Icons.play_arrow,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            key.split('\n').first,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          Text(
                            items.first.artist,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          Text(
                            '${items.length} pistas',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      );
    }
    return ListView.builder(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      itemCount: keys.length,
      itemBuilder: (context, index) {
        final key = keys[index];
        final items = groups[key]!;
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 3),
          shape: libraryTileShape,
          clipBehavior: Clip.antiAlias,
          child: ListTile(
            leading: view == 2 && library.artistPhotosEnabled
                ? ArtistPhoto(
                    artist: key,
                    portraits: library.portraits,
                    trackTitle: items.isEmpty ? null : items.first.title,
                  )
                : ThemeIcon(
                    view == 2
                        ? 'artist'
                        : view == 1
                        ? 'album'
                        : 'folder',
                    view == 2
                        ? Icons.person_outline
                        : view == 1
                        ? Icons.album_outlined
                        : Icons.folder_outlined,
                  ),
            title: Text(
              key.split('\n').first == '.'
                  ? 'Carpeta raíz'
                  : key.split('\n').first,
            ),
            subtitle: Text(
              '${items.length} canciones${view == 1 ? ' · ${items.first.artist}' : ''}',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => selectGroup(key),
          ),
        );
      },
    );
  }

  Widget refreshableLibraryEmpty(Widget child) => CustomScrollView(
    physics: const AlwaysScrollableScrollPhysics(),
    slivers: [SliverFillRemaining(hasScrollBody: false, child: child)],
  );

  static const libraryTileShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(20)),
  );

  Widget trackList(
    List<Track> tracks, {
    String? playlist,
    Widget? header,
    bool allowPullToRefresh = false,
    String empty =
        'No hay canciones. Actualiza la carpeta o cambia tu búsqueda.',
  }) {
    if (tracks.isEmpty) {
      if (allowPullToRefresh && header == null) {
        return refreshableLibraryEmpty(
          this.empty(empty, Icons.music_note_outlined),
        );
      }
      return header == null
          ? this.empty(empty, Icons.music_note_outlined)
          : ListView(
              children: [
                header,
                Padding(padding: const EdgeInsets.all(24), child: Text(empty)),
              ],
            );
    }
    if (library.playlistMeta[playlist]?['keepTrackOrder'] != true) {
      tracks = library.ordered(tracks);
    }
    final listMix = playlist == null
        ? null
        : library.playlistMeta[playlist]?['mixEnabled'] == true;
    final interleave = playlist != null && listMix == true;
    final list = ListView.builder(
      physics: allowPullToRefresh
          ? const AlwaysScrollableScrollPhysics()
          : null,
      scrollCacheExtent: const ScrollCacheExtent.pixels(480),

      itemCount:
          (interleave ? tracks.length * 2 - 1 : tracks.length) +
          (header == null ? 0 : 1),
      itemBuilder: (context, index) {
        if (header != null) {
          if (index == 0) return header;
          index--;
        }
        if (interleave) {
          if (index.isOdd) {
            final pair = index ~/ 2;
            return Align(
              alignment: Alignment.center,
              child: TextButton.icon(
                icon: const ThemeIcon('mixer', Icons.tune),
                label: Text(
                  audio.styleFor(tracks[pair], tracks[pair + 1])?.name ??
                      'Transición automática',
                ),
                onPressed: () =>
                    openMixEditor(
                      context,
                      audio,
                      tracks,
                      pair,
                      library: library,
                      playlist: playlist,
                    ).then((_) {
                      if (mounted) setState(() {});
                    }),
              ),
            );
          }
          index = index ~/ 2;
        }
        final track = tracks[index];
        final tile = StreamBuilder(
          stream: audio.mediaItem,
          initialData: audio.mediaItem.value,
          builder: (context, current) {
            final selected = current.data?.id == track.id;
            final colors = Theme.of(context).colorScheme;
            return ListTile(
              shape: libraryTileShape,
              minTileHeight: glassStyle ? 66 : 60,
              tileColor: glassStyle
                  ? colors.surfaceContainerLow
                  : Colors.transparent,
              selected: selected,
              selectedTileColor: colors.primaryContainer,
              selectedColor: colors.onPrimaryContainer,
              leading: Artwork(
                id: track.id,
                library: library,
                modifiedMs: track.modifiedMs,
                cornerRadius: 12,
              ),
              title: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    track.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: selected ? FontWeight.w700 : null,
                    ),
                  ),
                  Text(
                    '${track.artist} · ${track.album}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: selected
                          ? colors.onPrimaryContainer
                          : colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              onTap: () => audio.select(
                tracks,
                index,
                mixList: playlist,
                listMixEnabled: listMix,
              ),
              trailing: selected
                  ? TrackPlaybackBars(
                      audio: audio,
                      animate: library.animateTabChanges,
                    )
                  : null,
            );
          },
        );
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
          child: Material(
            type: MaterialType.transparency,
            shape: libraryTileShape,
            clipBehavior: Clip.antiAlias,
            child: TrackContextRegion(
              open: (_) =>
                  openTrackMenu(track, favorite: true, playlist: playlist),
              child: tile,
            ),
          ),
        );
      },
    );
    return list;
  }

  Widget playlistOrderingControls() => orderingControls(
    title: 'Ordenar listas',
    selected: sortPlaylistsByCount,
    options: const [
      (false, 'Nombre', Icons.sort_by_alpha),
      (true, 'Cantidad de canciones', Icons.queue_music),
    ],
    onSelected: (value) => setState(() => sortPlaylistsByCount = value),
    ascending: playlistsAscending,
    toggleDirection: () =>
        setState(() => playlistsAscending = !playlistsAscending),
  );

  Widget playlistView() {
    if (group != null && library.playlists.containsKey(group)) {
      final name = group!;
      final tracks = library.playlistTracks(name);
      final missing = library.playlists[name]!.length - tracks.length;
      final mixEnabled = library.playlistMeta[name]?['mixEnabled'] == true;
      final colors = Theme.of(context).colorScheme;
      final mixForeground = mixEnabled
          ? colors.onPrimaryContainer
          : colors.onSurface;
      final keepTrackOrder =
          library.playlistMeta[name]?['keepTrackOrder'] == true;
      final minutes =
          tracks.fold<int>(0, (sum, t) => sum + t.durationMs) ~/ 60000;
      return Column(
        children: [
          ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 8),
            minLeadingWidth: 24,
            horizontalTitleGap: 8,
            leading: const ThemeIcon('back', Icons.arrow_back),
            title: Text(group!, maxLines: 1, overflow: TextOverflow.ellipsis),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!keepTrackOrder) trackOrderingControls(),
                CollectionOptions<String>(
                  tooltip: 'Opciones de la lista',
                  icon: const ThemeIcon('more', Icons.more_vert),
                  shape: optionMenuShape,
                  color: Theme.of(context).colorScheme.surfaceContainerHigh,
                  onSelected: (action) => runPlaylistAction(name, action),
                  itemBuilder: (_) => [
                    for (final (id, label) in playlistActions)
                      optionMenuItem(id, label, switch (id) {
                        'queue-end' => Icons.queue_music,
                        'queue-next' => Icons.playlist_play,
                        'cover' => Icons.photo_outlined,
                        _ => Icons.delete_outline,
                      }, enabled: !id.startsWith('queue') || tracks.isNotEmpty),
                  ],
                ),
              ],
            ),
            onTap: () => selectGroup(null),
          ),
          if (missing > 0)
            ListTile(
              title: Text('$missing canciones no disponibles en esta carpeta'),
              subtitle: const Text(
                'Se conservan por si vuelves a la carpeta anterior.',
              ),
              trailing: TextButton(
                onPressed: library.scanning
                    ? null
                    : () => library.removeMissingFromPlaylist(name),
                child: const Text('Quitar'),
              ),
            ),
          Expanded(
            child: trackList(
              tracks,
              playlist: name,
              header: CollectionHeader(
                title: name,
                label: library.automaticPlaylist(name)
                    ? 'Lista automática guardada'
                    : 'LISTA LOCAL',
                description:
                    '${tracks.length} canciones · $minutes min${missing > 0 ? ' · $missing no disponibles' : ''}',
                artwork: (size) =>
                    PlaylistCover(library: library, name: name, size: size),
                background: library.playlistMeta[name]?['cover'] is String
                    ? PlaylistCover(
                        library: library,
                        name: name,
                        size: 160,
                        showPlaceholder: false,
                      )
                    : null,
                actions: [
                  if (tracks.length > 1)
                    FilterChip(
                      shape: const StadiumBorder(),
                      showCheckmark: false,
                      avatar: ThemeIcon(
                        'mixer',
                        Icons.tune_rounded,
                        size: 18,
                        color: mixForeground,
                      ),
                      selectedColor: colors.primaryContainer,
                      labelStyle: TextStyle(color: mixForeground),
                      label: Text(mixEnabled ? 'Mix activo' : 'Activar mix'),
                      selected: mixEnabled,
                      onSelected: (enabled) {
                        audio.setListMix(name, enabled);
                        library.setPlaylistMix(name, enabled);
                      },
                    ),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 12,
                      ),
                    ),
                    onPressed: tracks.isEmpty
                        ? null
                        : () {
                            audio.shuffle = false;
                            audio.select(
                              keepTrackOrder ? tracks : library.ordered(tracks),
                              0,
                              mixList: name,
                              listMixEnabled: mixEnabled,
                            );
                          },
                    icon: const ThemeIcon('play', Icons.play_arrow),
                    label: const Text('Reproducir'),
                  ),
                  FilledButton.tonalIcon(
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 12,
                      ),
                    ),
                    onPressed: () {
                      if (tracks.isEmpty) return;
                      audio.shuffle = true;
                      audio.select(
                        library.ordered(tracks),
                        Random().nextInt(tracks.length),
                        mixList: name,
                        listMixEnabled: mixEnabled,
                      );
                    },
                    icon: const ThemeIcon('shuffle', Icons.shuffle),
                    label: const Text('Aleatorio'),
                  ),
                ],
              ),
              empty: missing > 0
                  ? 'Las canciones de esta lista están fuera de la carpeta actual.'
                  : 'Añade canciones desde el menú de la biblioteca.',
            ),
          ),
        ],
      );
    }
    final names = library.playlists.keys.toList()
      ..sort((a, b) {
        final countOrder = sortPlaylistsByCount
            ? library.playlists[a]!.length.compareTo(
                library.playlists[b]!.length,
              )
            : 0;
        final order = countOrder != 0
            ? countOrder
            : a.toLowerCase().compareTo(b.toLowerCase());
        return playlistsAscending ? order : -order;
      });
    return Column(
      children: [
        Expanded(
          child: names.isEmpty
              ? empty(
                  'Crea una lista para reunir tu música.',
                  Icons.queue_music,
                )
              : library.playlistGrid
              ? GridView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 220,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: names.length,
                  itemBuilder: (_, index) => playlistCard(names[index]),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: names.length,
                  itemBuilder: (_, index) {
                    final name = names[index];
                    final missing = library.missingInPlaylist(name);
                    return TrackContextRegion(
                      open: (_) => openPlaylistMenu(name),
                      child: Card(
                        margin: const EdgeInsets.symmetric(vertical: 3),
                        shape: libraryTileShape,
                        clipBehavior: Clip.antiAlias,
                        child: ListTile(
                          leading: PlaylistCover(library: library, name: name),
                          title: Text(name),
                          subtitle: Text(
                            '${(library.playlists[name]?.length ?? 0) - missing} disponibles'
                            '${missing > 0 ? ' · $missing no disponibles' : ''}',
                          ),
                          onTap: () => selectGroup(name),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  static const playlistActions = [
    ('queue-end', 'Añadir al final de la cola'),
    ('queue-next', 'Reproducir a continuación'),
    ('cover', 'Cambiar carátula'),
    ('delete', 'Eliminar lista'),
  ];

  Future<void> openPlaylistMenu(String name) async {
    final tracks = library.playlistTracks(name);
    final action = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        scrollable: true,
        title: Row(
          children: [
            PlaylistCover(library: library, name: name),
            const SizedBox(width: 12),
            Expanded(
              child: Text(name, maxLines: 2, overflow: TextOverflow.ellipsis),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final (id, label) in playlistActions)
              ListTile(
                title: Text(label),
                onTap: id.startsWith('queue') && tracks.isEmpty
                    ? null
                    : () => Navigator.pop(context, id),
              ),
          ],
        ),
      ),
    );
    if (mounted && action != null) await runPlaylistAction(name, action);
  }

  Future<void> runPlaylistAction(String name, String action) async {
    switch (action) {
      case 'queue-next':
      case 'queue-end':
        enqueueTracks(
          library.ordered(library.playlistTracks(name)),
          next: action == 'queue-next',
        );
      case 'cover':
        await choosePlaylistCover(context, library, name);
      case 'delete':
        await deletePlaylist(name);
    }
  }

  Widget playlistCard(String name) => TrackContextRegion(
    open: (_) => openPlaylistMenu(name),
    child: Card(
      margin: EdgeInsets.zero,
      shape: libraryTileShape,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => selectGroup(name),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: LayoutBuilder(
                builder: (_, bounds) => Center(
                  child: PlaylistCover(
                    library: library,
                    name: name,
                    size: bounds.maxHeight,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Future<void> deletePlaylist(String name) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar lista'),
        content: Text(
          '¿Eliminar «$name»? Las canciones seguirán en tu dispositivo y en tu biblioteca.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    selectGroup(null);
    await library.deletePlaylist(name);
  }

  Future<void> saveMixAsPlaylist(String suggestion, List<String> ids) async {
    final name = await showDialog<String>(
      context: context,
      builder: (_) => _PlaylistDialog(initialName: suggestion),
    );
    if (name == null || !mounted) return;
    try {
      await library.createPlaylistWithTracks(name, ids, keepTrackOrder: true);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Mix guardado en Biblioteca → Listas'),
          action: SnackBarAction(
            label: 'Ver lista',
            onPressed: () {
              navigate(0);
              selectLibraryView(playlistsCategory);
              selectGroup(name.trim());
            },
          ),
        ),
      );
    } on FormatException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.message)));
    }
  }

  Future<void> createPlaylist() async {
    final name = await showDialog<String>(
      context: context,
      builder: (_) => const _PlaylistDialog(),
    );
    if (name != null) await library.addPlaylist(name);
  }

  Future<void> deleteTrack(Track track) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('¿Eliminar del dispositivo?'),
        content: Text(
          'Se borrará el archivo de «${track.title}» y se quitará de favoritos y listas. Esta acción no se puede deshacer.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Eliminar archivo'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    final success = await library.deleteTrack(
      track,
      beforeDelete: () async {
        if (audio.mediaItem.value?.id == track.id) await audio.stop();
      },
    );
    if (success) await audio.removeTrack(track.id);
  }

  bool get glassStyle =>
      Theme.of(context).extension<MusicAppearance>()?.isGlass == true;

  Widget settingsView() => SearchableSettings(
    builder: (matches) => [
      if (matches('Perfil nombre foto avatar ${library.profileName}'))
        Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Card(
            margin: EdgeInsets.zero,
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              leading: ProfileAvatar(
                photo: library.profilePhoto,
                radius: glassStyle ? 28 : 20,
              ),
              title: Text(
                library.profileName.isEmpty ? 'Perfil' : library.profileName,
              ),
              subtitle: const Text('Personaliza tu perfil'),
              minVerticalPadding: glassStyle ? 16 : null,
              trailing: Icon(
                Icons.chevron_right,
                color: glassStyle
                    ? Theme.of(context).colorScheme.primary
                    : null,
              ),
              onTap: () => Navigator.of(context).push<void>(
                MaterialPageRoute(
                  builder: (_) => ProfileView(library: library),
                ),
              ),
            ),
          ),
        ),
      SettingsSection(
        overview: true,
        title: 'Preferencias',
        children: [
          ...settingsDestination(
            matches,
            'preferencias escala tamaño icono liquid glass',
            'Apariencia',
            Icons.palette_outlined,
            'Temas, modo oscuro y vista de listas',
            appearanceSettings,
          ),
          ...settingsDestination(
            matches,
            'preferencias crossfade gapless',
            'Reproducción',
            Icons.headphones_outlined,
            'Repetición, fundido y normalización',
            playbackSettings,
          ),
          ...settingsDestination(
            matches,
            'preferencias permisos escaneo',
            'Biblioteca',
            Icons.library_music_outlined,
            'Carpeta de música y permisos',
            librarySettings,
          ),
          if (audio.listeningStats case final stats?)
            ...settingsDestination(
              matches,
              'respaldo backup',
              'Copia de estadísticas',
              Icons.backup_outlined,
              'Guardar o restaurar tu historial de escucha',
              (_, _) => [StatisticsBackupSettings(stats: stats)],
            ),
        ],
      ),
      if (matches('Apoyar el proyecto estrella GitHub'))
        SettingsSection(
          title: 'Apoyar el proyecto',
          children: [
            ListTile(
              leading: const SettingsIcon(Icons.star_outline_rounded),
              title: const Text('Dar una estrella en GitHub'),
              subtitle: const Text(
                '¿Te gusta RP Music? Podés apoyar el proyecto con una estrella.',
              ),
              onTap: () => AboutView.openRepository(context),
            ),
          ],
        ),
      if (Platform.isWindows ||
          Platform.isAndroid ||
          widget.notifications != null)
        SettingsSection(
          overview: true,
          title: 'Sistema',
          children: [
            if (Platform.isWindows || widget.notifications != null)
              ...settingsDestination(
                matches,
                'sistema notificaciones batería',
                'Reproducción en segundo plano',
                Icons.play_circle_outline,
                'Controles del sistema',
                backgroundSettings,
              ),
            if (Platform.isAndroid)
              ...settingsDestination(
                matches,
                'sistema',
                'Pantalla de inicio',
                Icons.widgets_outlined,
                'Widget de reproducción',
                homeWidgetSettings,
              ),
          ],
        ),
      SettingsSection(
        overview: true,
        title: 'Información',
        children: [
          ...settingsDestination(
            matches,
            'información actualizaciones licencias',
            'Acerca de RP Music',
            Icons.info_outline,
            widget.updates == null
                ? 'Versión de la app'
                : 'Versión y actualizaciones',
            (_, _) => [
              const AboutView(),
              if (widget.updates case final updates?)
                UpdateSettings(
                  updates: updates,
                  beforeInstall: audio.saveSession,
                ),
            ],
          ),
        ],
      ),
    ],
  );

  Iterable<Widget> settingsDestination(
    bool Function(String) matches,
    String aliases,
    String title,
    IconData icon,
    String subtitle,
    List<Widget> Function(BuildContext, StateSetter) controls,
  ) sync* {
    String? hit;
    if (!matches('')) {
      // Read the same labels as the destination so new controls are searchable.
      // These widgets are inspected only. The opened page builds live controls.
      final labels = settingsLabels(controls(context, (_) {}));
      for (final label in labels) {
        if (matches(label)) {
          hit = label;
          break;
        }
      }
      if (hit == null &&
          !matches('$title $subtitle $aliases ${labels.join(" ")}')) {
        return;
      }
    }
    yield ListTile(
      leading: SettingsIcon(icon),
      title: Text(title),
      subtitle: hit != null
          ? Text(hit)
          : glassStyle
          ? null
          : Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Navigator.of(context).push<void>(
        MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: Text(title)),
            body: SafeArea(
              child: ListenableBuilder(
                listenable: library,
                builder: (_, _) => StatefulBuilder(
                  builder: (context, redraw) =>
                      SettingsList(children: controls(context, redraw)),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> appearanceSettings(BuildContext context, StateSetter redraw) => [
    SettingsSection(
      title: 'Personalización',
      children: [
        ListTile(
          leading: const ThemeIcon('themes', Icons.palette_outlined),
          title: const Text('Temas'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.of(context).push<void>(
            MaterialPageRoute(
              builder: (_) => Scaffold(
                appBar: AppBar(title: const Text('Temas')),
                body: SafeArea(child: ThemeLibraryView(themes: library.themes)),
              ),
            ),
          ),
        ),
        InterfaceScaleSetting(
          percent: library.interfaceScalePercent,
          onChanged: library.setInterfaceScalePercent,
        ),
        ListTile(
          leading: const SettingsIcon(Icons.lyrics_outlined),
          title: const Text('Letras sincronizadas'),
          subtitle: Text(library.lyricStyle),
          onTap: () async {
            final selected = await showOptionSheet<String>(
              context: context,
              isScrollControlled: true,
              builder: (_) => LyricPreview(
                initial: library.lyricStyle,
                animate: library.animateTabChanges,
              ),
            );
            if (selected != null) await library.setLyricStyle(selected);
          },
        ),
        if (glassStyle)
          SettingsChoice<bool>(
            icon: Icons.gradient,
            title: 'Fondo de Liquid Glass',
            value: library.glassPalette,
            options: const {
              false: 'Carátula desenfocada',
              true: 'Colores de la carátula',
            },
            onChanged: library.setGlassPalette,
          ),
        AppIconSetting(
          preference: library.appIconPreference,
          onChanged: library.setAppIcon,
        ),
        SettingsChoice<bool>(
          icon: Icons.view_list_outlined,
          title: 'Vista de listas',
          value: library.playlistGrid,
          options: const {false: 'Lista', true: 'Tarjetas'},
          onChanged: library.setPlaylistGrid,
        ),
        SwitchListTile(
          secondary: const SettingsIcon(Icons.dark_mode_outlined),
          title: const Text('Tema oscuro'),

          value: library.dark,
          onChanged: library.setDark,
        ),
        SwitchListTile(
          secondary: const SettingsIcon(Icons.contrast_rounded),
          title: const Text('Negro AMOLED'),
          subtitle: const Text('Usa un fondo negro puro con el tema oscuro.'),
          value: library.dark && library.amoled,
          onChanged: library.dark ? library.setAmoled : null,
        ),
        SettingsChoice<int>(
          icon: Icons.palette_outlined,
          title: 'Color de la app',
          value: musicAccentOptions.containsKey(library.accentColor)
              ? library.accentColor
              : 0,
          preview: (key) {
            final palette = musicTheme(
              Theme.of(context).brightness,
              key == 0 ? null : key,
              appearance: library.themes.active,
              amoled: library.amoled,
            ).colorScheme;
            return Container(
              width: 54,
              height: 36,
              decoration: BoxDecoration(
                color: palette.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Icon(
                  Icons.play_circle_fill_rounded,
                  color: palette.primary,
                ),
              ),
            );
          },
          options: musicAccentOptions,
          onChanged: library.setAccentColor,
        ),
        SwitchListTile(
          secondary: const SettingsIcon(Icons.color_lens_outlined),
          title: const Text('Colores de la carátula'),
          subtitle: const Text(
            'Adapta el color de la app a la canción que suena.',
          ),
          value: library.artworkColors,
          onChanged: library.setArtworkColors,
        ),
        SwitchListTile(
          secondary: const SettingsIcon(Icons.motion_photos_on_outlined),
          title: const Text('Animaciones fluidas'),
          subtitle: const Text(
            'Suaviza la navegación y los cambios de canción en el reproductor.',
          ),
          value: library.animateTabChanges,
          onChanged: library.setAnimateTabChanges,
        ),
      ],
    ),
    SettingsSection(
      title: 'Collage del mix',
      children: [
        ListTile(
          leading: const SettingsIcon(Icons.dashboard_customize_outlined),
          title: const Text('Estilo del collage'),
          subtitle: Text(MixCollageStyle.fromName(library.mixCollage).label),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => chooseMixCollage(context, library),
        ),
        SwitchListTile(
          secondary: const SettingsIcon(Icons.shuffle_rounded),
          title: const Text('Cambiar el estilo cada día'),
          value: library.rotateMixCollage,
          onChanged: library.setRotateMixCollage,
        ),
      ],
    ),
    SettingsSection(
      title: 'Imágenes de artistas',
      children: [
        SwitchListTile(
          secondary: const SettingsIcon(Icons.person_outline),
          key: const ValueKey('artist-photo-consent'),
          title: const Text('Fotos de artistas'),
          subtitle: const Text(
            'Al activar, se consultan el nombre y una canción en Deezer; Wikimedia sirve de respaldo por nombre. Las fotos se guardan en este dispositivo.',
          ),
          value: library.artistPhotosEnabled,
          onChanged: library.setArtistPhotosEnabled,
        ),
      ],
    ),
  ];

  List<Widget> playbackSettings(BuildContext context, StateSetter redraw) => [
    SettingsSection(
      title: 'Cola',
      children: [
        SettingsChoice<AudioServiceRepeatMode>(
          icon: Icons.repeat_rounded,
          title: 'Repetición',
          value: audio.repeatMode,
          options: const {
            AudioServiceRepeatMode.none: 'Desactivada',
            AudioServiceRepeatMode.all: 'Toda la cola',
            AudioServiceRepeatMode.one: 'Una canción',
          },
          onChanged: (mode) =>
              redraw(() => unawaited(audio.setRepeatMode(mode))),
        ),
      ],
    ),
    SettingsSection(
      title: 'Transiciones',
      children: [
        SwitchListTile(
          secondary: const SettingsIcon(Icons.linear_scale_rounded),
          title: const Text('Reproducción sin pausas'),
          subtitle: const Text('Se aplica en transiciones sin fundido.'),
          value: audio.gapless,
          onChanged: (value) =>
              redraw(() => unawaited(audio.setGapless(value))),
        ),
        SwitchListTile(
          secondary: const SettingsIcon(Icons.graphic_eq),
          title: const Text('Mixer local'),
          subtitle: const Text(
            'Alinea la entrada con el pulso de la pista anterior cuando sus ritmos son compatibles.',
          ),
          value: audio.mixerEnabled,
          onChanged: (enabled) =>
              redraw(() => unawaited(audio.setMixer(enabled))),
        ),
        SwitchListTile(
          secondary: const SettingsIcon(Icons.multitrack_audio_rounded),
          title: const Text('Fundido entre canciones'),
          subtitle: const Text(
            'Mezcla las pistas cuando avanzan automáticamente.',
          ),
          value: audio.crossfadeSeconds > 0,
          onChanged: (enabled) {
            redraw(() => unawaited(audio.setCrossfade(enabled: enabled)));
          },
        ),
        SwitchListTile(
          secondary: const SettingsIcon(Icons.skip_next_rounded),
          title: const Text('Fundido al cambiar manualmente'),
          subtitle: const Text(
            'Se aplica al saltar o elegir otra canción mientras suena música.',
          ),
          value: audio.manualCrossfade,
          onChanged: (enabled) {
            redraw(() => unawaited(audio.setManualCrossfade(enabled)));
          },
        ),
        if (audio.crossfadeSeconds > 0 || audio.manualCrossfade)
          ListTile(
            title: Text('Duración: ${audio.crossfadeLength} s'),
            subtitle: Slider(
              min: 1,
              max: 12,
              divisions: 11,
              value: audio.crossfadeLength.toDouble(),
              label: '${audio.crossfadeLength} s',
              onChanged: (value) {
                redraw(
                  () => unawaited(
                    audio.setCrossfade(
                      enabled: audio.crossfadeSeconds > 0,
                      seconds: value.round(),
                    ),
                  ),
                );
              },
            ),
          ),
      ],
    ),
    SettingsSection(
      title: 'Volumen',
      children: [
        SettingsChoice<ReplayGainMode>(
          icon: Icons.volume_up_outlined,
          title: 'Normalización de volumen (ReplayGain)',
          value: audio.replayGainMode,
          options: const {
            ReplayGainMode.off: 'Desactivada',
            ReplayGainMode.track: 'Por canción',
            ReplayGainMode.album: 'Por álbum',
          },
          onChanged: (mode) =>
              redraw(() => unawaited(audio.setReplayGain(mode))),
        ),
      ],
    ),
  ];

  List<Widget> backgroundSettings(BuildContext context, StateSetter redraw) => [
    if (Platform.isWindows)
      SettingsSection(
        title: 'Bandeja del sistema',
        children: [
          SwitchListTile(
            secondary: const SettingsIcon(Icons.minimize_rounded),
            title: const Text('Seguir reproduciendo al cerrar la ventana'),
            subtitle: const Text(
              'Para cerrar RP Music por completo, elige Salir en la bandeja.',
            ),
            value: library.closeToTray,
            onChanged: library.setCloseToTray,
          ),
        ],
      ),
    if (widget.notifications case final notifications?) ...[
      ListenableBuilder(
        listenable: notifications,
        builder: (context, _) => SettingsSection(
          title: 'Notificaciones',
          children: [
            ListTile(
              leading: const SettingsIcon(Icons.notifications_outlined),
              title: const Text('Controles de reproducción'),
              subtitle: Text(switch (notifications.enabled) {
                true => 'Permiso concedido',
                false => 'Permiso desactivado',
                null => 'Estado del permiso sin comprobar',
              }),
              trailing: notifications.enabled == true
                  ? Icon(
                      Icons.check_circle_outline,
                      color: Theme.of(context).colorScheme.primary,
                    )
                  : null,
            ),
            if (notifications.enabled != true)
              ListTile(
                leading: const SettingsIcon(
                  Icons.notifications_active_outlined,
                ),
                title: const Text('Solicitar permiso'),
                trailing: const Icon(Icons.chevron_right),
                onTap: notifications.request,
              ),
            ListTile(
              leading: const SettingsIcon(Icons.settings_outlined),
              title: const Text('Abrir ajustes de notificaciones'),
              trailing: const Icon(Icons.open_in_new, size: 18),
              onTap: notifications.openSettings,
            ),
          ],
        ),
      ),
      SettingsSection(
        title: 'Batería y diagnóstico',
        children: [
          ListTile(
            leading: const SettingsIcon(Icons.battery_saver_outlined),
            title: const Text('Restricciones de batería'),
            subtitle: const Text(
              'Revisa si Android limita la app en segundo plano.',
            ),
            trailing: const Icon(Icons.open_in_new, size: 18),
            onTap: notifications.openBatterySettings,
          ),
          ListTile(
            leading: const SettingsIcon(Icons.monitor_heart_outlined),
            title: const Text('Diagnóstico multimedia'),
            subtitle: const Text(
              'Consulta el estado del audio y del servicio.',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => showDiagnostics(context, audio, notifications),
          ),
        ],
      ),
    ],
  ];

  List<Widget> homeWidgetSettings(BuildContext context, StateSetter redraw) => [
    SettingsSection(
      title: 'Widget de reproducción',
      children: [
        const ListTile(
          leading: SettingsIcon(Icons.widgets_outlined),
          title: Text('Controles en la pantalla de inicio'),
          subtitle: Text(
            'Carátula, pausa y cambio de canción sin abrir RP Music.',
          ),
        ),
        ListTile(
          leading: const SettingsIcon(Icons.add_to_home_screen),
          title: const Text('Añadir widget'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () async {
            var offered = false;
            try {
              offered = await HomeWidget.pin();
            } catch (_) {}
            if (!context.mounted) return;
            if (!offered) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Mantén pulsada la pantalla de inicio → Widgets → RP Music.',
                  ),
                ),
              );
            }
          },
        ),
      ],
    ),
  ];

  Future<void> confirmLibraryWriteAccess(
    BuildContext context,
    String root,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: const Text('¿Permitir eliminar archivos?'),
        content: const Text(
          'Android te pedirá seleccionar la misma carpeta de música para dar permiso de escritura. Podrás seguir escuchando si cancelas.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialog, true),
            child: const Text('Continuar'),
          ),
        ],
      ),
    );
    if (context.mounted && confirmed == true && library.root == root) {
      await library.requestWriteAccess();
    }
  }

  List<Widget> librarySettings(BuildContext context, StateSetter redraw) {
    final busy = library.scanning || library.choosing || library.deleting;
    return [
      SettingsSection(
        title: 'Almacenamiento',
        children: [
          ListTile(
            leading: const SettingsIcon(Icons.library_music_outlined),
            title: const Text('Origen de la biblioteca'),
            subtitle: Text(
              library.scanWholeDevice
                  ? 'Todo el dispositivo'
                  : 'Carpeta de música',
            ),
            trailing: const Icon(Icons.expand_more_rounded),
            onTap: busy
                ? null
                : () async {
                    final mode = await showOptionSheet<bool>(
                      context: context,
                      showDragHandle: true,
                      builder: (sheet) => SafeArea(
                        top: false,
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ListTile(
                                leading: const Icon(Icons.folder_open_outlined),
                                title: const Text('Carpeta de música'),
                                subtitle: const Text(
                                  'Incluye las subcarpetas.',
                                ),
                                selected: !library.scanWholeDevice,
                                onTap: () => Navigator.pop(sheet, false),
                              ),
                              ListTile(
                                leading: const Icon(
                                  Icons.library_music_outlined,
                                ),
                                title: const Text('Todo el dispositivo'),
                                subtitle: Text(
                                  Platform.isAndroid
                                      ? 'Audio indexado por Android. Requiere permiso de lectura.'
                                      : 'Busca archivos de audio en las unidades disponibles.',
                                ),
                                selected: library.scanWholeDevice,
                                onTap: () => Navigator.pop(sheet, true),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                    if (!context.mounted || mode == null) return;
                    if (mode) {
                      await library.useDeviceLibrary();
                    } else {
                      await library.useFolderLibrary();
                    }
                  },
          ),
          if (!library.scanWholeDevice)
            ListTile(
              leading: const ThemeIcon('folder', Icons.folder_open),
              title: const Text('Carpeta de música'),
              subtitle: Text(
                library.root == null
                    ? 'Sin seleccionar'
                    : LibraryController.folderLabel(library.root!),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: busy ? null : library.chooseRoot,
            ),
          if (library.scanning) const LinearProgressIndicator(),
          if (library.message case final message?)
            ListTile(subtitle: Text(message)),
        ],
      ),
      SettingsSection(
        title: 'Filtros de escaneo',
        children: [
          SettingsChoice<int>(
            icon: Icons.timer_outlined,
            title: 'Duración mínima',
            value: library.minimumAudioSeconds,
            options: {
              0: 'Sin mínimo',
              15: '15 segundos',
              30: '30 segundos',
              60: '1 minuto',
              120: '2 minutos',
              if (![0, 15, 30, 60, 120].contains(library.minimumAudioSeconds))
                library.minimumAudioSeconds:
                    '${library.minimumAudioSeconds} segundos',
            },
            onChanged: library.setMinimumAudioSeconds,
          ),
          ListTile(
            leading: const SettingsIcon(Icons.create_new_folder_outlined),
            title: const Text('Excluir carpeta'),
            subtitle: const Text('También se excluyen sus subcarpetas.'),
            trailing: const Icon(Icons.add),
            onTap: busy ? null : library.addExcludedFolder,
          ),
          for (final folder in library.excludedFolders)
            ListTile(
              leading: const Icon(Icons.folder_off_outlined),
              title: Text(LibraryController.folderLabel(folder)),
              trailing: IconButton(
                tooltip: 'Quitar exclusión',
                onPressed: busy
                    ? null
                    : () => library.removeExcludedFolder(folder),
                icon: const Icon(Icons.close),
              ),
            ),
        ],
      ),
      if (Platform.isAndroid && !library.scanWholeDevice)
        SettingsSection(
          title: 'Permisos de archivos',
          children: [
            FutureBuilder<bool>(
              key: ValueKey(library.root),
              future: library.root == null
                  ? null
                  : library.files.hasWriteAccess(library.root!),
              builder: (context, status) {
                final root = library.root;
                final granted = status.data == true;
                final canRequest =
                    !busy &&
                    root != null &&
                    status.connectionState == ConnectionState.done &&
                    !granted;
                return ListTile(
                  leading: const SettingsIcon(Icons.folder_shared_outlined),
                  title: const Text('Permitir eliminar archivos'),
                  subtitle: Text(
                    root == null
                        ? 'Elige primero una carpeta de música.'
                        : granted
                        ? 'Permiso concedido para esta carpeta.'
                        : status.hasError
                        ? 'No se pudo comprobar el permiso.'
                        : status.connectionState == ConnectionState.waiting
                        ? 'Comprobando permiso…'
                        : 'Permiso sin conceder.',
                  ),
                  trailing: Icon(
                    granted ? Icons.check_circle_outline : Icons.chevron_right,
                  ),
                  onTap: canRequest
                      ? () => confirmLibraryWriteAccess(context, root)
                      : null,
                );
              },
            ),
          ],
        ),
    ];
  }
}

class _PlaylistDialog extends StatefulWidget {
  const _PlaylistDialog({this.initialName});
  final String? initialName;
  @override
  State<_PlaylistDialog> createState() => _PlaylistDialogState();
}

class _PlaylistDialogState extends State<_PlaylistDialog> {
  late final text = TextEditingController(text: widget.initialName);
  @override
  void dispose() {
    text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Nueva lista'),
    content: TextField(
      controller: text,
      autofocus: true,
      maxLength: 80,
      decoration: const InputDecoration(labelText: 'Nombre'),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancelar'),
      ),
      FilledButton(
        onPressed: () => Navigator.pop(context, text.text),
        child: Text(widget.initialName == null ? 'Crear' : 'Guardar'),
      ),
    ],
  );
}

class PlayerPanel extends StatefulWidget {
  const PlayerPanel({
    super.key,
    required this.audio,
    required this.library,
    this.expanded = false,
    this.onOpenAlbum,
    this.artworkFirst = true,
  });
  final ValueChanged<Track>? onOpenAlbum;
  final bool expanded;
  final bool artworkFirst;
  final MusicHandler audio;
  final LibraryController library;
  @override
  State<PlayerPanel> createState() => _PlayerPanelState();
}

class _PlayerPanelState extends State<PlayerPanel> {
  MusicHandler get audio => widget.audio;
  LibraryController get library => widget.library;
  bool opening = false;
  Future<void> openPlayer() async {
    if (opening) return;
    opening = true;
    try {
      if (Platform.isAndroid) {
        await const MethodChannel('rp_music/system')
            .invokeMethod<void>('playerImmersive', true);
      }
      if (!mounted) return;
      Widget buildPlayer(BuildContext context) => _DragPlayer(
        child: PlayerKeyboard(
          audio: audio,
          expanded: true,
          onEscape: () {
            Navigator.of(context).maybePop();
            return true;
          },
          child: _PlayerBackdrop(
            audio: audio,
            library: library,
            child: ThemeBackdrop(
              opaque: true,
              child: Scaffold(
                backgroundColor:
                    Theme.of(context).extension<MusicAppearance>()?.isGlass ==
                        true
                    ? Colors.transparent
                    : null,
                appBar: AppBar(
                  backgroundColor:
                      Theme.of(context).extension<MusicAppearance>()?.isGlass ==
                          true
                      ? Colors.transparent
                      : null,
                  centerTitle: Platform.isAndroid ? true : null,
                  title: Platform.isAndroid
                      ? _PlayerHandle()
                      : const Text(
                          'Ahora suena',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                  actions: [
                    PlayerOptions(
                      library: library,
                      audio: audio,
                      onOpenAlbum: widget.onOpenAlbum,
                    ),
                  ],
                  leading: IconButton(
                    tooltip: 'Cerrar reproductor',
                    onPressed: () => Navigator.pop(context),
                    icon: ThemeIcon(
                      'back',
                      Icons.arrow_back,
                      color: playerGlassInk(context),
                    ),
                  ),
                ),
                body: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 720),
                        child: PlayerPanel(
                          audio: audio,
                          library: library,
                          expanded: true,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      final animate =
          library.animateTabChanges && !MediaQuery.disableAnimationsOf(context);
      final route = Platform.isAndroid
          ? PageRouteBuilder<void>(
              opaque: false,
              transitionDuration: animate
                  ? const Duration(milliseconds: 240)
                  : Duration.zero,
              reverseTransitionDuration: animate
                  ? const Duration(milliseconds: 200)
                  : Duration.zero,
              pageBuilder: (context, _, _) => buildPlayer(context),
              transitionsBuilder: (context, animation, _, child) =>
                  SlideTransition(
                    position: Tween(begin: const Offset(0, 1), end: Offset.zero)
                        .animate(
                          CurvedAnimation(
                            parent: animation,
                            curve: Curves.easeOutCubic,
                          ),
                        ),
                    child: child,
                  ),
            )
          : MaterialPageRoute<void>(
              fullscreenDialog: true,
              builder: buildPlayer,
            );
      await Navigator.of(context).push(route);
    } finally {
      opening = false;
      if (Platform.isAndroid) {
        await const MethodChannel('rp_music/system')
            .invokeMethod<void>('playerImmersive', false);
      }
    }
  }

  @override
  Widget build(BuildContext context) => StreamBuilder(
    stream: audio.mediaItem,
    initialData: audio.mediaItem.value,
    builder: (context, item) {
      final track = item.data;
      if (widget.expanded) {
        return ExpandedPlayer(
          audio: audio,
          library: library,
          artworkFirst: widget.artworkFirst,
        );
      }
      final glass =
          Theme.of(context).extension<MusicAppearance>()?.isGlass == true;
      final panel = TrackSwipe(
        audio: audio,
        onSwipeUp: openPlayer,
        child: Material(
          color: glass
              ? Colors.transparent
              : Theme.of(context).colorScheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(20),
          clipBehavior: Clip.antiAlias,
          child: Tooltip(
            message: 'Abrir reproductor',
            child: InkWell(
              onTap: openPlayer,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  StreamBuilder(
                    stream: audio.positionStream,
                    initialData: audio.player.position,
                    builder: (context, position) => StreamBuilder(
                      stream: audio.durationStream,
                      initialData: audio.player.duration,
                      builder: (context, duration) {
                        final total = duration.data?.inMilliseconds ?? 0;
                        return LinearProgressIndicator(
                          minHeight: 3,
                          value: total > 0
                              ? ((position.data?.inMilliseconds ?? 0) / total)
                                    .clamp(0.0, 1.0)
                              : 0,
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      children: [
                        Expanded(
                          child: SongTransition(
                            trackId: track?.id,
                            enabled: library.animateTabChanges,
                            alignment: Alignment.centerLeft,
                            child: Row(
                              children: [
                                Artwork(id: track?.id, library: library),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        track?.title ?? 'Elige una canción',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Text(
                                        track?.artist ?? 'Tu biblioteca local',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (!glass)
                          IconButton(
                            tooltip: 'Favorito',
                            onPressed: track == null
                                ? null
                                : () => toggleFavoriteWithUndo(
                                    context,
                                    library,
                                    track.id,
                                  ),
                            icon: ThemeFavoriteIcon(
                              selected: library.favorites.contains(track?.id),
                            ),
                          ),
                        StreamBuilder(
                          stream: audio.playerStateStream,
                          initialData: audio.player.playerState,
                          builder: (context, state) => IconButton.filled(
                            tooltip: audio.player.playing
                                ? 'Pausar'
                                : 'Reproducir',
                            onPressed: () => audio.player.playing
                                ? audio.pause()
                                : audio.play(),
                            icon: ThemeIcon(
                              audio.player.playing ? 'pause' : 'play',
                              audio.player.playing
                                  ? Icons.pause
                                  : Icons.play_arrow,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      return glass ? GlassSurface(child: panel) : panel;
    },
  );
}

class _DragPlayer extends StatefulWidget {
  const _DragPlayer({required this.child});
  final Widget child;
  @override
  State<_DragPlayer> createState() => _DragPlayerState();
}

class _DragPlayerState extends State<_DragPlayer> {
  double offset = 0;
  bool dragging = false;
  @override
  Widget build(BuildContext context) {
    if (!Platform.isAndroid) return widget.child;
    return GestureDetector(
      onVerticalDragStart: (_) => setState(() => dragging = true),
      onVerticalDragUpdate: (d) => setState(
        () => offset = (offset + d.delta.dy).clamp(
          0,
          MediaQuery.sizeOf(context).height,
        ),
      ),
      onVerticalDragCancel: () => setState(() {
        offset = 0;
        dragging = false;
      }),
      onVerticalDragEnd: (d) {
        if (offset > 70 || (offset > 12 && (d.primaryVelocity ?? 0) > 300)) {
          Navigator.pop(context);
          return;
        }
        setState(() {
          offset = 0;
          dragging = false;
        });
      },
      child: AnimatedSlide(
        duration: dragging ? Duration.zero : const Duration(milliseconds: 160),
        offset: Offset(0, offset / MediaQuery.sizeOf(context).height),
        child: widget.child,
      ),
    );
  }
}

class _PlayerHandle extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: 'Minimizar reproductor',
    child: GestureDetector(
      onTap: () => Navigator.pop(context),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        height: 48,
        width: 180,
        child: Center(
          child: Container(
            width: 42,
            height: 4,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
      ),
    ),
  );
}

class _PlayerBackdrop extends StatelessWidget {
  const _PlayerBackdrop({
    required this.audio,
    required this.library,
    required this.child,
  });
  final MusicHandler audio;
  final LibraryController library;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (theme.extension<MusicAppearance>()?.isGlass != true) return child;
    final dark = theme.brightness == Brightness.dark;
    return Stack(
      fit: StackFit.expand,
      children: [
        ColoredBox(color: theme.colorScheme.surface),
        ExcludeSemantics(
          child: StreamBuilder(
            stream: audio.mediaItem.map((item) => item?.id).distinct(),
            initialData: audio.mediaItem.value?.id,
            builder: (_, current) => library.glassPalette
                ? FutureBuilder<List<Color>>(
                    future: current.data == null
                        ? null
                        : library.coverPalette(current.data!),
                    builder: (_, result) {
                      final tones = result.data ?? [];
                      return DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              ...tones,
                              if (tones.isEmpty) theme.colorScheme.surface,
                              theme.colorScheme.surface,
                            ],
                          ),
                        ),
                      );
                    },
                  )
                : RepaintBoundary(
                    child: ClipRect(
                      child: ImageFiltered(
                        imageFilter: ImageFilter.blur(
                          sigmaX: 42,
                          sigmaY: 42,
                          tileMode: TileMode.clamp,
                        ),
                        child: Artwork(
                          id: current.data,
                          library: library,
                          size: double.infinity,
                          cornerRadius: 0,
                          blurredBackground: true,
                          showPlaceholder: false,
                        ),
                      ),
                    ),
                  ),
          ),
        ),
        ColoredBox(
          color: dark ? const Color(0x99000000) : const Color(0xbbffffff),
        ),
        child,
      ],
    );
  }
}

int artworkDecodeWidth(double logical, double density) {
  final pixels = logical * density;
  for (final width in const [64, 96, 128, 192, 256, 384, 600]) {
    if (pixels <= width) return width;
  }
  return 600;
}

class Artwork extends StatefulWidget {
  const Artwork({
    super.key,
    required this.id,
    required this.library,
    this.size = 44,
    this.blurredBackground = false,
    this.modifiedMs,
    this.showPlaceholder = true,
    this.cornerRadius = 8,
  });
  final String? id;
  final int? modifiedMs;
  final double size;
  final bool blurredBackground;
  final bool showPlaceholder;
  final double cornerRadius;
  final LibraryController library;
  @override
  State<Artwork> createState() => _ArtworkState();
}

class _ArtworkState extends State<Artwork> {
  Future<Uint8List?>? image;
  int? loadedStamp;
  bool get useThumbnail => widget.blurredBackground || widget.size <= 180;
  int stamp(String id) =>
      widget.modifiedMs ?? widget.library.thumbnailStamp(id);

  @override
  void initState() {
    super.initState();
    load();
  }

  @override
  void didUpdateWidget(Artwork old) {
    super.didUpdateWidget(old);
    if (old.id != widget.id ||
        (widget.id != null && loadedStamp != stamp(widget.id!)) ||
        old.library != widget.library ||
        (old.blurredBackground || old.size <= 180) != useThumbnail) {
      load();
    }
  }

  void load() {
    final id = widget.id;
    loadedStamp = id == null ? null : stamp(id);
    image = id == null
        ? null
        : useThumbnail
        ? widget.library.thumbnail(id, stamp(id))
        : widget.library.artwork(id);
  }

  Widget placeholder() => widget.showPlaceholder
      ? const ColoredBox(
          color: Color(0xff272a32),
          child: ThemeIcon('album', Icons.album_outlined),
        )
      : const SizedBox.shrink();

  @override
  Widget build(BuildContext context) => SizedBox(
    width: widget.size,
    height: widget.size,
    child: ClipRRect(
      borderRadius: BorderRadius.circular(widget.cornerRadius),
      child: FutureBuilder(
        key: ValueKey((widget.id, loadedStamp, useThumbnail)),
        future: image,
        initialData: widget.id == null
            ? null
            : useThumbnail
            ? widget.library.cachedThumbnail(widget.id!, stamp(widget.id!))
            : widget.library.cachedArtwork(widget.id),
        builder: (context, snapshot) {
          final bytes = snapshot.data;
          if (bytes == null) return placeholder();
          final density = MediaQuery.devicePixelRatioOf(context);
          Widget imageAt(double width) => Image.memory(
            bytes,
            fit: BoxFit.cover,
            cacheWidth: widget.blurredBackground
                ? 128
                : artworkDecodeWidth(width, density),
            errorBuilder: (_, _, _) => placeholder(),
          );
          if (widget.size.isFinite || widget.blurredBackground) {
            return imageAt(widget.size);
          }
          return LayoutBuilder(
            builder: (_, box) => imageAt(max(box.maxWidth, box.maxHeight)),
          );
        },
      ),
    ),
  );
}
