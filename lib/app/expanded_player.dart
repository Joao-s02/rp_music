import 'player_equalizer.dart';

import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:audio_service/audio_service.dart';

import '../playback/music_handler.dart';
import '../domain/track.dart';
import '../l10n/l10n.dart';
import 'library_controller.dart';
import 'music_app.dart' show Artwork;
import 'scrolling_title.dart';
import 'volume_control.dart';
import 'track_swipe.dart';
import 'lyrics_view.dart';
import 'playback_queue.dart';
import 'song_transition.dart';
import '../themes/theme_library.dart';
import 'option_menu.dart';

Color? playerGlassInk(BuildContext context) {
  final theme = Theme.of(context);
  if (theme.extension<MusicAppearance>()?.isGlass != true) return null;
  return theme.brightness == Brightness.dark ? Colors.white : Colors.black87;
}

class ExpandedPlayer extends StatefulWidget {
  const ExpandedPlayer({
    super.key,
    required this.audio,
    required this.library,
    this.artworkFirst = true,
    this.onOpenAlbum,
  });
  final MusicHandler audio;
  final LibraryController library;
  final bool artworkFirst;
  final ValueChanged<Track>? onOpenAlbum;
  @override
  State<ExpandedPlayer> createState() => _ExpandedPlayerState();
}

class _ExpandedPlayerState extends State<ExpandedPlayer> {
  final outputRoutes = defaultTargetPlatform == TargetPlatform.android
      ? const EventChannel('rp_music/audio_output/route')
            .receiveBroadcastStream()
      : null;

  static const _outputChannel = MethodChannel('rp_music/audio_output');

