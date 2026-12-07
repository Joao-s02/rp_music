import 'mix_editor.dart';
import 'slide_navigation.dart';
import 'music_search.dart';
import 'lyric_preview.dart';

import 'package:flutter/services.dart' show MethodChannel;

import 'statistics_backup_settings.dart';
import '../data/replay_gain.dart';
import 'playback_queue.dart';
import 'daily_mix_view.dart';
import 'now_playing_bars.dart';
import 'song_transition.dart';
import '../artists/artist_portraits.dart';
import 'pulse_surface.dart';
import 'expanded_player.dart';
import 'player_equalizer.dart' show showPlayerEqualizer;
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
import '../l10n/l10n.dart';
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
                  locale: library.locale,
                  supportedLocales: AppLocalizations.supportedLocales,
                  localizationsDelegates: AppLocalizations.localizationsDelegates,
                  localeResolutionCallback: (locale, supported) {
                    if (locale != null) {
                      for (final candidate in supported) {
                        if (candidate.languageCode == locale.languageCode) {
                          return candidate;
                        }
                      }
                    }
                    return const Locale('en');
                  },
                  theme: _lightTheme,
                  darkTheme: _darkTheme,
                  themeAnimationDuration: library.animateTabChanges
                      ? kThemeAnimationDuration
                      : Duration.zero,
                  themeMode: switch (library.themeMode) {
                    AppThemeMode.system => ThemeMode.system,
                    AppThemeMode.light => ThemeMode.light,
                    AppThemeMode.dark => ThemeMode.dark,
                  },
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
  ({String rawText, String query, int previousView})? _returnToSearch;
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
  static const iconSlots = ['library', 'dailyMix', 'settings'];
  static const icons = [
    Icons.library_music_outlined,
    Icons.auto_awesome_rounded,
    Icons.settings_outlined,
  ];

  List<String> _navLabels(AppLocalizations l10n) => [
    l10n.navLibrary,
    l10n.navDailyMix,
    l10n.navSettings,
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
    _returnToSearch = null;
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
      _returnToSearch = null;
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
        _returnToSearch = null;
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
    if (value == null && _returnToSearch != null) {
      final saved = _returnToSearch!;
      _returnToSearch = null;
      view = saved.previousView;
      library.rememberView(saved.previousView);
      group = null;
      search.text = saved.rawText;
      query = saved.query;
      searchExpanded = true;
      hideNavigation = false;
      return;
    }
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
          if (mounted && page < 2 && !searchFocus.hasFocus) {
            setState(() => hideNavigation = true);
          }
        });
      }
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final labels = _navLabels(l10n);
    return LayoutBuilder(
      builder: (context, size) {
      final desktop = size.maxWidth >= 850;
      final keyboard = MediaQuery.viewInsetsOf(context).bottom > 0;
      final glass =
          Theme.of(context).extension<MusicAppearance>()?.isGlass == true;
      final floating = glass && !desktop && !keyboard;
      final overlayContent = floating;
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
                                                  ? l10n.navLibrary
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
                                              library.scanning
                                                  ? l10n.libraryTrackCountScanningStatus(
                                                      library.tracks.length,
                                                      library.scanProcessed,
                                                      library.scanTotal,
                                                    )
                                                  : l10n.libraryTrackCountStatus(
                                                      library.tracks.length,
                                                    ),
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
                                            ? l10n.closeSearch
                                            : l10n.search,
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
                                        tooltip: l10n.newPlaylist,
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
                                              ? l10n.chooseFolder
                                              : l10n.folderShort,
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
                            child: Text(l10n.understood),
                          ),
                        ],
                      ),
                    Expanded(
                      child: Builder(
                        builder: (bodyContext) => Stack(
                          children: [
                            NotificationListener<ScrollNotification>(
                            onNotification: (event) {
                              if (event.depth == 0 &&
                                  event.metrics.axis == Axis.vertical &&
                                  event.context != null) {
                                final scroll = Scrollable.maybeOf(
                                  event.context!,
                                );
                                if (scroll != null &&
                                    scroll != _lastScroll?.target) {
                                  _lastScroll = WeakReference(scroll);
                                }
                              }
                              return !desktop &&
                                  page < 2 &&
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
                                      : const AlwaysStoppedAnimation(
                                          Offset.zero,
                                        ),
                                  child: switch (page) {
                                    0 => libraryView(),
                                    1 => DailyMixView(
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
                          if (glass &&
                              !showingAlbum &&
                              page == 0 &&
                              (!showingPlaylists || group == null) &&
                              searchExpanded)
                            Positioned(
                              left: 0,
                              right: 0,
                              bottom: floating
                                  ? MediaQuery.paddingOf(bodyContext).bottom
                                  : 0,
                              child: BackdropGroup(
                                child: TweenAnimationBuilder<double>(
                                  tween: Tween(begin: 0, end: 1),
                                  duration:
                                      library.animateTabChanges &&
                                          !MediaQuery.disableAnimationsOf(
                                            bodyContext,
                                          )
                                      ? const Duration(milliseconds: 220)
                                      : Duration.zero,
                                  builder: (context, t, child) =>
                                      Transform.translate(
                                        offset: Offset(0, 18 * (1 - t)),
                                        child: Opacity(opacity: t, child: child),
                                      ),
                                  child: librarySearchBar(glass: true),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (glass &&
                        !showingAlbum &&
                        page == 0 &&
                        (!showingPlaylists || group == null) &&
                        !searchExpanded &&
                        desktop)
                      Align(
                        alignment: Alignment.centerRight,
                        child: IconButton(
                          tooltip: l10n.searchSongs,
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
                                        tooltip: l10n.showNavigationTooltip,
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
                                          tooltip: l10n.searchSongs,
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
                                          tooltip: l10n.searchSongs,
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
                                  haptics: library.hapticsEnabled,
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
  }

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
  List<String> _libraryViewLabels(AppLocalizations l10n) => [
    l10n.libraryCategorySongs,
    l10n.libraryCategoryAlbums,
    l10n.libraryCategoryArtists,
    l10n.libraryCategoryFolders,
    l10n.libraryCategoryFavorites,
    l10n.libraryCategoryPlaylists,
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
    final l10n = context.l10n;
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
                tooltip: l10n.closeSearch,
                icon: const Icon(Icons.close),
              )
            : null,
        prefixIcon: ThemeIcon('search', Icons.search),
        hintText: l10n.searchInYourMusic,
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
      _returnToSearch = null;
      _lastScroll = null;
      library.rememberView(value);
      view = value;
      group = null;
    });
  }

  Future<void> openLibraryViewSelector() async {
    final l10n = context.l10n;
    final viewLabels = _libraryViewLabels(l10n);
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
                    l10n.libraryViewTitle,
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
                      viewLabels[index],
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

  Widget libraryViewSelector() {
    final l10n = context.l10n;
    final viewLabels = _libraryViewLabels(l10n);
    return Tooltip(
      message: l10n.libraryViewTitle,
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
                      viewLabels[view],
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
  }

  Widget libraryOptions() => IconButton(
    tooltip: context.l10n.libraryOptionsTooltip,
    icon: const ThemeIcon('more', Icons.more_vert),
    onPressed: openLibraryOptions,
  );

  Future<void> openLibraryOptions() async {
    final l10n = context.l10n;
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
                  title: Text(l10n.filtering),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.pop(sheet, openTrackOrdering),
                ),
              if (collection.isNotEmpty) ...[
                ListTile(
                  leading: const Icon(Icons.playlist_play_rounded),
                  title: Text(l10n.playNext),
                  onTap: () => Navigator.pop(sheet, () {
                    enqueueTracks(library.ordered(collection), next: true);
                  }),
                ),
                ListTile(
                  leading: const Icon(Icons.playlist_add_rounded),
                  title: Text(l10n.addToEndOfQueue),
                  onTap: () => Navigator.pop(sheet, () {
                    enqueueTracks(library.ordered(collection), next: false);
                  }),
                ),
              ],
              ListTile(
                leading: const Icon(Icons.refresh_rounded),
                title: Text(l10n.refresh),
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
    title: context.l10n.sortSongs,
    options: trackSortOptions(context.l10n),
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
    final l10n = context.l10n;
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
                title: Text(ascending ? l10n.descending : l10n.ascending),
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
    tooltip: context.l10n.orderTooltip,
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

  List<(TrackSort, String, IconData)> trackSortOptions(AppLocalizations l10n) => [
    for (final value in TrackSort.values)
      (
        value,
        switch (value) {
          TrackSort.title => l10n.sortByTitle,
          TrackSort.artist => l10n.sortByArtist,
          TrackSort.album => l10n.sortByAlbum,
          TrackSort.duration => l10n.sortByDuration,
          TrackSort.modified => l10n.sortByModified,
          TrackSort.size => l10n.sortBySize,
          TrackSort.filename => l10n.sortByFilename,
        },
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
    title: context.l10n.sortSongs,
    selected: library.sort,
    options: trackSortOptions(context.l10n),
    onSelected: library.setSort,
    ascending: library.ascending,
    toggleDirection: library.toggleSortDirection,
  );

  bool matchesSearch(Track track) =>
      searchKey('${track.title} ${track.artist} ${track.album} ${track.folder}')
          .contains(query);

  Widget libraryView() {
    final l10n = context.l10n;
    if (library.loading) {
      return empty(l10n.openingYourLibrary, Icons.library_music_outlined);
    }
    if (searchExpanded) {
      return MusicResults(
        key: ValueKey(query),
        library: library,
        query: query,
        extraBottomPadding: glassStyle ? 76 : 0,
        repeat: (term) {
          debounce?.cancel();
          search.text = term;
          setState(() => query = searchKey(term));
        },
        open: (category, key) {
          library.rememberSearch(search.text);
          debounce?.cancel();
          searchFocus.unfocus();
          setState(() {
            _returnToSearch = (
              rawText: search.text,
              query: query,
              previousView: view,
            );
            _lastScroll = null;
            _navigationTimer?.cancel();
            _categoryTransition.value = 1;
            searchExpanded = false;
            query = '';
            view = category;
            library.rememberView(category);
            group = key;
            hideNavigation = false;
          });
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
        empty: l10n.favoritesEmpty,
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
        semanticsLabel: l10n.pullToRefreshLibrary,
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
    final l10n = context.l10n;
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
                    l10n.addAlbumToPlaylist,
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
                  title: Text(l10n.createNewPlaylist),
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
          SnackBar(content: Text(l10n.albumAddedToPlaylist)),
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
      next ? context.l10n.addedNext : context.l10n.addedToQueue,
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
      if (undo != null) {
        showQueueUndo(context, context.l10n.removedFromPlaylist, undo);
      }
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
    final l10n = context.l10n;
    final isFavorite = library.favorites.contains(track.id);
    return [
      if (playlist != null && !library.automaticPlaylist(playlist))
        (
          'remove-from-playlist',
          l10n.removeFromThisPlaylist,
          Icons.playlist_remove,
          true,
        ),
      ('queue-next', l10n.playNext, Icons.queue_play_next, true),
      (
        'queue-end',
        l10n.addToEndOfQueue,
        Icons.queue_music_rounded,
        true,
      ),
      if (favorite && track.sourceId == null)
        (
          'favorite',
          isFavorite ? l10n.removeFromFavorites : l10n.addToFavorites,
          isFavorite ? Icons.favorite : Icons.favorite_border,
          true,
        ),
      ('playlist', l10n.addToPlaylist, Icons.playlist_add, true),
      ('details', l10n.songDetails, Icons.info_outline, true),
      if (track.sourceId == null &&
          !(Platform.isAndroid && library.scanWholeDevice))
        (
          'delete',
          l10n.deleteFromDevice,
          Icons.delete_outline,
          !library.scanning && !library.deleting,
        ),
    ];
  }

  Future<void> addSongToPlaylists(Track track) async {
    final l10n = context.l10n;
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
          title: Text(l10n.addToPlaylist),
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
                title: Text(newName ?? l10n.createPlaylistLabel),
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
                      validation = l10n.chooseNewPlaylistName;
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
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: selected.isEmpty && newName == null
                  ? null
                  : () => Navigator.pop(context, true),
              child: Text(l10n.addAction),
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
        empty(context.l10n.noResultsDot, Icons.search_off),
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
            padding: EdgeInsets.fromLTRB(
              20,
              12,
              20,
              20 + MediaQuery.paddingOf(context).bottom,
            ),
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
                                    tooltip: context.l10n.playAlbum,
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
                            context.l10n.tracksCount(items.length),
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
      padding: EdgeInsets.fromLTRB(
        12,
        0,
        12,
        MediaQuery.paddingOf(context).bottom,
      ),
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
                  ? context.l10n.rootFolder
                  : key.split('\n').first,
            ),
            subtitle: Text(
              view == 1
                  ? context.l10n.songsCountWithArtist(
                      items.length,
                      items.first.artist,
                    )
                  : context.l10n.songsCount(items.length),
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
    String? empty,
  }) {
    final l10n = context.l10n;
    final emptyMessage = empty ?? l10n.emptyTracksFallback;
    if (tracks.isEmpty) {
      if (allowPullToRefresh && header == null) {
        return refreshableLibraryEmpty(
          this.empty(emptyMessage, Icons.music_note_outlined),
        );
      }
      return header == null
          ? this.empty(emptyMessage, Icons.music_note_outlined)
          : ListView(
              children: [
                header,
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(emptyMessage),
                ),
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

  Widget playlistOrderingControls() {
    final l10n = context.l10n;
    return orderingControls(
      title: l10n.sortPlaylists,
      selected: sortPlaylistsByCount,
      options: [
        (false, l10n.sortByName, Icons.sort_by_alpha),
        (true, l10n.sortBySongCount, Icons.queue_music),
      ],
      onSelected: (value) => setState(() => sortPlaylistsByCount = value),
      ascending: playlistsAscending,
      toggleDirection: () =>
          setState(() => playlistsAscending = !playlistsAscending),
    );
  }

  Widget playlistView() {
    final l10n = context.l10n;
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
                  tooltip: l10n.playlistOptionsTooltip,
                  icon: const ThemeIcon('more', Icons.more_vert),
                  shape: optionMenuShape,
                  color: Theme.of(context).colorScheme.surfaceContainerHigh,
                  onSelected: (action) => runPlaylistAction(name, action),
                  itemBuilder: (_) => [
                    for (final (id, label) in _playlistActions(l10n))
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
              title: Text(l10n.playlistMissingCount(missing)),
              subtitle: Text(l10n.playlistMissingSubtitle),
              trailing: TextButton(
                onPressed: library.scanning
                    ? null
                    : () => library.removeMissingFromPlaylist(name),
                child: Text(l10n.removeAction),
              ),
            ),
          Expanded(
            child: trackList(
              tracks,
              playlist: name,
              header: CollectionHeader(
                title: name,
                label: library.automaticPlaylist(name)
                    ? l10n.savedAutomaticPlaylist
                    : l10n.localPlaylistLabel,
                description: missing > 0
                    ? l10n.playlistDescriptionMissing(
                        tracks.length,
                        minutes,
                        missing,
                      )
                    : l10n.playlistDescription(tracks.length, minutes),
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
                      label: Text(mixEnabled ? l10n.mixActive : l10n.enableMix),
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
                    label: Text(l10n.play),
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
                    label: Text(l10n.shuffle),
                  ),
                ],
              ),
              empty: missing > 0
                  ? l10n.playlistEmptyOutsideFolder
                  : l10n.playlistEmptyAddFromLibrary,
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
              ? empty(l10n.createPlaylistEmpty, Icons.queue_music)
              : library.playlistGrid
              ? GridView.builder(
                  padding: EdgeInsets.fromLTRB(
                    16,
                    4,
                    16,
                    16 + MediaQuery.paddingOf(context).bottom,
                  ),
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 220,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: names.length,
                  itemBuilder: (_, index) => playlistCard(names[index]),
                )
              : ListView.builder(
                  padding: EdgeInsets.fromLTRB(
                    12,
                    0,
                    12,
                    MediaQuery.paddingOf(context).bottom,
                  ),
                  itemCount: names.length,
                  itemBuilder: (_, index) {
                    final name = names[index];
                    final missing = library.missingInPlaylist(name);
                    final available =
                        (library.playlists[name]?.length ?? 0) - missing;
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
                            missing > 0
                                ? l10n.playlistAvailableCountMissing(
                                    available,
                                    missing,
                                  )
                                : l10n.playlistAvailableCount(available),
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

  List<(String, String)> _playlistActions(AppLocalizations l10n) => [
    ('queue-end', l10n.addToEndOfQueue),
    ('queue-next', l10n.playNext),
    ('cover', l10n.changeCover),
    ('delete', l10n.deletePlaylist),
  ];

  Future<void> openPlaylistMenu(String name) async {
    final l10n = context.l10n;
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
            for (final (id, label) in _playlistActions(l10n))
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
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deletePlaylist),
        content: Text(l10n.deletePlaylistConfirm(name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    selectGroup(null);
    await library.deletePlaylist(name);
  }

  Future<void> saveMixAsPlaylist(String suggestion, List<String> ids) async {
    final l10n = context.l10n;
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
          content: Text(l10n.mixSavedSnack),
          action: SnackBarAction(
            label: l10n.viewPlaylist,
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
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteFromDeviceTitle),
        content: Text(l10n.deleteFromDeviceConfirm(track.title)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.deleteFileButton),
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

  Widget settingsView() {
    final l10n = context.l10n;
    return SearchableSettings(
      builder: (matches) => [
        if (matches(
          '${l10n.profile} ${l10n.profileCardSubtitle} nombre foto avatar estadisticas estadísticas rewind rachas actividad tiempo escucha ${library.profileName}',
        ))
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
                  library.profileName.isEmpty
                      ? l10n.profile
                      : library.profileName,
                ),
                subtitle: Text(l10n.profileCardSubtitle),
                minVerticalPadding: glassStyle ? 16 : null,
                trailing: Icon(
                  Icons.chevron_right,
                  color: glassStyle
                      ? Theme.of(context).colorScheme.primary
                      : null,
                ),
                onTap: () => Navigator.of(context).push<void>(
                  MaterialPageRoute(
                    builder: (_) => ProfileView(
                      library: library,
                      audio: audio,
                      stats: audio.listeningStats,
                    ),
                  ),
                ),
              ),
            ),
          ),
        SettingsSection(
          overview: true,
          title: l10n.preferencesSection,
          children: [
            ...settingsDestination(
              matches,
              'preferencias escala tamaño icono liquid glass modo tema claro oscuro sistema haptica vibracion letra',
              l10n.appearance,
              Icons.palette_outlined,
              l10n.appearanceSubtitle,
              appearanceSettings,
            ),
            ...settingsDestination(
              matches,
              'preferencias crossfade gapless ecualizador silencios auriculares bluetooth interrupciones',
              l10n.playback,
              Icons.headphones_outlined,
              l10n.playbackSubtitle,
              playbackSettings,
            ),
            ...settingsDestination(
              matches,
              'preferencias permisos escaneo cache miniaturas retratos metadatos reescanear',
              l10n.library,
              Icons.library_music_outlined,
              l10n.librarySettingsSubtitle,
              librarySettings,
            ),
            if (matches(
              '${l10n.preferencesSection} ${l10n.language} ${l10n.languageSystem} idioma language locale Español English Português Français Deutsch Italiano Русский 日本語',
            ))
              SettingsChoice<String>(
                icon: Icons.language_rounded,
                title: l10n.language,
                value: library.languageCode,
                options: languageOptions(l10n),
                onChanged: library.setLanguageCode,
              ),
            if (audio.listeningStats case final stats?)
              ...settingsDestination(
                matches,
                'respaldo backup listas favoritos playlists',
                l10n.statsBackup,
                Icons.backup_outlined,
                l10n.backupSectionSubtitle,
                (_, _) => [
                  StatisticsBackupSettings(stats: stats, library: library),
                ],
              ),
          ],
        ),
        if (matches(
          '${l10n.supportProjectSection} ${l10n.starOnGitHub} ${l10n.starOnGitHubSubtitle} estrella GitHub',
        ))
          SettingsSection(
            title: l10n.supportProjectSection,
            children: [
              ListTile(
                leading: const SettingsIcon(Icons.star_outline_rounded),
                title: Text(l10n.starOnGitHub),
                subtitle: Text(l10n.starOnGitHubSubtitle),
                onTap: () => AboutView.openRepository(context),
              ),
            ],
          ),
        if (Platform.isWindows ||
            Platform.isAndroid ||
            widget.notifications != null)
          SettingsSection(
            overview: true,
            title: l10n.systemSection,
            children: [
              if (Platform.isWindows || widget.notifications != null)
                ...settingsDestination(
                  matches,
                  'sistema notificaciones batería',
                  l10n.backgroundPlayback,
                  Icons.play_circle_outline,
                  l10n.systemControlsSubtitle,
                  backgroundSettings,
                ),
              if (Platform.isAndroid)
                ...settingsDestination(
                  matches,
                  'sistema',
                  l10n.homeScreen,
                  Icons.widgets_outlined,
                  l10n.playbackWidgetSubtitle,
                  homeWidgetSettings,
                ),
            ],
          ),
        SettingsSection(
          overview: true,
          title: l10n.informationSection,
          children: [
            ...settingsDestination(
              matches,
              'información actualizaciones licencias',
              l10n.aboutRpMusic,
              Icons.info_outline,
              widget.updates == null
                  ? l10n.appVersionSubtitle
                  : l10n.versionAndUpdatesSubtitle,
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
  }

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

  String _localizedLyricStyleLabel(AppLocalizations l10n, String style) =>
      switch (style) {
        'Karaoke' => l10n.lyricStyleKaraoke,
        'Enfoque suave' => l10n.lyricStyleSoftFocus,
        'Pulso' => l10n.lyricStylePulse,
        _ => l10n.lyricStyleOriginal,
      };

  List<Widget> appearanceSettings(BuildContext context, StateSetter redraw) {
    final l10n = context.l10n;
    final accents = localizedAccentOptions(l10n);
    return [
      SettingsSection(
        title: l10n.customizationSection,
        children: [
          ListTile(
            leading: const ThemeIcon('themes', Icons.palette_outlined),
            title: Text(l10n.themes),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push<void>(
              MaterialPageRoute(
                builder: (_) => Scaffold(
                  appBar: AppBar(title: Text(l10n.themes)),
                  body: SafeArea(child: ThemeLibraryView(themes: library.themes)),
                ),
              ),
            ),
          ),
          InterfaceScaleSetting(
            percent: library.interfaceScalePercent,
            onChanged: library.setInterfaceScalePercent,
          ),
          if (glassStyle)
            SettingsChoice<bool>(
              icon: Icons.gradient,
              title: l10n.liquidGlassBackground,
              value: library.glassPalette,
              options: {
                false: l10n.blurredCover,
                true: l10n.coverColorsOption,
              },
              onChanged: library.setGlassPalette,
            ),
          AppIconSetting(
            preference: library.appIconPreference,
            onChanged: library.setAppIcon,
          ),
          SettingsChoice<bool>(
            icon: Icons.view_list_outlined,
            title: l10n.playlistViewSetting,
            value: library.playlistGrid,
            options: {
              false: l10n.playlistViewList,
              true: l10n.playlistViewCards,
            },
            onChanged: library.setPlaylistGrid,
          ),
          SettingsChoice<AppThemeMode>(
            icon: Icons.dark_mode_outlined,
            title: l10n.themeModeTitle,
            value: library.themeMode,
            options: {
              AppThemeMode.system: l10n.themeModeSystem,
              AppThemeMode.light: l10n.themeModeLight,
              AppThemeMode.dark: l10n.darkTheme,
            },
            onChanged: library.setThemeMode,
          ),
          SwitchListTile(
            secondary: const SettingsIcon(Icons.contrast_rounded),
            title: Text(l10n.amoledBlack),
            subtitle: Text(l10n.amoledBlackSubtitle),
            value: library.themeMode != AppThemeMode.light && library.amoled,
            onChanged: library.themeMode != AppThemeMode.light
                ? library.setAmoled
                : null,
          ),
          SettingsChoice<int>(
            icon: Icons.palette_outlined,
            title: l10n.appColor,
            value: accents.containsKey(library.accentColor)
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
            options: accents,
            onChanged: library.setAccentColor,
          ),
          SwitchListTile(
            secondary: const SettingsIcon(Icons.color_lens_outlined),
            title: Text(l10n.coverColorsSetting),
            subtitle: Text(l10n.coverColorsSubtitle),
            value: library.artworkColors,
            onChanged: library.setArtworkColors,
          ),
          SwitchListTile(
            secondary: const SettingsIcon(Icons.motion_photos_on_outlined),
            title: Text(l10n.fluidAnimations),
            subtitle: Text(l10n.fluidAnimationsSubtitle),
            value: library.animateTabChanges,
            onChanged: library.setAnimateTabChanges,
          ),
          SwitchListTile(
            secondary: const SettingsIcon(Icons.vibration_rounded),
            title: Text(l10n.hapticFeedback),
            subtitle: Text(l10n.hapticFeedbackSubtitle),
            value: library.hapticsEnabled,
            onChanged: library.setHapticsEnabled,
          ),
        ],
      ),
      SettingsSection(
        title: l10n.lyrics,
        children: [
          ListTile(
            leading: const SettingsIcon(Icons.lyrics_outlined),
            title: Text(l10n.syncedLyrics),
            subtitle: Text(_localizedLyricStyleLabel(l10n, library.lyricStyle)),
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
          SettingsChoice<String>(
            icon: Icons.text_fields_rounded,
            title: l10n.lyricFontSizeTitle,
            value: library.lyricFontSize,
            options: {
              'compact': l10n.lyricFontSizeCompact,
              'normal': l10n.lyricFontSizeNormal,
              'large': l10n.lyricFontSizeLarge,
            },
            onChanged: library.setLyricFontSize,
          ),
          SwitchListTile(
            secondary: const SettingsIcon(Icons.light_mode_outlined),
            title: Text(l10n.keepScreenOnLyricsTitle),
            subtitle: Text(l10n.keepScreenOnLyricsSubtitle),
            value: library.keepScreenOnLyrics,
            onChanged: library.setKeepScreenOnLyrics,
          ),
        ],
      ),
      SettingsSection(
        title: l10n.mixCollageSection,
        children: [
          ListTile(
            leading: const SettingsIcon(Icons.dashboard_customize_outlined),
            title: Text(l10n.collageStyle),
            subtitle: Text(
              MixCollageStyle.fromName(library.mixCollage).localizedLabel(l10n),
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => chooseMixCollage(context, library),
          ),
          SwitchListTile(
            secondary: const SettingsIcon(Icons.shuffle_rounded),
            title: Text(l10n.rotateCollageDaily),
            value: library.rotateMixCollage,
            onChanged: library.setRotateMixCollage,
          ),
        ],
      ),
      SettingsSection(
        title: l10n.artistImagesSection,
        children: [
          SwitchListTile(
            secondary: const SettingsIcon(Icons.person_outline),
            key: const ValueKey('artist-photo-consent'),
            title: Text(l10n.artistPhotos),
            subtitle: Text(l10n.artistPhotosSubtitle),
            value: library.artistPhotosEnabled,
            onChanged: library.setArtistPhotosEnabled,
          ),
        ],
      ),
    ];
  }

  List<Widget> playbackSettings(BuildContext context, StateSetter redraw) {
    final l10n = context.l10n;
    return [
      SettingsSection(
        title: l10n.queueSection,
        children: [
          SettingsChoice<AudioServiceRepeatMode>(
            icon: Icons.repeat_rounded,
            title: l10n.repeat,
            value: audio.repeatMode,
            options: {
              AudioServiceRepeatMode.none: l10n.repeatSettingOff,
              AudioServiceRepeatMode.all: l10n.repeatSettingAll,
              AudioServiceRepeatMode.one: l10n.repeatSettingOne,
            },
            onChanged: (mode) =>
                redraw(() => unawaited(audio.setRepeatMode(mode))),
          ),
        ],
      ),
      SettingsSection(
        title: l10n.transitionsSection,
        children: [
          SwitchListTile(
            secondary: const SettingsIcon(Icons.linear_scale_rounded),
            title: Text(l10n.gaplessPlayback),
            subtitle: Text(l10n.gaplessSubtitle),
            value: audio.gapless,
            onChanged: (value) =>
                redraw(() => unawaited(audio.setGapless(value))),
          ),
          SwitchListTile(
            secondary: const SettingsIcon(Icons.graphic_eq),
            title: Text(l10n.localMixer),
            subtitle: Text(l10n.localMixerSubtitle),
            value: audio.mixerEnabled,
            onChanged: (enabled) =>
                redraw(() => unawaited(audio.setMixer(enabled))),
          ),
          SwitchListTile(
            secondary: const SettingsIcon(Icons.multitrack_audio_rounded),
            title: Text(l10n.crossfadeSongs),
            subtitle: Text(l10n.crossfadeSubtitle),
            value: audio.crossfadeSeconds > 0,
            onChanged: (enabled) {
              redraw(() => unawaited(audio.setCrossfade(enabled: enabled)));
            },
          ),
          SwitchListTile(
            secondary: const SettingsIcon(Icons.skip_next_rounded),
            title: Text(l10n.manualCrossfade),
            subtitle: Text(l10n.manualCrossfadeSubtitle),
            value: audio.manualCrossfade,
            onChanged: (enabled) {
              redraw(() => unawaited(audio.setManualCrossfade(enabled)));
            },
          ),
          if (audio.crossfadeSeconds > 0 || audio.manualCrossfade)
            ListTile(
              title: Text(l10n.durationSecondsLabel(audio.crossfadeLength)),
              subtitle: Slider(
                min: 1,
                max: 12,
                divisions: 11,
                value: audio.crossfadeLength.toDouble(),
                label: l10n.secondsShortValue(audio.crossfadeLength),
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
        title: l10n.volumeSection,
        children: [
          if (audio.supportsEqualizer)
            ListTile(
              leading: const SettingsIcon(Icons.equalizer),
              title: Text(l10n.equalizer),
              subtitle: Text(
                audio.equalizerEnabled ? l10n.enabledLabel : l10n.disabledLabel,
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () async {
                await showPlayerEqualizer(context, audio);
                redraw(() {});
              },
            ),
          SettingsChoice<ReplayGainMode>(
            icon: Icons.volume_up_outlined,
            title: l10n.replayGainTitle,
            value: audio.replayGainMode,
            options: {
              ReplayGainMode.off: l10n.replayGainOff,
              ReplayGainMode.track: l10n.replayGainTrack,
              ReplayGainMode.album: l10n.replayGainAlbum,
            },
            onChanged: (mode) =>
                redraw(() => unawaited(audio.setReplayGain(mode))),
          ),
          SwitchListTile(
            secondary: const SettingsIcon(Icons.fast_forward_outlined),
            title: Text(l10n.skipSilenceTitle),
            subtitle: Text(l10n.skipSilenceSubtitle),
            value: audio.skipSilence,
            onChanged: (enabled) =>
                redraw(() => unawaited(audio.setSkipSilence(enabled))),
          ),
        ],
      ),
      SettingsSection(
        title: l10n.audioFocusSection,
        children: [
          SwitchListTile(
            secondary: const SettingsIcon(Icons.headset_off_outlined),
            title: Text(l10n.pauseOnDisconnectTitle),
            subtitle: Text(l10n.pauseOnDisconnectSubtitle),
            value: audio.pauseOnDisconnect,
            onChanged: (enabled) =>
                redraw(() => unawaited(audio.setPauseOnDisconnect(enabled))),
          ),
          SettingsChoice<AudioInterruptionMode>(
            icon: Icons.notifications_paused_outlined,
            title: l10n.audioInterruptionsTitle,
            value: audio.interruptionMode,
            options: {
              AudioInterruptionMode.pause: l10n.audioInterruptionPause,
              AudioInterruptionMode.duck: l10n.audioInterruptionDuck,
              AudioInterruptionMode.ignore: l10n.audioInterruptionIgnore,
            },
            onChanged: (mode) =>
                redraw(() => unawaited(audio.setInterruptionMode(mode))),
          ),
        ],
      ),
    ];
  }

  List<Widget> backgroundSettings(BuildContext context, StateSetter redraw) {
    final l10n = context.l10n;
    return [
      if (Platform.isWindows)
        SettingsSection(
          title: l10n.systemTraySection,
          children: [
            SwitchListTile(
              secondary: const SettingsIcon(Icons.minimize_rounded),
              title: Text(l10n.closeToTrayTitle),
              subtitle: Text(l10n.closeToTraySubtitle),
              value: library.closeToTray,
              onChanged: library.setCloseToTray,
            ),
          ],
        ),
      if (widget.notifications case final notifications?) ...[
        ListenableBuilder(
          listenable: notifications,
          builder: (context, _) => SettingsSection(
            title: l10n.notificationsSection,
            children: [
              ListTile(
                leading: const SettingsIcon(Icons.notifications_outlined),
                title: Text(l10n.playbackControls),
                subtitle: Text(switch (notifications.enabled) {
                  true => l10n.permissionGranted,
                  false => l10n.permissionDisabled,
                  null => l10n.permissionUnchecked,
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
                  title: Text(l10n.requestPermission),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: notifications.request,
                ),
              ListTile(
                leading: const SettingsIcon(Icons.settings_outlined),
                title: Text(l10n.openNotificationSettings),
                trailing: const Icon(Icons.open_in_new, size: 18),
                onTap: notifications.openSettings,
              ),
            ],
          ),
        ),
        SettingsSection(
          title: l10n.batteryAndDiagnostics,
          children: [
            ListTile(
              leading: const SettingsIcon(Icons.battery_saver_outlined),
              title: Text(l10n.batteryRestrictions),
              subtitle: Text(l10n.batteryRestrictionsSubtitle),
              trailing: const Icon(Icons.open_in_new, size: 18),
              onTap: notifications.openBatterySettings,
            ),
            ListTile(
              leading: const SettingsIcon(Icons.monitor_heart_outlined),
              title: Text(l10n.mediaDiagnostics),
              subtitle: Text(l10n.mediaDiagnosticsSubtitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => showDiagnostics(context, audio, notifications),
            ),
          ],
        ),
      ],
    ];
  }

  List<Widget> homeWidgetSettings(BuildContext context, StateSetter redraw) {
    final l10n = context.l10n;
    return [
      SettingsSection(
        title: l10n.playbackWidgetSection,
        children: [
          ListTile(
            leading: const SettingsIcon(Icons.widgets_outlined),
            title: Text(l10n.homeScreenControls),
            subtitle: Text(l10n.homeScreenControlsSubtitle),
          ),
          ListTile(
            leading: const SettingsIcon(Icons.add_to_home_screen),
            title: Text(l10n.addWidget),
            trailing: const Icon(Icons.chevron_right),
            onTap: () async {
              var offered = false;
              try {
                offered = await HomeWidget.pin();
              } catch (_) {}
              if (!context.mounted) return;
              if (!offered) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.addWidgetManualHint)),
                );
              }
            },
          ),
        ],
      ),
    ];
  }

  Future<void> confirmLibraryWriteAccess(
    BuildContext context,
    String root,
  ) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(l10n.allowDeleteTitle),
        content: Text(l10n.allowDeleteDesc),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialog, true),
            child: Text(l10n.continueAction),
          ),
        ],
      ),
    );
    if (context.mounted && confirmed == true && library.root == root) {
      await library.requestWriteAccess();
    }
  }

  List<Widget> librarySettings(BuildContext context, StateSetter redraw) {
    final l10n = context.l10n;
    final busy = library.scanning || library.choosing || library.deleting;
    return [
      SettingsSection(
        title: l10n.storageSection,
        children: [
          ListTile(
            leading: const SettingsIcon(Icons.library_music_outlined),
            title: Text(l10n.librarySource),
            subtitle: Text(
              library.scanWholeDevice ? l10n.wholeDevice : l10n.musicFolder,
            ),
            trailing: const Icon(Icons.expand_more_rounded),
            onTap: busy
                ? null
                : () async {
                    final mode = await showOptionSheet<bool>(
                      context: context,
                      showDragHandle: true,
                      builder: (sheet) {
                        final sheetL10n = sheet.l10n;
                        return SafeArea(
                          top: false,
                          child: SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ListTile(
                                  leading: const Icon(
                                    Icons.folder_open_outlined,
                                  ),
                                  title: Text(sheetL10n.musicFolder),
                                  subtitle: Text(sheetL10n.includesSubfolders),
                                  selected: !library.scanWholeDevice,
                                  onTap: () => Navigator.pop(sheet, false),
                                ),
                                ListTile(
                                  leading: const Icon(
                                    Icons.library_music_outlined,
                                  ),
                                  title: Text(sheetL10n.wholeDevice),
                                  subtitle: Text(
                                    Platform.isAndroid
                                        ? sheetL10n.androidIndexedAudio
                                        : sheetL10n.scanDrivesAudio,
                                  ),
                                  selected: library.scanWholeDevice,
                                  onTap: () => Navigator.pop(sheet, true),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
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
              title: Text(l10n.musicFolder),
              subtitle: Text(
                library.root == null
                    ? l10n.notSelected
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
        title: l10n.scanFiltersSection,
        children: [
          SettingsChoice<int>(
            icon: Icons.timer_outlined,
            title: l10n.minimumDuration,
            value: library.minimumAudioSeconds,
            options: {
              0: l10n.noMinimum,
              15: l10n.secondsCount(15),
              30: l10n.secondsCount(30),
              60: l10n.oneMinute,
              120: l10n.twoMinutes,
              if (![0, 15, 30, 60, 120].contains(library.minimumAudioSeconds))
                library.minimumAudioSeconds:
                    l10n.secondsCount(library.minimumAudioSeconds),
            },
            onChanged: library.setMinimumAudioSeconds,
          ),
          ListTile(
            leading: const SettingsIcon(Icons.create_new_folder_outlined),
            title: Text(l10n.excludeFolder),
            subtitle: Text(l10n.excludeFolderSubtitle),
            trailing: const Icon(Icons.add),
            onTap: busy ? null : library.addExcludedFolder,
          ),
          for (final folder in library.excludedFolders)
            ListTile(
              leading: const Icon(Icons.folder_off_outlined),
              title: Text(LibraryController.folderLabel(folder)),
              trailing: IconButton(
                tooltip: l10n.removeExclusion,
                onPressed: busy
                    ? null
                    : () => library.removeExcludedFolder(folder),
                icon: const Icon(Icons.close),
              ),
            ),
        ],
      ),
      SettingsSection(
        title: l10n.cacheAndMaintenanceSection,
        children: [
          _LibraryCacheSection(library: library),
          ListTile(
            leading: const SettingsIcon(Icons.sync_rounded),
            title: Text(l10n.rescanMetadataTitle),
            subtitle: Text(l10n.rescanMetadataSubtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: busy || !library.hasLibrary
                ? null
                : () async {
                    await library.rescanMetadata();
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(l10n.rescanMetadataDone)),
                      );
                    }
                  },
          ),
        ],
      ),
      if (Platform.isAndroid && !library.scanWholeDevice)
        SettingsSection(
          title: l10n.filePermissionsSection,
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
                  title: Text(l10n.allowDeletingFiles),
                  subtitle: Text(
                    root == null
                        ? l10n.chooseMusicFolderFirst
                        : granted
                        ? l10n.folderWriteGranted
                        : status.hasError
                        ? l10n.permissionCheckFailed
                        : status.connectionState == ConnectionState.waiting
                        ? l10n.checkingPermission
                        : l10n.permissionNotGranted,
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
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.newPlaylistTitle),
      content: TextField(
        controller: text,
        autofocus: true,
        maxLength: 80,
        decoration: InputDecoration(labelText: l10n.nameLabel),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, text.text),
          child: Text(
            widget.initialName == null ? l10n.createAction : l10n.save,
          ),
        ),
      ],
    );
  }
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
      final appearance = Theme.of(context).extension<MusicAppearance>();
      final glass = appearance?.isGlass == true;
      final hasCustomBg = appearance?.images.containsKey('background') == true;
      final useAmbientBackdrop = glass || (!library.amoled && !hasCustomBg);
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
                backgroundColor: useAmbientBackdrop ? Colors.transparent : null,
                body: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 4,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 720),
                        child: PlayerPanel(
                          audio: audio,
                          library: library,
                          expanded: true,
                          onOpenAlbum: widget.onOpenAlbum,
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
          onOpenAlbum: widget.onOpenAlbum,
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
            message: context.l10n.openPlayerTooltip,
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
                                        track?.title ??
                                            context.l10n.chooseSongPrompt,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Text(
                                        track?.artist ??
                                            context.l10n.yourLocalLibrary,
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
                            tooltip: context.l10n.favorite,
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
                                ? context.l10n.pause
                                : context.l10n.play,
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
    final appearance = theme.extension<MusicAppearance>();
    final dark = theme.brightness == Brightness.dark;
    if (appearance?.isGlass != true) {
      final hasCustomBg = appearance?.images.containsKey('background') == true;
      if ((library.amoled && dark) || hasCustomBg) return child;
      final colors = theme.colorScheme;
      final reduced =
          !library.animateTabChanges || MediaQuery.disableAnimationsOf(context);
      final duration = reduced
          ? Duration.zero
          : const Duration(milliseconds: 500);
      return Stack(
        fit: StackFit.expand,
        children: [
          ColoredBox(color: colors.surface),
          ExcludeSemantics(
            child: StreamBuilder(
              stream: audio.mediaItem.map((item) => item?.id).distinct(),
              initialData: audio.mediaItem.value?.id,
              builder: (_, current) => FutureBuilder<List<Color>>(
                future: current.data == null
                    ? null
                    : library.coverPalette(current.data!),
                builder: (_, result) {
                  final tones = result.data ?? const <Color>[];
                  final primaryHalo = tones.firstOrNull ?? colors.primary;
                  final secondaryHalo = tones.length > 1
                      ? tones[1]
                      : colors.secondary;
                  return Stack(
                    fit: StackFit.expand,
                    children: [
                      AnimatedContainer(
                        duration: duration,
                        curve: Curves.easeOutCubic,
                        decoration: BoxDecoration(
                          gradient: RadialGradient(
                            center: const Alignment(0, -0.58),
                            radius: 1.05,
                            colors: [
                              primaryHalo.withValues(alpha: dark ? 0.22 : 0.11),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                      AnimatedContainer(
                        duration: duration,
                        curve: Curves.easeOutCubic,
                        decoration: BoxDecoration(
                          gradient: RadialGradient(
                            center: const Alignment(0.75, 0.72),
                            radius: 0.95,
                            colors: [
                              secondaryHalo.withValues(
                                alpha: dark ? 0.12 : 0.06,
                              ),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
          IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    colors.surface.withValues(alpha: dark ? 0.08 : 0.05),
                    colors.surface.withValues(alpha: dark ? 0.82 : 0.70),
                  ],
                ),
              ),
            ),
          ),
          child,
        ],
      );
    }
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

class _LibraryCacheSection extends StatefulWidget {
  const _LibraryCacheSection({required this.library});

  final LibraryController library;

  @override
  State<_LibraryCacheSection> createState() => _LibraryCacheSectionState();
}

class _LibraryCacheSectionState extends State<_LibraryCacheSection> {
  Future<CacheUsage>? _usage;
  bool _clearing = false;

  @override
  void initState() {
    super.initState();
    _usage = widget.library.measureCacheUsage();
  }

  String _formatBytes(int bytes) {
    if (bytes >= 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    if (bytes >= 1024) {
      return '${(bytes / 1024).round()} KB';
    }
    return '$bytes B';
  }

  Future<void> _confirmClear() async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(l10n.clearCacheConfirmTitle),
        content: Text(l10n.clearCacheConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialog, true),
            child: Text(l10n.clearCacheAction),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _clearing = true);
    try {
      await widget.library.clearVisualCaches();
      if (!mounted) return;
      setState(() => _usage = widget.library.measureCacheUsage());
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.cacheClearedMessage)),
      );
    } finally {
      if (mounted) setState(() => _clearing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FutureBuilder<CacheUsage>(
      future: _usage,
      builder: (context, snapshot) {
        final usage = snapshot.data;
        return ListTile(
          leading: const SettingsIcon(Icons.cleaning_services_outlined),
          title: Text(
            usage == null
                ? l10n.storageCacheTitle
                : '${l10n.storageCacheTitle} (${_formatBytes(usage.totalBytes)})',
          ),
          subtitle: Text(
            usage == null
                ? l10n.storageCacheCalculating
                : l10n.storageCacheBreakdown(
                    _formatBytes(usage.thumbnailsBytes),
                    _formatBytes(usage.portraitsBytes),
                    _formatBytes(usage.lyricsBytes),
                  ),
          ),
          trailing: TextButton(
            onPressed: _clearing ? null : _confirmClear,
            child: Text(l10n.clearCacheAction),
          ),
        );
      },
    );
  }
}
