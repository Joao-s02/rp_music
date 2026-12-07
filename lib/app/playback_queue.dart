import 'mix_editor.dart';
import 'option_menu.dart';
import '../themes/theme_library.dart';

import 'package:audio_service/audio_service.dart' show AudioServiceRepeatMode;
import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../playback/music_handler.dart';
import 'library_controller.dart';
import 'music_app.dart' show Artwork;
import 'now_playing_bars.dart';

Future<void> showPlaybackQueue(
  BuildContext context,
  MusicHandler audio,
  LibraryController library,
) async {
  if (MediaQuery.sizeOf(context).width >= 850) {
    await showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: context.l10n.closeQueue,
      pageBuilder: (context, _, _) => Align(
        alignment: Alignment.centerRight,
        child: SafeArea(
          child: SizedBox(
            width: 420,
            child: ScaffoldMessenger(
              child: Scaffold(
                body: PlaybackQueue(
                  audio: audio,
                  library: library,
                  onClose: () => Navigator.pop(context),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    return;
  }
  await showOptionSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (context) => SafeArea(
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * .72,
        child: ScaffoldMessenger(
          child: Scaffold(
            backgroundColor:
                Theme.of(context).extension<MusicAppearance>()?.isGlass == true
                ? Colors.transparent
                : null,
            body: PlaybackQueue(
              audio: audio,
              library: library,
              onPullDown: () => Navigator.pop(context),
            ),
          ),
        ),
      ),
    ),
  );
}

enum _QueueAction { next, up, down, remove }

Future<T?> showTrackContextMenu<T>(
  BuildContext context,
  Offset position,
  List<PopupMenuEntry<T>> items,
) {
  if (Theme.of(context).extension<MusicAppearance>()?.isGlass == true) {
    return showOptionSheet<T>(
      context: context,
      builder: (sheet) => SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min, children: items),
      ),
    );
  }
  final overlay =
      Navigator.of(context).overlay!.context.findRenderObject()! as RenderBox;
  final point = overlay.globalToLocal(position);
  return showMenu<T>(
    context: context,
    position: RelativeRect.fromSize(point & Size.zero, overlay.size),
    items: items,
    color: Theme.of(context).colorScheme.surfaceContainerHigh,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
    ),
  );
}

class TrackContextRegion extends StatelessWidget {
  const TrackContextRegion({
    super.key,
    required this.open,
    required this.child,
  });
  final ValueChanged<Offset> open;
  final Widget child;

  @override
  Widget build(BuildContext context) => GestureDetector(
    behavior: HitTestBehavior.opaque,
    onLongPressStart: (details) => open(details.globalPosition),
    onSecondaryTapUp: (details) => open(details.globalPosition),
    child: child,
  );
}

class PlaybackQueue extends StatefulWidget {
  const PlaybackQueue({
    super.key,
    required this.audio,
    this.library,
    this.onClose,
    this.onPullDown,
  });
  final MusicHandler audio;
  final LibraryController? library;
  final VoidCallback? onClose;
  final VoidCallback? onPullDown;

  @override
  State<PlaybackQueue> createState() => _PlaybackQueueState();
}

class _PlaybackQueueState extends State<PlaybackQueue> {
  MusicHandler get audio => widget.audio;
  LibraryController? get library => widget.library;
  VoidCallback? get onClose => widget.onClose;
  List<int>? dragOrder;
  double _topOverscroll = 0;
  bool _dismissing = false;

  bool _onScroll(ScrollNotification notification) {
    if (notification.depth != 0 || widget.onPullDown == null) return false;
    if (notification is ScrollStartNotification ||
        notification is ScrollEndNotification ||
        notification.metrics.pixels > notification.metrics.minScrollExtent) {
      _topOverscroll = 0;
    }
    if (!_dismissing &&
        dragOrder == null &&
        notification is OverscrollNotification &&
        notification.dragDetails != null &&
        notification.overscroll < 0 &&
        notification.metrics.pixels <= notification.metrics.minScrollExtent) {
      _topOverscroll -= notification.overscroll;
      if (_topOverscroll >= 54) {
        _dismissing = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) widget.onPullDown?.call();
        });
      }
    }
    return false;
  }

  ScrollPhysics? get _queuePhysics => widget.onPullDown == null
      ? null
      : const AlwaysScrollableScrollPhysics(parent: ClampingScrollPhysics());

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return StreamBuilder(
      stream: audio.queue,
      builder: (context, _) => StreamBuilder(
        stream: audio.mediaItem,
        builder: (context, _) {
          final start = audio.index + 1;
          final entries = [
            for (var i = start; i < audio.tracks.length; i++)
              audio.queueEntryAt(i),
          ];
          final history = audio.playbackHistory.take(20).toList();
          final historySection = ExpansionTile(
            title: Text(l10n.recentlyPlayed),
            children: [
              for (final track in history)
                ListTile(
                  title: Text(
                    track.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    track.artist,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
          );
          final current = audio.index >= 0 ? audio.tracks[audio.index] : null;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ListTile(
                title: Text(l10n.currentQueueTab),
                trailing: current == null || start >= audio.tracks.length
                    ? null
                    : OutlinedButton.icon(
                        icon: const Icon(Icons.tune),
                        label: Text(l10n.editMix),
                        onPressed: () => openMixEditor(
                          context,
                          audio,
                          audio.tracks,
                          audio.index,
                          library: library,
                          playlist: audio.activeMixList,
                        ),
                      ),
                subtitle: audio.shuffle ? Text(l10n.shuffleEnabled) : null,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Wrap(
                  alignment: WrapAlignment.end,
                  children: [
                    IconButton(
                      isSelected: audio.queueOrderLocked,
                      tooltip: audio.queueOrderLocked
                          ? l10n.unlockOrder
                          : l10n.lockOrder,
                      icon: const Icon(Icons.lock_open_outlined),
                      selectedIcon: const Icon(Icons.lock),
                      onPressed: () => setState(() {
                        audio.queueOrderLocked = !audio.queueOrderLocked;
                      }),
                    ),
                    StreamBuilder(
                      stream: audio.playbackState,
                      builder: (context, _) {
                        final looping =
                            audio.repeatMode == AudioServiceRepeatMode.all;
                        return IconButton(
                          isSelected: looping,
                          tooltip: looping
                              ? l10n.disableQueueRepeat
                              : l10n.repeatQueueForever,
                          icon: const Text('∞', style: TextStyle(fontSize: 26)),
                          selectedIcon: Text(
                            '∞',
                            style: TextStyle(
                              fontSize: 26,
                              color: Theme.of(context).colorScheme.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          onPressed: () => audio.setRepeatMode(
                            looping
                                ? AudioServiceRepeatMode.none
                                : AudioServiceRepeatMode.all,
                          ),
                        );
                      },
                    ),
                    IconButton(
                      tooltip: l10n.shuffleQueue,
                      icon: const Icon(Icons.shuffle_rounded),
                      onPressed: !audio.queueOrderLocked && entries.length > 1
                          ? audio.shufflePending
                          : null,
                    ),
                    IconButton(
                      tooltip: l10n.clearPending,
                      icon: const Icon(Icons.playlist_remove_rounded),
                      onPressed: entries.isNotEmpty ? audio.clearPending : null,
                    ),
                    if (onClose != null)
                      IconButton(
                        tooltip: l10n.closeQueue,
                        onPressed: onClose,
                        icon: const Icon(Icons.close),
                      ),
                  ],
                ),
              ),
              if (current != null)
                ListTile(
                  key: ValueKey('queue-track-${audio.index}'),
                  selected: true,
                  trailing: StreamBuilder(
                    stream: audio.playerStateStream,
                    initialData: audio.player.playerState,
                    builder: (_, state) => NowPlayingBars(
                      playing: state.data?.playing ?? audio.player.playing,
                    ),
                  ),
                  leading: library == null
                      ? const Icon(Icons.graphic_eq)
                      : Artwork(id: current.id, library: library!),
                  title: Text(
                    current.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    l10n.playingNowArtist(current.artist),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: Text(l10n.upNext),
              ),
              Expanded(
                child: NotificationListener<ScrollNotification>(
                  onNotification: _onScroll,
                  child: entries.isEmpty
                      ? ListView(
                          physics: _queuePhysics,
                          children: [
                            ListTile(title: Text(l10n.noPendingSongs)),
                            if (history.isNotEmpty) historySection,
                          ],
                        )
                      : ReorderableListView.builder(
                          key: const ValueKey('playback-queue'),
                          physics: _queuePhysics,
                          buildDefaultDragHandles: false,
                          footer: history.isEmpty ? null : historySection,
                          itemCount: entries.length,
                          onReorderStart: (_) => dragOrder = entries,
                          onReorderItem: (from, to) {
                            final order = dragOrder ?? entries;
                            dragOrder = null;
                            if (from < order.length && to < order.length) {
                              audio.movePendingRelative(
                                order[from],
                                order[to],
                                after: from < to,
                              );
                            }
                          },
                          itemBuilder: (context, i) {
                            final entry = entries[i];
                            final track = audio.tracks[start + i];
                            final options = [
                              if (!audio.queueOrderLocked) ...[
                                PopupMenuItem(
                                  value: _QueueAction.next,
                                  child: Text(l10n.moveNext),
                                ),
                                PopupMenuItem(
                                  value: _QueueAction.up,
                                  enabled: i > 0,
                                  child: Text(l10n.moveUp),
                                ),
                                PopupMenuItem(
                                  value: _QueueAction.down,
                                  enabled: i + 1 < entries.length,
                                  child: Text(l10n.moveDown),
                                ),
                              ],
                              PopupMenuItem(
                                value: _QueueAction.remove,
                                child: Text(l10n.removeFromQueue),
                              ),
                            ];
                            void choose(_QueueAction action) {
                              switch (action) {
                                case _QueueAction.next:
                                  audio.movePendingNext(entry);
                                case _QueueAction.up:
                                  audio.movePendingRelative(
                                    entry,
                                    entries[i - 1],
                                  );
                                case _QueueAction.down:
                                  audio.movePendingRelative(
                                    entry,
                                    entries[i + 1],
                                    after: true,
                                  );
                                case _QueueAction.remove:
                                  final undo = audio.removePending(entry);
                                  if (undo == null) return;
                                  showQueueUndo(
                                    context,
                                    l10n.songRemovedFromQueue,
                                    undo,
                                  );
                              }
                            }

                            return Dismissible(
                              key: ValueKey('queue-entry-$entry'),
                              direction: DismissDirection.endToStart,
                              resizeDuration: null,
                              onDismissed: (_) => choose(_QueueAction.remove),
                              background: ColoredBox(
                                color: Theme.of(context)
                                    .colorScheme
                                    .errorContainer,
                                child: Align(
                                  alignment: AlignmentDirectional.centerEnd,
                                  child: Padding(
                                    padding: const EdgeInsetsDirectional.only(
                                      end: 20,
                                    ),
                                    child: Icon(
                                      Icons.remove_circle_outline_rounded,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onErrorContainer,
                                    ),
                                  ),
                                ),
                              ),
                              child: TrackContextRegion(
                                open: (position) async {
                                  final action = await showTrackContextMenu(
                                    context,
                                    position,
                                    options,
                                  );
                                  if (context.mounted && action != null) {
                                    choose(action);
                                  }
                                },
                                child: ListTile(
                                  key: ValueKey('queue-track-${start + i}'),
                                  leading: library == null
                                      ? null
                                      : Artwork(
                                          id: track.id,
                                          library: library!,
                                        ),
                                  title: Text(
                                    track.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  subtitle: Text(
                                    track.artist,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  onTap: () => audio.playQueueEntry(entry),
                                  trailing: audio.queueOrderLocked
                                      ? null
                                      : ReorderableDragStartListener(
                                          index: i,
                                          child: Tooltip(
                                            message: l10n.dragToReorder,
                                            child: const SizedBox(
                                              width: 44,
                                              height: 48,
                                              child: Icon(Icons.drag_handle),
                                            ),
                                          ),
                                        ),
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

void toggleFavoriteWithUndo(
  BuildContext context,
  LibraryController library,
  String id,
) {
  final removing = library.favorites.contains(id);
  library.toggleFavorite(id);
  if (removing) {
    showQueueUndo(context, context.l10n.removedFromFavorites, () {
      if (!library.favorites.contains(id)) library.toggleFavorite(id);
    });
  }
}

void showQueueUndo(BuildContext context, String text, VoidCallback undo) {
  final messenger = ScaffoldMessenger.of(context);
  messenger.removeCurrentSnackBar();
  messenger.showSnackBar(
    SnackBar(
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 4),
      padding: const EdgeInsets.only(left: 12, right: 4),
      content: Row(
        children: [
          Expanded(child: Text(text, style: const TextStyle(fontSize: 13))),
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.inversePrimary,
              minimumSize: const Size(0, 36),
            ),
            onPressed: () {
              messenger.hideCurrentSnackBar();
              undo();
            },
            child: Text(context.l10n.undo),
          ),
        ],
      ),
    ),
  );
}
