import '../themes/theme_library.dart';

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollDirection;
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:crypto/crypto.dart';

import '../domain/lyrics.dart';
import '../l10n/l10n.dart';
import '../playback/music_handler.dart';
import '../lyrics/lyrics_controller.dart';
import 'lyric_stage.dart';

class LyricsView extends StatefulWidget {
  const LyricsView({
    super.key,
    required this.audio,
    this.directory,
    this.controller,
    this.loadCover,
    this.animate = true,
    this.motion = 'Original RP',
    this.keepScreenOn = false,
    this.fontSize = 'normal',
  });
  final MusicHandler audio;
  final Future<Directory> Function()? directory;
  final LyricsController? controller;
  final Future<Uint8List?> Function(String)? loadCover;
  final String motion;
  final bool animate;
  final bool keepScreenOn;
  final String fontSize;
  @override
  State<LyricsView> createState() => _LyricsViewState();
}

class _LyricsViewState extends State<LyricsView> {
  static const _systemChannel = MethodChannel('rp_music/system');
  StreamSubscription<Duration>? _positionSub;
  final ValueNotifier<Duration> _activePosition = ValueNotifier(Duration.zero);
  int _activeIndex = -1;
  ImageProvider? _headerCover;
  ImageProvider? _backdropCover;
  double _headerDrag = 0;

  double get _fontMultiplier => switch (widget.fontSize) {
    'compact' => 0.86,
    'large' => 1.18,
    _ => 1.0,
  };

