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
            final dense = height < 440 || height < 560 && textScale > 1.3;
            final glass = theme.extension<MusicAppearance>()?.isGlass == true;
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
                            fontSize: dense ? 20 : 24,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        if (!dense)
                          Text(
                            [item?.artist, item?.album]
                                .whereType<String>()
                                .where((t) => t.isNotEmpty)
                                .join(' · '),
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 4),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      PlayerOptions(
                        audio: audio,
                        library: library,
                        onOpenAlbum: widget.onOpenAlbum,
                        compact: true,
                      ),
                      IconButton(
                        tooltip: l10n.favorite,
                        visualDensity: VisualDensity.compact,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 40,
                          minHeight: 36,
                        ),
                        onPressed: item == null || !local
                            ? null
                            : () => toggleFavoriteWithUndo(
                                context,
                                library,
                                item.id,
                              ),
                        icon: ThemeFavoriteIcon(
                          selected: library.favorites.contains(item?.id),
                        ),
                        color: colors.primary,
                      ),
                    ],
                  ),
                ],
              ),
            );
            final artwork = TrackSwipe(
              audio: audio,
              child: Center(
                child: AspectRatio(
                  aspectRatio: 1,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    clipBehavior: Clip.antiAlias,
                    child: SongTransition(
                      trackId: item?.id,
                      enabled: library.animateTabChanges,
                      child: Artwork(
                        id: item?.id,
                        library: library,
                        size: double.infinity,
                      ),
                    ),
                  ),
                ),
              ),
            );
            final controls = StreamBuilder(
              stream: audio.playerStateStream,
              initialData: audio.player.playerState,
              builder: (context, state) {
                final playing = state.data?.playing ?? audio.player.playing;
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: dense ? 0 : 6),
                  child: Row(
                    children: [
                      Expanded(
                        child: IconButton(
                          tooltip: l10n.shuffle,
                          isSelected: audio.shuffle,
                          onPressed: () {
                            setState(() => audio.shuffle = !audio.shuffle);
                            audio.saveSession();
                          },
                          icon: const ThemeIcon('shuffle', Icons.shuffle),
                          color: audio.shuffle ? colors.primary : null,
                        ),
                      ),
                      Expanded(
                        child: IconButton(
                          tooltip: l10n.previous,
                          onPressed: item == null ? null : audio.skipToPrevious,
                          icon: const ThemeIcon(
                            'previous',
                            Icons.skip_previous_rounded,
                          ),
                          iconSize: 32,
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: glass
                                  ? Colors.transparent
                                  : colors.primary.withValues(alpha: .14),
                              blurRadius: 28,
                              spreadRadius: 3,
                            ),
                          ],
                        ),
                        child: IconButton.filled(
                          tooltip: playing ? l10n.pause : l10n.play,
                          style: IconButton.styleFrom(
                            backgroundColor: glass ? Colors.transparent : null,
                            foregroundColor: glass ? colors.onSurface : null,
                            fixedSize: Size.square(dense ? 56 : 64),
                            padding: EdgeInsets.zero,
                            alignment: Alignment.center,
                            iconSize: glass
                                ? (dense ? 48 : 56)
                                : (dense ? 32 : 36),
                          ),
                          onPressed: () =>
                              playing ? audio.pause() : audio.play(),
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
                          onPressed: item == null ? null : audio.skipToNext,
                          icon: const ThemeIcon(
                            'next',
                            Icons.skip_next_rounded,
                          ),
                          iconSize: 32,
                        ),
                      ),
                      Expanded(
                        child: IconButton(
                          tooltip: switch (audio.repeatMode) {
                            AudioServiceRepeatMode.none => l10n.repeatOff,
                            AudioServiceRepeatMode.one => l10n.repeatOne,
                            _ => l10n.repeatAll,
                          },
                          isSelected:
                              audio.repeatMode != AudioServiceRepeatMode.none,
                          onPressed: () => setState(() {
                            audio.setRepeatMode(switch (audio.repeatMode) {
                              AudioServiceRepeatMode.none =>
                                AudioServiceRepeatMode.all,
                              AudioServiceRepeatMode.all =>
                                AudioServiceRepeatMode.one,
                              _ => AudioServiceRepeatMode.none,
                            });
                          }),
                          icon: ThemeIcon(
                            'repeat',
                            audio.repeat
                                ? Icons.repeat_one_rounded
                                : Icons.repeat_rounded,
                          ),
                          color: audio.repeatMode == AudioServiceRepeatMode.none
                              ? null
                              : colors.primary,
                        ),
                      ),
                    ],
                  ),
                );
              },
            );

            final actionColor =
                playerGlassInk(context) ?? colors.onSurfaceVariant;
            final actions = Row(
              children: [
                _PlayerAction(
                  dense: dense,
                  tooltip: l10n.lyrics,
                  icon: ThemeIcon(
                    'lyrics',
                    Icons.lyrics_outlined,
                    size: 22,
                    color: actionColor,
                  ),
                  onPressed: item == null
                      ? null
                      : () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => LyricsView(
                              motion: library.lyricStyle,
                              audio: audio,
                              controller: library.lyrics,
                              loadCover: library.thumbnailFor,
                              animate: library.animateTabChanges,
                            ),
                          ),
                        ),
                ),
                _PlayerAction(
                  dense: dense,
                  tooltip: l10n.queue,
                  icon: ThemeIcon(
                    'queue',
                    Icons.queue_music,
                    size: 22,
                    color: playerGlassInk(context) ?? colors.primary,
                  ),
                  onPressed: queue,
                ),
                _PlayerAction(
                  dense: dense,
                  tooltip: l10n.audioOutput,
                  icon: Icon(icon, size: 22, color: actionColor),
                  onPressed: () => showAudioOutput(name),
                ),
              ],
            );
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
                      Slider(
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
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            time(current),
                            style: theme.textTheme.labelMedium,
                          ),
                          Expanded(
                            child: Text(
                              track?.format ?? l10n.audioFormatFallback,
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.labelMedium?.copyWith(
                                color:
                                    playerGlassInk(context) ??
                                    colors.onSurfaceVariant,
                              ),
                            ),
                          ),
                          Text(time(total), style: theme.textTheme.labelMedium),
                        ],
                      ),
                    ],
                  );
                },
              ),
            );

            final panel = landscape
                ? Row(
                    children: [
                      Expanded(flex: 4, child: artwork),
                      const SizedBox(width: 24),
                      Expanded(
                        flex: 6,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            metadata,
                            timeline,
                            controls,
                            actions,
                          ],
                        ),
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (widget.artworkFirst) Expanded(child: artwork),
                      const SizedBox(height: 8),
                      metadata,
                      const SizedBox(height: 4),
                      timeline,
                      if (!widget.artworkFirst) Expanded(child: artwork),
                      controls,
                      actions,
                      if (!dense) SizedBox(height: height * (glass ? .035 : .02)),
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

class _PlayerAction extends StatelessWidget {
  const _PlayerAction({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    required this.dense,
  });
  final Widget icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final bool dense;
  @override
  Widget build(BuildContext context) => Expanded(
    child: Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          height: dense ? 40 : 48,
          child: Center(child: icon),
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
      constraints: compact
          ? const BoxConstraints(minWidth: 36, minHeight: 28)
          : null,
      style: compact
          ? IconButton.styleFrom(
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            )
          : null,
      iconSize: compact ? 18 : null,
      icon: ThemeIcon(
        'more',
        Icons.more_vert,
        size: compact ? 18 : null,
        color:
            playerGlassInk(context) ??
            (compact ? Theme.of(context).colorScheme.onSurfaceVariant : null),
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