  Future<void> showAudioOutput(String name) async {
    if (Platform.isWindows && outputRoutes == null) {
      try {
        await Process.start('explorer.exe', [
          'ms-settings:sound',
        ], mode: ProcessStartMode.detached);
      } on ProcessException {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(context.l10n.windowsSoundSettingsHint),
            ),
          );
        }
      }
      return;
    }
    if (await _openOutputAction('show') || !mounted) return;
    final routes = await _availableOutputRoutes();
    if (!mounted) return;
    final l10n = context.l10n;
    final action = await showOptionSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (sheet) => SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(l10n.audioOutput),
                subtitle: name.isEmpty ? null : Text(name),
              ),
              for (final route in routes)
                ListTile(
                  leading: const Icon(Icons.speaker_outlined),
                  title: Text(route.$2),
                  onTap: () => Navigator.pop(sheet, 'route:${route.$1}'),
                ),
              ListTile(
                leading: const Icon(Icons.volume_up_outlined),
                title: Text(l10n.soundSettings),
                onTap: () => Navigator.pop(sheet, 'soundSettings'),
              ),
              ListTile(
                leading: const Icon(Icons.bluetooth),
                title: Text(l10n.bluetoothDevices),
                onTap: () => Navigator.pop(sheet, 'bluetoothSettings'),
              ),
            ],
          ),
        ),
      ),
    );
    if (action == null) return;
    final opened = action.startsWith('route:')
        ? await _openOutputAction('transfer', {'id': action.substring(6)})
        : await _openOutputAction(action);
    if (opened || !mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.audioOutputChangeFailed)),
    );
  }

  Future<List<(String, String)>> _availableOutputRoutes() async {
    try {
      final routes = await _outputChannel.invokeListMethod<dynamic>('routes');
      return [
        for (final route in routes ?? const [])
          if (route case {'id': final String id, 'name': final String name})
            (id, name),
      ];
    } on PlatformException {
      return [];
    } on MissingPluginException {
      return [];
    }
  }

  Future<bool> _openOutputAction(
    String action, [
    Map<String, String>? args,
  ]) async {
    try {
      return await _outputChannel.invokeMethod<bool>(action, args) ?? false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  MusicHandler get audio => widget.audio;
  LibraryController get library => widget.library;
  String time(int ms) =>
      '${ms ~/ 60000}:${(ms ~/ 1000 % 60).toString().padLeft(2, '0')}';
  double _verticalDrag = 0;
  void queue() => showPlaybackQueue(context, audio, library);
  @override
  Widget build(BuildContext context) => StreamBuilder<dynamic>(
    // Keep the route subscription above the layout that changes on rotation.
    stream: outputRoutes,
    builder: (context, snapshot) => _buildPlayer(snapshot.data),
  );

  Widget _buildPlayer(dynamic route) => ListenableBuilder(
    listenable: library,
    builder: (context, _) => StreamBuilder<MediaItem?>(
      stream: audio.mediaItem,
      initialData: audio.mediaItem.value,
      builder: (context, snapshot) {
        final l10n = context.l10n;
        final item = snapshot.data;
        final track = audio.tracks.where((t) => t.id == item?.id).firstOrNull;
        final theme = Theme.of(context);
        final colors = theme.colorScheme;
        final local = track?.sourceId == null;
        final data = route is Map ? route : const {};
        final name = data['name'] as String? ?? '';
        final icon = switch (data['icon']) {
          'phone' => Icons.smartphone,
          'headphones' => Icons.headphones,
          'bluetooth' => Icons.bluetooth_audio,
          'tv' => Icons.tv,
          _ => Icons.speaker_outlined,
        };
        return LayoutBuilder(
          builder: (context, box) {
            final height = box.hasBoundedHeight
                ? box.maxHeight
                : MediaQuery.sizeOf(context).height - 160;
            final landscape = box.maxWidth >= 560 && height < 520;
            final textScale = MediaQuery.textScalerOf(context).scale(16) / 16;
            final dense = height < 480 || (height < 600 && textScale > 1.25);
            final veryDense =
                height < 400 || (height < 540 && textScale >= 1.55);
            final reduced =
                !library.animateTabChanges ||
                MediaQuery.disableAnimationsOf(context);
            final dark = theme.brightness == Brightness.dark;
            final glass = theme.extension<MusicAppearance>()?.isGlass == true;
            final amoled = dark && library.amoled && !glass;
            final glassInk = playerGlassInk(context);
            final primaryInk = glassInk ?? colors.onSurface;
            final mutedInk =
                glassInk?.withValues(alpha: 0.72) ?? colors.onSurfaceVariant;

            final albumName = (item?.album ?? track?.album ?? '').trim();
            final hasAlbum =
                albumName.isNotEmpty &&
                albumName != 'Sin álbum' &&
                albumName != l10n.nowPlayingTitle;
            final canOpenAlbum =
                hasAlbum && track != null && widget.onOpenAlbum != null;
            final showAlbumSubtitle =
                !dense && !landscape && hasAlbum && textScale <= 1.35;

            final headerRow = ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: veryDense ? 32 : (dense || landscape ? 40 : 48),
              ),
              child: Row(
                children: [
                  IconButton(
                    tooltip: l10n.minimizePlayerLabel,
                    padding: EdgeInsets.zero,
                    constraints: BoxConstraints(
                      minWidth: veryDense ? 32 : (dense || landscape ? 40 : 44),
                      minHeight: veryDense
                          ? 32
                          : (dense || landscape ? 40 : 44),
                    ),
                    style: veryDense
                        ? IconButton.styleFrom(
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          )
                        : null,
                    icon: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: veryDense ? 24 : (dense || landscape ? 26 : 28),
                      color: primaryInk,
                    ),
                    onPressed: () => Navigator.of(context).maybePop(),
                  ),
                  Expanded(
                    child: Center(
                      child: showAlbumSubtitle
                          ? Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  l10n.nowPlayingTitle,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: mutedInk.withValues(alpha: 0.85),
                                    letterSpacing: 0.4,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                if (canOpenAlbum)
                                  InkWell(
                                    borderRadius: BorderRadius.circular(8),
                                    onTap: () {
                                      widget.onOpenAlbum!(track);
                                      Navigator.of(context).maybePop();
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 6,
                                        vertical: 1,
                                      ),
                                      child: Text(
                                        albumName,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: theme.textTheme.labelMedium
                                            ?.copyWith(
                                              color: primaryInk,
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                    ),
                                  )
                                else
                                  Text(
                                    albumName,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: theme.textTheme.labelMedium
                                        ?.copyWith(
                                          color: primaryInk,
                                          fontWeight: FontWeight.w600,
                                        ),
                                  ),
                              ],
                            )
                          : Text(
                              l10n.nowPlayingTitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: mutedInk.withValues(alpha: 0.9),
                                letterSpacing: 0.35,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ),
                  ),
                  PlayerOptions(
                    audio: audio,
                    library: library,
                    onOpenAlbum: widget.onOpenAlbum,
                    compact: veryDense,
                  ),
                ],
              ),
            );

            final showHandle =
                !dense &&
                !landscape &&
                defaultTargetPlatform == TargetPlatform.android;
            final header = showHandle
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 2),
                      Container(
                        width: 34,
                        height: 3.5,
                        decoration: BoxDecoration(
                          color: mutedInk.withValues(alpha: 0.35),
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                      const SizedBox(height: 2),
                      headerRow,
                    ],
                  )
                : headerRow;

            final artistText = (item?.artist ?? track?.artist ?? '').trim();
            final isFavorite = library.favorites.contains(item?.id);
            final metadata = SongTransition(
              trackId: item?.id,
              enabled: library.animateTabChanges,
              alignment: Alignment.centerLeft,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ScrollingTitle(
                          textAlign: TextAlign.left,
                          text: item?.title ?? l10n.chooseSongPrompt,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontFamily: 'Plus Jakarta Sans',
                            fontSize: veryDense ? 16 : (dense ? 19 : 23),
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.45,
                            height: 1.18,
                            color: primaryInk,
                          ),
                        ),
                        if (!veryDense) ...[
                          SizedBox(height: dense ? 2 : 3),
                          Text(
                            artistText.isNotEmpty
                                ? artistText
                                : l10n.unknownArtist,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontSize: dense ? 13 : 15,
                              fontWeight: FontWeight.w500,
                              color: mutedInk,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isFavorite
                          ? (glass
                                ? primaryInk.withValues(alpha: 0.14)
                                : colors.primary.withValues(alpha: 0.14))
                          : Colors.transparent,
                    ),
                    child: IconButton(
                      tooltip: l10n.favorite,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 44,
                        minHeight: 44,
                      ),
                      onPressed: item == null || !local
                          ? null
                          : () => toggleFavoriteWithUndo(
                              context,
                              library,
                              item.id,
                            ),
                      icon: ThemeFavoriteIcon(selected: isFavorite),
                      color: isFavorite
                          ? (glass ? primaryInk : colors.primary)
                          : mutedInk,
                    ),
                  ),
                ],
              ),
            );

            final coverRadius = glass ? 24.0 : 22.0;
            final artwork = TrackSwipe(
              audio: audio,
              child: StreamBuilder<bool>(
                stream: audio.playerStateStream
                    .map((s) => s.playing)
                    .distinct(),
                initialData: audio.player.playing,
                builder: (context, state) {
                  final playing = state.data ?? audio.player.playing;
                  return Center(
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: AnimatedScale(
                        scale: (playing || reduced) ? 1.0 : 0.94,
                        duration: reduced
                            ? Duration.zero
                            : const Duration(milliseconds: 340),
                        curve: Curves.easeOutCubic,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(coverRadius),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(
                                  alpha: dark ? 0.38 : 0.15,
                                ),
                                blurRadius: 26,
                                offset: const Offset(0, 12),
                              ),
                              if (!amoled && !glass)
                                BoxShadow(
                                  color: colors.primary.withValues(
                                    alpha: dark ? 0.12 : 0.06,
                                  ),
                                  blurRadius: 34,
                                  spreadRadius: -6,
                                  offset: const Offset(0, 10),
                                ),
                            ],
                          ),
                          child: DecoratedBox(
                            position: DecorationPosition.foreground,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(coverRadius),
                              border: Border.all(
                                color: (dark ? Colors.white : Colors.black)
                                    .withValues(
                                      alpha: glass
                                          ? (dark ? 0.18 : 0.12)
                                          : (dark ? 0.08 : 0.07),
                                    ),
                                width: 0.9,
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(coverRadius),
                              clipBehavior: Clip.antiAlias,
                              child: SongTransition(
                                trackId: item?.id,
                                enabled: library.animateTabChanges,
                                child: Artwork(
                                  id: item?.id,
                                  library: library,
                                  size: double.infinity,
                                  cornerRadius: coverRadius,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            );

            final playSize = veryDense
                ? 46.0
                : (dense ? 58.0 : 66.0);
            final controls = StreamBuilder(
              stream: audio.playerStateStream,
              initialData: audio.player.playerState,
              builder: (context, state) {
                final playing = state.data?.playing ?? audio.player.playing;
                final toggleInactive = mutedInk.withValues(alpha: 0.72);
                final toggleActive = glass ? primaryInk : colors.primary;
                final repeatActive =
                    audio.repeatMode != AudioServiceRepeatMode.none;
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: dense ? 0 : 2),
                  child: Row(
                    children: [
                      Expanded(
                        child: _ToggleControl(
                          tooltip: l10n.shuffle,
                          selected: audio.shuffle,
                          activeColor: toggleActive,
                          inactiveColor: toggleInactive,
                          iconSize: veryDense ? 18 : (dense ? 20 : 22),
                          dense: dense,
                          veryDense: veryDense,
                          reduced: reduced,
                          icon: const ThemeIcon('shuffle', Icons.shuffle),
                          onPressed: () {
                            if (library.hapticsEnabled &&
                                defaultTargetPlatform ==
                                    TargetPlatform.android) {
                              HapticFeedback.selectionClick();
                            }
                            setState(() => audio.shuffle = !audio.shuffle);
                            audio.saveSession();
                          },
                        ),
                      ),
                      Expanded(
                        child: IconButton(
                          tooltip: l10n.previous,
                          padding: veryDense ? EdgeInsets.zero : null,
                          constraints: veryDense
                              ? const BoxConstraints(
                                  minWidth: 36,
                                  minHeight: 34,
                                )
                              : null,
                          onPressed: item == null ? null : audio.skipToPrevious,
                          icon: const ThemeIcon(
                            'previous',
                            Icons.skip_previous_rounded,
                          ),
                          color: primaryInk,
                          iconSize: veryDense ? 28 : (dense ? 30 : 34),
                        ),
                      ),
                      glass
                          ? DecoratedBox(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: primaryInk.withValues(
                                  alpha: dark ? 0.14 : 0.08,
                                ),
                                border: Border.all(
                                  color: primaryInk.withValues(
                                    alpha: dark ? 0.24 : 0.14,
                                  ),
                                  width: 0.9,
                                ),
                              ),
                              child: IconButton(
                                tooltip: playing ? l10n.pause : l10n.play,
                                style: IconButton.styleFrom(
                                  foregroundColor: primaryInk,
                                  fixedSize: Size.square(playSize),
                                  padding: EdgeInsets.zero,
                                  alignment: Alignment.center,
                                  iconSize: veryDense
                                      ? 30
                                      : (dense ? 34 : 40),
                                ),
                                onPressed: () {
                                  if (library.hapticsEnabled &&
                                      defaultTargetPlatform ==
                                          TargetPlatform.android) {
                                    HapticFeedback.lightImpact();
                                  }
                                  playing ? audio.pause() : audio.play();
                                },
                                icon: ThemeIcon(
                                  playing ? 'pause' : 'play',
                                  playing
                                      ? Icons.pause_rounded
                                      : Icons.play_arrow_rounded,
                                ),
                              ),
                            )
                          : Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: colors.primary.withValues(
                                      alpha: amoled ? 0.18 : 0.24,
                                    ),
                                    blurRadius: 24,
                                    spreadRadius: 1,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: IconButton.filled(
                                tooltip: playing ? l10n.pause : l10n.play,
                                style: IconButton.styleFrom(
                                  backgroundColor: colors.primary,
                                  foregroundColor: colors.onPrimary,
                                  fixedSize: Size.square(playSize),
                                  padding: EdgeInsets.zero,
                                  alignment: Alignment.center,
                                  iconSize: veryDense
                                      ? 28
                                      : (dense ? 32 : 36),
                                ),
                                onPressed: () {
                                  if (library.hapticsEnabled &&
                                      defaultTargetPlatform ==
                                          TargetPlatform.android) {
                                    HapticFeedback.lightImpact();
                                  }
                                  playing ? audio.pause() : audio.play();
                                },
                                icon: ThemeIcon(
                                  playing ? 'pause' : 'play',
                                  playing
                                      ? Icons.pause_rounded
                                      : Icons.play_arrow_rounded,
                                ),
                              ),
                            ),
                      Expanded(
                        child: IconButton(
                          tooltip: l10n.next,
                          padding: veryDense ? EdgeInsets.zero : null,
                          constraints: veryDense
                              ? const BoxConstraints(
                                  minWidth: 36,
                                  minHeight: 34,
                                )
                              : null,
                          onPressed: item == null ? null : audio.skipToNext,
                          icon: const ThemeIcon(
                            'next',
                            Icons.skip_next_rounded,
                          ),
                          color: primaryInk,
                          iconSize: veryDense ? 28 : (dense ? 30 : 34),
                        ),
                      ),
                      Expanded(
                        child: _ToggleControl(
                          tooltip: switch (audio.repeatMode) {
                            AudioServiceRepeatMode.none => l10n.repeatOff,
                            AudioServiceRepeatMode.one => l10n.repeatOne,
                            _ => l10n.repeatAll,
                          },
                          selected: repeatActive,
                          activeColor: toggleActive,
                          inactiveColor: toggleInactive,
                          iconSize: veryDense ? 18 : (dense ? 20 : 22),
                          dense: dense,
                          veryDense: veryDense,
                          reduced: reduced,
                          icon: ThemeIcon(
                            'repeat',
                            audio.repeat
                                ? Icons.repeat_one_rounded
                                : Icons.repeat_rounded,
                          ),
                          onPressed: () {
                            if (library.hapticsEnabled &&
                                defaultTargetPlatform ==
                                    TargetPlatform.android) {
                              HapticFeedback.selectionClick();
                            }
                            setState(() {
                              audio.setRepeatMode(switch (audio.repeatMode) {
                                AudioServiceRepeatMode.none =>
                                  AudioServiceRepeatMode.all,
                                AudioServiceRepeatMode.all =>
                                  AudioServiceRepeatMode.one,
                                _ => AudioServiceRepeatMode.none,
                              });
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                );
              },
            );

            final actionColor = glass
                ? primaryInk.withValues(alpha: 0.86)
                : colors.onSurfaceVariant;
            final externalOutput = const {
              'bluetooth',
              'headphones',
              'tv',
            }.contains(data['icon']);
            final outputColor = externalOutput
                ? (glass ? primaryInk : colors.primary)
                : actionColor;
            final actions = DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(glass ? 26 : 24),
                color: glass
                    ? primaryInk.withValues(alpha: dark ? 0.09 : 0.05)
                    : (amoled
                          ? colors.surfaceContainerLow
                          : colors.surfaceContainerHigh.withValues(
                              alpha: dark ? 0.52 : 0.65,
                            )),
                border: Border.all(
                  color: glass
                      ? primaryInk.withValues(alpha: dark ? 0.18 : 0.12)
                      : colors.outlineVariant.withValues(
                          alpha: dark ? 0.28 : 0.32,
                        ),
                  width: 0.8,
                ),
              ),
              child: Row(
                children: [
                  _PlayerAction(
                    dense: dense,
                    veryDense: veryDense,
                    tooltip: l10n.lyrics,
                    icon: ThemeIcon(
                      'lyrics',
                      Icons.lyrics_outlined,
                      size: veryDense ? 20 : 22,
                      color: actionColor,
                    ),
                    onPressed: item == null
                        ? null
                        : () {
                            final view = LyricsView(
                              motion: library.lyricStyle,
                              audio: audio,
                              controller: library.lyrics,
                              loadCover: library.thumbnailFor,
                              animate: library.animateTabChanges,
                              keepScreenOn: library.keepScreenOnLyrics,
                              fontSize: library.lyricFontSize,
                            );
                            final animate = !reduced;
                            Navigator.of(context).push(
                              defaultTargetPlatform == TargetPlatform.android
                                  ? PageRouteBuilder<void>(
                                      transitionDuration: animate
                                          ? const Duration(milliseconds: 240)
                                          : Duration.zero,
                                      reverseTransitionDuration: animate
                                          ? const Duration(milliseconds: 200)
                                          : Duration.zero,
                                      pageBuilder: (_, _, _) => view,
                                      transitionsBuilder:
                                          (_, animation, _, child) =>
                                              SlideTransition(
                                                position:
                                                    Tween(
                                                      begin: const Offset(0, 1),
                                                      end: Offset.zero,
                                                    ).animate(
                                                      CurvedAnimation(
                                                        parent: animation,
                                                        curve:
                                                            Curves.easeOutCubic,
                                                      ),
                                                    ),
                                                child: child,
                                              ),
                                    )
                                  : MaterialPageRoute<void>(
                                      builder: (_) => view,
                                    ),
                            );
                          },
                  ),
                  _PlayerAction(
                    dense: dense,
                    veryDense: veryDense,
                    tooltip: l10n.queue,
                    icon: ThemeIcon(
                      'queue',
                      Icons.queue_music,
                      size: veryDense ? 20 : 22,
                      color: actionColor,
                    ),
                    onPressed: queue,
                  ),
                  _PlayerAction(
                    dense: dense,
                    veryDense: veryDense,
                    tooltip: l10n.audioOutput,
                    activeDot: externalOutput,
                    dotColor: outputColor,
                    icon: Icon(
                      icon,
                      size: veryDense ? 20 : 22,
                      color: outputColor,
                    ),
                    onPressed: () => showAudioOutput(name),
                  ),
                ],
              ),
            );

            final timeStyle = theme.textTheme.labelMedium?.copyWith(
              color: mutedInk,
              fontWeight: FontWeight.w600,
              fontFeatures: const [FontFeature.tabularFigures()],
            );
            final sliderAccent = glass ? primaryInk : colors.primary;
            final timeline = StreamBuilder(
              stream: audio.positionStream,
              initialData: audio.player.position,
              builder: (context, position) => StreamBuilder(
                stream: audio.durationStream,
                initialData:
                    audio.player.duration ?? audio.mediaItem.value?.duration,
                builder: (context, duration) {
                  final total =
                      duration.data?.inMilliseconds ??
                      item?.duration?.inMilliseconds ??
                      0;
                  final current = (position.data?.inMilliseconds ?? 0).clamp(
                    0,
                    total,
                  );
                  return Column(
                    children: [
                      SliderTheme(
                        data: theme.sliderTheme.copyWith(
                          trackHeight: 4,
                          activeTrackColor: sliderAccent,
                          inactiveTrackColor: primaryInk.withValues(
                            alpha: dark ? 0.16 : 0.13,
                          ),
                          thumbColor: sliderAccent,
                          overlayColor: sliderAccent.withValues(alpha: 0.16),
                          thumbShape: const RoundSliderThumbShape(
                            enabledThumbRadius: 6,
                            pressedElevation: 4,
                          ),
                          overlayShape: RoundSliderOverlayShape(
                            overlayRadius: veryDense ? 10 : 14,
                          ),
                          trackShape: const RoundedRectSliderTrackShape(),
                        ),
                        child: Slider(
                          padding: EdgeInsets.zero,
                          value: current.toDouble(),
                          max: total > 0 ? total.toDouble() : 1,
                          semanticFormatterCallback: (value) =>
                              time(value.round()),
                          onChanged: total <= 0
                              ? null
                              : (value) => audio.seek(
                                  Duration(milliseconds: value.round()),
                                ),
                        ),
                      ),
                      SizedBox(height: veryDense ? 2 : 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(time(current), style: timeStyle),
                          Expanded(
                            child: Center(
                              child: _FormatChip(
                                label:
                                    track?.format ?? l10n.audioFormatFallback,
                                glass: glass,
                                amoled: amoled,
                                dark: dark,
                                dense: veryDense,
                                primaryInk: primaryInk,
                                colors: colors,
                              ),
                            ),
                          ),
                          Text(time(total), style: timeStyle),
                        ],
                      ),
                    ],
                  );
                },
              ),
            );

            final panel = landscape
                ? Column(
                    children: [
                      header,
                      SizedBox(height: veryDense ? 0 : 4),
                      Expanded(
                        child: Row(
                          children: [
                            Expanded(flex: 4, child: artwork),
                            const SizedBox(width: 24),
                            Expanded(
                              flex: 6,
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  metadata,
                                  timeline,
                                  controls,
                                  actions,
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      header,
                      SizedBox(height: dense ? 4 : 8),
                      if (widget.artworkFirst)
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: dense ? 4 : 6,
                              vertical: dense ? 2 : 6,
                            ),
                            child: artwork,
                          ),
                        ),
                      SizedBox(height: dense ? 8 : 18),
                      metadata,
                      SizedBox(height: dense ? 6 : 14),
                      timeline,
                      if (!widget.artworkFirst) Expanded(child: artwork),
                      SizedBox(height: dense ? 4 : 10),
                      controls,
                      SizedBox(height: dense ? 6 : 14),
                      actions,
                      if (!dense)
                        SizedBox(height: (height * 0.015).clamp(4.0, 14.0)),
                    ],
                  );
            return GestureDetector(
              behavior: HitTestBehavior.translucent,
              onVerticalDragStart: (_) => _verticalDrag = 0,
              onVerticalDragUpdate: (event) => _verticalDrag += event.delta.dy,
              onVerticalDragEnd: (event) {
                final speed = event.primaryVelocity ?? 0;
                if (_verticalDrag <= -48 || speed < -500) {
                  queue();
                } else if (_verticalDrag >= 48 || speed > 500) {
                  Navigator.maybePop(context);
                }
              },
              child: SizedBox(height: height, child: panel),
            );
          },
        );
      },
    ),
  );
}