  Future<void> _setKeepScreenOn(bool enabled) async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    try {
      await _systemChannel.invokeMethod<void>('keepScreenOn', enabled);
    } on PlatformException {
      // Keeping the screen awake is best-effort on devices/tests without the channel.
    }
  }

  @override
  void initState() {
    super.initState();
    widget.controller?.addListener(refresh);
    _bindAudio();
    if (widget.keepScreenOn) unawaited(_setKeepScreenOn(true));
  }

  @override
  void didUpdateWidget(LyricsView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller?.removeListener(refresh);
      widget.controller?.addListener(refresh);
    }
    if (oldWidget.audio != widget.audio) {
      _positionSub?.cancel();
      _bindAudio();
    }
    if (oldWidget.keepScreenOn != widget.keepScreenOn) {
      unawaited(_setKeepScreenOn(widget.keepScreenOn));
    }
  }

  void _bindAudio() {
    _activePosition.value = widget.audio.player.position;
    _positionSub = widget.audio.positionStream.listen(_onPosition);
  }

  void _onPosition(Duration position) {
    _activePosition.value = position;
    final next = lyrics?.activeAt(position) ?? -1;
    if (next != _activeIndex && mounted) {
      setState(() => _activeIndex = next);
      if (following) _scheduleScroll(next);
    }
  }

  void refresh() {
    if (!mounted || trackId == null) return;
    final controller = widget.controller!;
    final value = controller.values[trackId];
    setState(() {
      error = controller.errors[trackId];
      fetching = controller.pending.containsKey(trackId);
    });
    if (!identical(value, lyrics)) setLyrics(value);
  }

  bool scene = false, chrome = true, following = true;
  bool locked = false;
  Lyrics? lyrics;
  String? trackId, error;
  int generation = 0;
  final scroll = ScrollController();
  bool headerHidden = false;
  final keys = <GlobalKey>[];
  bool get reduceMotion =>
      !widget.animate || MediaQuery.disableAnimationsOf(context);

  Duration? readPlayingPosition() {
    final player = widget.audio.player;
    return player.playing ? player.position : null;
  }

  Future<void> _loadTrackCover(String id, int expectedGen) async {
    final loader = widget.loadCover;
    if (loader == null) return;
    try {
      final bytes = await loader(id);
      if (!mounted || expectedGen != generation || bytes == null) return;
      final mem = MemoryImage(bytes);
      setState(() {
        _headerCover = ResizeImage(mem, width: 128);
        _backdropCover = ResizeImage(mem, width: 96);
      });
    } catch (_) {}
  }

  void _scheduleScroll(int selected) {
    if (!following || selected < 0 || selected >= keys.length) return;
    final expected = generation;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted ||
          !following ||
          expected != generation ||
          selected != _activeIndex ||
          selected < 0 ||
          selected >= keys.length) {
        return;
      }
      final target = keys[selected].currentContext;
      if (target != null) {
        Scrollable.ensureVisible(
          target,
          alignment: .42,
          duration: reduceMotion
              ? Duration.zero
              : const Duration(milliseconds: 480),
          curve: Curves.easeOutCubic,
        );
      }
    });
  }

  Future<File> file(String id) async {
    final root =
        await (widget.directory?.call() ?? getApplicationSupportDirectory());
    return File('${root.path}/lyrics/${sha256.convert(utf8.encode(id))}.lrc');
  }

  Future<void> load(String id) async {
    final current = ++generation;
    try {
      final controller = widget.controller;
      if (controller != null) {
        final track = widget.audio.tracks.where((t) => t.id == id).firstOrNull;
        if (track != null) await controller.ensure(track);
        if (mounted && current == generation) refresh();
        return;
      }
      final target = await file(id);
      final text = await target.exists() ? await target.readAsString() : '';
      if (!mounted || current != generation) return;
      setLyrics(text.isEmpty ? null : Lyrics.parse(text));
    } catch (_) {
      if (mounted && current == generation) {
        setState(() => error = context.l10n.lyricsReadFailed);
      }
    }
  }

  void setLyrics(Lyrics? value) {
    setState(() {
      lyrics = value;
      _activePosition.value = widget.audio.player.position;
      _activeIndex = value?.activeAt(_activePosition.value) ?? -1;
      keys.clear();
      keys.addAll(List.generate(value?.lines.length ?? 0, (_) => GlobalKey()));
    });
    if (following) _scheduleScroll(_activeIndex);
  }

  bool get canImport {
    final id = trackId;
    return id != null && (widget.controller?.canImport(id) ?? true);
  }

  Future<void> import() async {
    final id = trackId;
    if (id == null || !canImport) return;
    final current = ++generation;
    try {
      final picked = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: ['lrc', 'txt'],
      );
      if (picked == null || !mounted || current != generation) return;
      final length = await picked.length();
      if (!mounted) return;
      final l10n = context.l10n;
      if (length == null || length > 262144) {
        throw FormatException(l10n.lyricsFileTooLargeOrUnreadable);
      }
      final bytes = await picked.readAsBytes();
      if (bytes.length > 262144) {
        throw FormatException(l10n.lyricsFileTooLarge);
      }
      final text = utf8.decode(bytes).replaceFirst('\ufeff', '');
      final value = Lyrics.parse(text);
      if (text.trim().isEmpty) {
        throw FormatException(l10n.lyricsFileEmpty);
      }
      if (!mounted || current != generation || !canImport) return;
      if (widget.controller != null) {
        await widget.controller!.save(id, text);
        if (mounted && current == generation) setLyrics(value);
        return;
      }
      final target = await file(id);
      await target.parent.create(recursive: true);
      await target.writeAsString(text, flush: true);
      if (!mounted || current != generation) return;
      setState(() => error = null);
      setLyrics(value);
    } catch (e) {
      if (mounted && current == generation) {
        setState(
          () => error = e is FormatException
              ? e.message.toString()
              : context.l10n.lyricsImportFailed,
        );
      }
    }
  }

  bool fetching = false;
  @override
  void dispose() {
    if (widget.keepScreenOn) unawaited(_setKeepScreenOn(false));
    widget.controller?.removeListener(refresh);
    _positionSub?.cancel();
    _activePosition.dispose();
    _headerCover = null;
    _backdropCover = null;
    generation++;
    scroll.dispose();
    super.dispose();
  }

  Widget lockButton(Color primaryInk, Color mutedInk, Color activeAccent) =>
      IconButton(
        tooltip: locked ? context.l10n.unlockLyrics : context.l10n.lockLyrics,
        isSelected: locked,
        icon: Icon(Icons.lock_open_rounded, size: 21, color: mutedInk),
        selectedIcon: Icon(Icons.lock_rounded, size: 21, color: activeAccent),
        onPressed: () {
          setState(() {
            locked = !locked;
            if (locked) {
              following = true;
              headerHidden = false;
              _activeIndex = lyrics?.activeAt(_activePosition.value) ?? -1;
            }
          });
          if (locked) _scheduleScroll(_activeIndex);
        },
      );

  Widget synchronized(int selected) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final dark = theme.brightness == Brightness.dark;
    final glass = theme.extension<MusicAppearance>()?.isGlass == true;
    final amoled = dark && colors.surface == Colors.black && !glass;
    final primaryInk = glass
        ? (dark ? Colors.white : Colors.black87)
        : colors.onSurface;
    final activeFill = glass
        ? primaryInk.withValues(alpha: dark ? 0.11 : 0.07)
        : (amoled
              ? colors.surfaceContainerLow
              : colors.primary.withValues(alpha: dark ? 0.10 : 0.08));
    final activeBorder = glass
        ? primaryInk.withValues(alpha: dark ? 0.22 : 0.14)
        : (amoled
              ? colors.outlineVariant.withValues(alpha: 0.45)
              : colors.primary.withValues(alpha: dark ? 0.26 : 0.20));

    return LayoutBuilder(
      builder: (context, box) {
        final phraseSize = (box.maxWidth < 380 ? 28.0 : 32.0) * _fontMultiplier;
        return Stack(
          children: [
            NotificationListener<UserScrollNotification>(
              onNotification: (event) {
                if (!locked &&
                    event.direction != ScrollDirection.idle &&
                    following) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (mounted && !locked) setState(() => following = false);
                  });
                }
                return false;
              },
              child: ShaderMask(
                blendMode: BlendMode.dstIn,
                shaderCallback: (rect) => const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.white,
                    Colors.white,
                    Colors.transparent,
                  ],
                  stops: [0, .06, .91, 1],
                ).createShader(rect),
                child: SingleChildScrollView(
                  controller: scroll,
                  physics: locked
                      ? const NeverScrollableScrollPhysics()
                      : const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 28, 16, 108),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (var i = 0; i < lyrics!.lines.length; i++)
                        Builder(
                          builder: (context) {
                            final isSelected = i == selected;
                            final distance = selected < 0
                                ? 1
                                : (i - selected).abs();
                            final useSoftBlur =
                                widget.motion == 'Enfoque suave' &&
                                !isSelected &&
                                distance <= 3;

                            Widget buildTile(Duration pos) => Material(
                              type: MaterialType.transparency,
                              child: ListTile(
                                selected: isSelected,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                ),
                                title: LyricPhrase(
                                  line: lyrics!.lines[i],
                                  motion: widget.motion,
                                  size: phraseSize,
                                  distance: distance,
                                  end:
                                      lyrics!.lines
                                          .elementAtOrNull(i + 1)
                                          ?.time ??
                                      widget.audio.player.duration,
                                  position: pos,
                                  active: isSelected,
                                  blurInactive: useSoftBlur,
                                  animate: widget.animate,
                                  readPlayingPosition: readPlayingPosition,
                                ),
                                onTap: locked
                                    ? null
                                    : () => widget.audio.seek(
                                        lyrics!.lines[i].time,
                                      ),
                              ),
                            );

                            return AnimatedContainer(
                              key: keys[i],
                              duration: reduceMotion
                                  ? Duration.zero
                                  : const Duration(milliseconds: 300),
                              curve: Curves.easeOutCubic,
                              margin: const EdgeInsets.symmetric(vertical: 4),
                              padding: EdgeInsets.symmetric(
                                vertical: isSelected ? 12 : 8,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: isSelected
                                    ? activeFill
                                    : Colors.transparent,
                                border: isSelected
                                    ? Border.all(color: activeBorder, width: 0.8)
                                    : null,
                              ),
                              child: isSelected
                                  ? RepaintBoundary(
                                      child: ValueListenableBuilder<Duration>(
                                        valueListenable: _activePosition,
                                        builder: (_, pos, _) => buildTile(pos),
                                      ),
                                    )
                                  : buildTile(
                                      i < selected
                                          ? lyrics!.lines[i + 1].time
                                          : Duration.zero,
                                    ),
                            );
                          },
                        ),
                    ],
                  ),
                ),
              ),
            ),
            if (!following)
              Positioned(
                bottom: 18,
                left: 0,
                right: 0,
                child: Center(
                  child: FilledButton.tonalIcon(
                    style: FilledButton.styleFrom(
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        following = true;
                        _activeIndex =
                            lyrics?.activeAt(_activePosition.value) ?? -1;
                      });
                      _scheduleScroll(_activeIndex);
                    },
                    icon: const Icon(Icons.my_location_rounded, size: 18),
                    label: Text(context.l10n.followSong),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) => StreamBuilder(
    stream: widget.audio.mediaItem,
    initialData: widget.audio.mediaItem.value,
    builder: (context, snapshot) {
      final item = snapshot.data;
      if (trackId != item?.id) {
        trackId = item?.id;
        _headerCover = null;
        _backdropCover = null;
        lyrics = null;
        fetching = false;
        error = null;
        _activeIndex = -1;
        _activePosition.value = widget.audio.player.position;
        following = true;
        headerHidden = false;
        generation++;
        keys.clear();
        final expectedId = trackId;
        final expectedGen = generation;
        if (item?.artUri?.scheme == 'file') {
          final fileImage = FileImage(File.fromUri(item!.artUri!));
          _headerCover = ResizeImage(fileImage, width: 128);
          _backdropCover = ResizeImage(fileImage, width: 96);
        }
        if (expectedId != null) {
          if (_headerCover == null &&
              !expectedId.startsWith('rpmusic-source:') &&
              widget.loadCover != null) {
            unawaited(_loadTrackCover(expectedId, expectedGen));
          }
          Future.microtask(() {
            if (mounted && generation == expectedGen) load(expectedId);
          });
        }
      }
      final l10n = context.l10n;
      final theme = Theme.of(context);
      final colors = theme.colorScheme;
      final dark = theme.brightness == Brightness.dark;
      final glass = theme.extension<MusicAppearance>()?.isGlass == true;
      final amoled = dark && colors.surface == Colors.black && !glass;
      final primaryInk = glass
          ? (dark ? Colors.white : Colors.black87)
          : colors.onSurface;
      final mutedInk = glass
          ? primaryInk.withValues(alpha: 0.72)
          : colors.onSurfaceVariant;
      final timed = lyrics?.lines.isNotEmpty == true;
      final toolbar = AppBar(
        primary: false,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        titleSpacing: 0,
        toolbarHeight: 58,
        leading: IconButton(
          tooltip: l10n.minimizePlayerLabel,
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            size: 28,
            color: primaryInk,
          ),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: LyricSongHeader(
          title: item?.title ?? l10n.noSong,
          artist: item?.artist ?? '',
          cover: _headerCover,
          compact: true,
        ),
        actions: [
          if (timed) lockButton(primaryInk, mutedInk, colors.primary),
          if (timed)
            IconButton(
              tooltip: l10n.openStage,
              onPressed: () {
                setState(() {
                  scene = true;
                  chrome = true;
                  following = true;
                  _activeIndex = lyrics?.activeAt(_activePosition.value) ?? -1;
                });
                _scheduleScroll(_activeIndex);
              },
              icon: Icon(
                Icons.fullscreen_rounded,
                size: 21,
                color: mutedInk,
              ),
            ),
          if (canImport)
            IconButton(
              tooltip: l10n.importLrcOrTxt,
              onPressed: import,
              icon: Icon(
                Icons.file_open_outlined,
                size: 21,
                color: mutedInk,
              ),
            ),
          const SizedBox(width: 4),
        ],
      );
      return Scaffold(
        backgroundColor: amoled ? Colors.black : colors.surface,
        body: SafeArea(
          child: LyricBackdrop(
            animate: widget.animate,
            cover: _backdropCover,
            child: scene && timed
                ? GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => setState(() => chrome = !chrome),
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: AnimatedPadding(
                            duration: reduceMotion
                                ? Duration.zero
                                : const Duration(milliseconds: 230),
                            curve: Curves.easeInOutCubic,
                            padding: EdgeInsets.only(
                              top: chrome ? 64 : 16,
                              bottom: chrome ? 88 : 16,
                            ),
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 24,
                                    vertical: 12,
                                  ),
                                  child: LyricSongHeader(
                                    title: item?.title ?? l10n.noSong,
                                    artist: item?.artist ?? '',
                                    cover: _headerCover,
                                  ),
                                ),
                                Expanded(child: synchronized(_activeIndex)),
                              ],
                            ),
                          ),
                        ),
                        if (chrome)
                          Positioned(
                            top: 8,
                            left: 12,
                            right: 12,
                            child: Row(
                              children: [
                                IconButton(
                                  tooltip: l10n.exitStage,
                                  onPressed: () {
                                    setState(() {
                                      scene = false;
                                      following = true;
                                      _activeIndex =
                                          lyrics?.activeAt(
                                            _activePosition.value,
                                          ) ??
                                          -1;
                                    });
                                    _scheduleScroll(_activeIndex);
                                  },
                                  icon: Icon(
                                    Icons.fullscreen_exit_rounded,
                                    color: primaryInk,
                                  ),
                                ),
                                lockButton(
                                  primaryInk,
                                  mutedInk,
                                  colors.primary,
                                ),
                                const Spacer(),
                                Flexible(
                                  child: Text(
                                    l10n.tapBackdropToHideControls,
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: mutedInk,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        if (chrome)
                          Positioned(
                            bottom: 16,
                            left: 0,
                            right: 0,
                            child: Center(
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(28),
                                  color: glass
                                      ? primaryInk.withValues(
                                          alpha: dark ? 0.12 : 0.08,
                                        )
                                      : (amoled
                                            ? colors.surfaceContainerLow
                                            : colors.surfaceContainerHigh
                                                  .withValues(
                                                    alpha: dark ? 0.72 : 0.84,
                                                  )),
                                  border: Border.all(
                                    color: glass
                                        ? primaryInk.withValues(
                                            alpha: dark ? 0.22 : 0.14,
                                          )
                                        : colors.outlineVariant.withValues(
                                            alpha: dark ? 0.30 : 0.35,
                                          ),
                                    width: 0.8,
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 4,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        tooltip: l10n.previous,
                                        onPressed: widget.audio.skipToPrevious,
                                        icon: ThemeIcon(
                                          'previous',
                                          Icons.skip_previous_rounded,
                                          color: primaryInk,
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      StreamBuilder(
                                        stream: widget.audio.playerStateStream,
                                        initialData:
                                            widget.audio.player.playerState,
                                        builder: (context, _) {
                                          final playing =
                                              widget.audio.player.playing;
                                          return IconButton.filled(
                                            tooltip: playing
                                                ? l10n.pause
                                                : l10n.play,
                                            onPressed: () => playing
                                                ? widget.audio.pause()
                                                : widget.audio.play(),
                                            icon: Icon(
                                              playing
                                                  ? Icons.pause_rounded
                                                  : Icons.play_arrow_rounded,
                                            ),
                                          );
                                        },
                                      ),
                                      const SizedBox(width: 4),
                                      IconButton(
                                        tooltip: l10n.next,
                                        onPressed: widget.audio.skipToNext,
                                        icon: ThemeIcon(
                                          'next',
                                          Icons.skip_next_rounded,
                                          color: primaryInk,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  )
                : NotificationListener<UserScrollNotification>(
                    onNotification: (event) {
                      if ((!timed || !locked) &&
                          event.depth == 0 &&
                          event.metrics.axis == Axis.vertical &&
                          event.direction != ScrollDirection.idle) {
                        final hide =
                            event.direction == ScrollDirection.reverse &&
                            event.metrics.maxScrollExtent >
                                event.metrics.minScrollExtent;
                        if (hide != headerHidden) {
                          setState(() => headerHidden = hide);
                        }
                      }
                      return false;
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AnimatedCrossFade(
                          duration: reduceMotion
                              ? Duration.zero
                              : const Duration(milliseconds: 230),
                          sizeCurve: Curves.easeInOut,
                          crossFadeState: headerHidden
                              ? CrossFadeState.showSecond
                              : CrossFadeState.showFirst,
                          firstChild: GestureDetector(
                            behavior: HitTestBehavior.translucent,
                            onVerticalDragStart: (_) => _headerDrag = 0,
                            onVerticalDragUpdate: (event) =>
                                _headerDrag += event.delta.dy,
                            onVerticalDragEnd: (event) {
                              final velocity = event.primaryVelocity ?? 0;
                              if (_headerDrag >= 48 || velocity > 450) {
                                Navigator.of(context).maybePop();
                              }
                            },
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (defaultTargetPlatform ==
                                    TargetPlatform.android) ...[
                                  const SizedBox(height: 4),
                                  Container(
                                    width: 34,
                                    height: 3.5,
                                    decoration: BoxDecoration(
                                      color: mutedInk.withValues(alpha: 0.35),
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                  ),
                                ],
                                SizedBox(
                                  height: toolbar.preferredSize.height,
                                  child: toolbar,
                                ),
                              ],
                            ),
                          ),
                          secondChild: const SizedBox(width: double.infinity),
                        ),
                        if (error != null)
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 4,
                            ),
                            child: Text(
                              error!,
                              style: TextStyle(color: colors.error),
                            ),
                          ),
                        if (fetching) const LinearProgressIndicator(),
                        Expanded(
                          child: lyrics == null
                              ? Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(24),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        DecoratedBox(
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: glass
                                                ? primaryInk.withValues(
                                                    alpha: dark ? 0.10 : 0.06,
                                                  )
                                                : colors.surfaceContainerHigh,
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.all(18),
                                            child: Icon(
                                              Icons.lyrics_outlined,
                                              size: 32,
                                              color: mutedInk,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 16),
                                        Text(
                                          canImport
                                              ? l10n.importLyricsPrompt
                                              : fetching
                                              ? l10n.searchingLyrics
                                              : l10n.noLyricsAvailable,
                                          textAlign: TextAlign.center,
                                          style: theme.textTheme.bodyLarge
                                              ?.copyWith(color: mutedInk),
                                        ),
                                        if (canImport) ...[
                                          const SizedBox(height: 18),
                                          FilledButton.icon(
                                            onPressed: import,
                                            icon: const Icon(
                                              Icons.file_open_outlined,
                                            ),
                                            label: Text(l10n.importLyrics),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                )
                              : timed
                              ? synchronized(_activeIndex)
                              : SingleChildScrollView(
                                  physics:
                                      const AlwaysScrollableScrollPhysics(),
                                  padding: const EdgeInsets.fromLTRB(
                                    24,
                                    16,
                                    24,
                                    32,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      Align(
                                        alignment: Alignment.centerLeft,
                                        child: DecoratedBox(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              999,
                                            ),
                                            color: glass
                                                ? primaryInk.withValues(
                                                    alpha: 0.08,
                                                  )
                                                : colors.surfaceContainerHigh,
                                            border: Border.all(
                                              color: glass
                                                  ? primaryInk.withValues(
                                                      alpha: 0.16,
                                                    )
                                                  : colors.outlineVariant
                                                        .withValues(
                                                          alpha: 0.35,
                                                        ),
                                              width: 0.8,
                                            ),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 5,
                                            ),
                                            child: Text(
                                              l10n.lyricsNoSyncTimes,
                                              style: theme.textTheme.labelSmall
                                                  ?.copyWith(color: mutedInk),
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 20),
                                      SelectableText(
                                        lyrics!.plain,
                                        style: TextStyle(
                                          fontFamily: 'Plus Jakarta Sans',
                                          fontSize: 22 * _fontMultiplier,
                                          height: 1.55,
                                          fontWeight: FontWeight.w600,
                                          color: primaryInk,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                        ),
                      ],
                    ),
                  ),
          ),
        ),
      );
    },
  );
}