class _FormatChip extends StatelessWidget {
  const _FormatChip({
    required this.label,
    required this.glass,
    required this.amoled,
    required this.dark,
    this.dense = false,
    required this.primaryInk,
    required this.colors,
  });

  final String label;
  final bool glass;
  final bool amoled;
  final bool dark;
  final bool dense;
  final Color primaryInk;
  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    final background = glass
        ? primaryInk.withValues(alpha: 0.08)
        : (amoled
              ? colors.surfaceContainerHigh
              : colors.secondary.withValues(alpha: dark ? 0.14 : 0.10));
    final border = glass
        ? primaryInk.withValues(alpha: 0.16)
        : (amoled
              ? colors.outlineVariant.withValues(alpha: 0.45)
              : colors.secondary.withValues(alpha: dark ? 0.30 : 0.24));
    final textColor = glass
        ? primaryInk.withValues(alpha: 0.88)
        : (amoled
              ? colors.onSurfaceVariant
              : (dark ? colors.secondary : colors.primary));
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        color: background,
        border: Border.all(color: border, width: 0.8),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: dense ? 8 : 10,
          vertical: dense ? 1 : 2.5,
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
            color: textColor,
          ),
        ),
      ),
    );
  }
}

class _ToggleControl extends StatelessWidget {
  const _ToggleControl({
    required this.tooltip,
    required this.selected,
    required this.activeColor,
    required this.inactiveColor,
    required this.iconSize,
    required this.dense,
    this.veryDense = false,
    required this.reduced,
    required this.icon,
    required this.onPressed,
  });

  final String tooltip;
  final bool selected;
  final Color activeColor;
  final Color inactiveColor;
  final double iconSize;
  final bool dense;
  final bool veryDense;
  final bool reduced;
  final Widget icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      IconButton(
        tooltip: tooltip,
        isSelected: selected,
        visualDensity: dense ? VisualDensity.compact : VisualDensity.standard,
        padding: EdgeInsets.zero,
        constraints: BoxConstraints(
          minWidth: veryDense ? 36 : 40,
          minHeight: veryDense ? 30 : (dense ? 34 : 40),
        ),
        iconSize: iconSize,
        color: selected ? activeColor : inactiveColor,
        onPressed: onPressed,
        icon: icon,
      ),
      AnimatedOpacity(
        opacity: selected ? 1 : 0,
        duration: reduced ? Duration.zero : const Duration(milliseconds: 180),
        child: Container(
          width: 4,
          height: 4,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: activeColor,
          ),
        ),
      ),
    ],
  );
}

class _PlayerAction extends StatelessWidget {
  const _PlayerAction({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    required this.dense,
    this.veryDense = false,
    this.activeDot = false,
    this.dotColor,
  });
  final Widget icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final bool dense;
  final bool veryDense;
  final bool activeDot;
  final Color? dotColor;
  @override
  Widget build(BuildContext context) => Expanded(
    child: Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(20),
        child: SizedBox(
          height: veryDense ? 34 : (dense ? 40 : 48),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                icon,
                if (activeDot) ...[
                  const SizedBox(height: 2),
                  Container(
                    width: 4,
                    height: 4,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: dotColor ?? Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

void _showPlayerVolume(
  BuildContext context,
  MusicHandler audio,
  LibraryController library,
) => showOptionSheet<void>(
  context: context,
  showDragHandle: true,
  builder: (context) => SafeArea(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            context.l10n.volume,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          VolumeControl(audio: audio, library: library, showPercentage: true),
        ],
      ),
    ),
  ),
);

class PlayerOptions extends StatelessWidget {
  const PlayerOptions({
    super.key,
    required this.audio,
    this.library,
    this.onOpenAlbum,
    this.compact = false,
  });
  final MusicHandler audio;
  final LibraryController? library;
  final ValueChanged<Track>? onOpenAlbum;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return IconButton(
      tooltip: l10n.playerOptionsTooltip,
      visualDensity: compact ? VisualDensity.compact : null,
      padding: compact ? EdgeInsets.zero : null,
      iconSize: compact ? 18 : 22,
      constraints: compact
          ? const BoxConstraints(minWidth: 36, minHeight: 28)
          : const BoxConstraints(minWidth: 44, minHeight: 44),
      style: compact
          ? IconButton.styleFrom(
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            )
          : null,
      icon: ThemeIcon(
        'more',
        Icons.more_vert,
        size: compact ? 18 : 22,
        color:
            playerGlassInk(context) ??
            (compact
                ? Theme.of(context).colorScheme.onSurfaceVariant
                : Theme.of(context).colorScheme.onSurface),
      ),
      onPressed: () async {
        final item = audio.mediaItem.value;
        final track = audio.tracks
            .where((track) => track.id == item?.id)
            .firstOrNull;
        final shareId =
            track != null &&
                track.sourceId == null &&
                Uri.tryParse(track.id)?.scheme == 'content'
            ? track.id
            : null;
        final action = await showOptionSheet<String>(
          context: context,
          showDragHandle: true,
          builder: (sheet) => SafeArea(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final (id, label, icon, enabled) in [
                    (
                      'album',
                      l10n.goToAlbum,
                      Icons.album_outlined,
                      track != null && onOpenAlbum != null,
                    ),
                    if (library != null)
                      ('volume', l10n.volume, Icons.volume_up_outlined, true),
                    (
                      'eq',
                      l10n.equalizer,
                      Icons.equalizer,
                      audio.supportsEqualizer,
                    ),
                    (
                      'details',
                      l10n.songDetails,
                      Icons.info_outline,
                      item != null,
                    ),
                    if (Platform.isAndroid)
                      (
                        'share',
                        l10n.shareSong,
                        Icons.share_outlined,
                        shareId != null,
                      ),
                    (
                      'sleep',
                      l10n.sleepTimer,
                      Icons.timer_outlined,
                      true,
                    ),
                  ])
                    ListTile(
                      leading: Icon(icon),
                      title: Text(label),
                      onTap: enabled ? () => Navigator.pop(sheet, id) : null,
                    ),
                ],
              ),
            ),
          ),
        );
        if (!context.mounted) return;
        switch (action) {
          case 'album':
            onOpenAlbum!(track!);
            Navigator.pop(context);
          case 'volume':
            _showPlayerVolume(context, audio, library!);
          case 'eq':
            showPlayerEqualizer(context, audio);
          case 'details':
            await showSongDetails(context, track, item: item);
          case 'share':
            if (shareId == null) return;
            try {
              await const MethodChannel('rp_music/system')
                  .invokeMethod<void>('shareTrack', {'id': shareId});
            } on PlatformException catch (error) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      error.message ?? l10n.shareSongFailed,
                    ),
                  ),
                );
              }
            }
          case 'sleep':
            await showSleepTimer(context, audio);
        }
      },
    );
  }
}

Future<void> showSleepTimer(BuildContext context, MusicHandler audio) async {
  final l10n = context.l10n;
  const durations = [1, 5, 10, 15, 30, 45, 60, 90, 120];
  final selection = await showModalBottomSheet<int>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (sheet) => SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.sleepTimer,
              style: Theme.of(sheet).textTheme.titleLarge,
            ),
            if (audio.sleepTimerRemaining case final time?)
              Text(l10n.sleepTimerRemaining((time.inSeconds / 60).ceil())),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: [
                for (final minutes in durations)
                  ActionChip(
                    label: Text(l10n.minutesShort(minutes)),
                    onPressed: () => Navigator.pop(sheet, minutes),
                  ),
                if (audio.sleepTimerRemaining != null)
                  ActionChip(
                    label: Text(l10n.cancelTimer),
                    onPressed: () => Navigator.pop(sheet, 0),
                  ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
  if (selection == null || !context.mounted) return;
  audio.setSleepTimer(selection == 0 ? null : Duration(minutes: selection));
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        selection == 0
            ? l10n.timerCancelled
            : l10n.timerPausedInMinutes(selection),
      ),
    ),
  );
}

Future<void> showSongDetails(
  BuildContext context,
  Track? track, {
  MediaItem? item,
}) async {
  final l10n = context.l10n;
  final duration = item?.duration?.inMilliseconds ?? track?.durationMs ?? 0;
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (context) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: .65,
      minChildSize: .32,
      maxChildSize: .9,
      builder: (context, controller) => SafeArea(
        child: SingleChildScrollView(
          controller: controller,
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.songDetails,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              for (final entry in <String, String>{
                l10n.detailTitle: item?.title ?? track?.title ?? l10n.noSong,
                l10n.detailArtists:
                    track?.artists.join(', ') ?? item?.artist ?? '—',
                l10n.detailAlbum: item?.album ?? track?.album ?? '—',
                l10n.detailSource:
                    item?.extras?['sourceName'] as String? ??
                    track?.sourceName ??
                    l10n.localAudio,
                l10n.detailFormat: track?.format ?? l10n.audioFormatFallback,
                if (duration > 0)
                  l10n.detailDuration:
                      '${duration ~/ 60000}:${(duration ~/ 1000 % 60).toString().padLeft(2, '0')}',
                if (track != null && track.trackNumber > 0)
                  l10n.detailTrack: '${track.trackNumber}',
                if (track != null && track.discNumber > 0)
                  l10n.detailDisc: '${track.discNumber}',
                if (track != null && track.size > 0)
                  l10n.detailSize:
                      '${(track.size / 1048576).toStringAsFixed(1)} MB',
                if (track != null && track.sourceId == null)
                  l10n.detailLocation: track.id,
              }.entries)
                Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        entry.key,
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                      const SizedBox(height: 4),
                      SelectableText(entry.value),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    ),
  );
}
