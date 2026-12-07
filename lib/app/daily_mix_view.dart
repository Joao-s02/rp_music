import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../domain/daily_mix.dart';
import '../l10n/l10n.dart';
import '../playback/music_handler.dart';
import 'library_controller.dart';
import 'playback_queue.dart' show showQueueUndo;
import 'now_playing_bars.dart';
import 'music_app.dart' show Artwork;

enum MixCollageStyle {
  mosaic('Mosaico'),
  orbit('Órbita'),
  cutouts('Recortes'),
  fan('Abanico');

  const MixCollageStyle(this.label);
  final String label;

  String localizedLabel(AppLocalizations l10n) => switch (this) {
    MixCollageStyle.mosaic => l10n.collageMosaic,
    MixCollageStyle.orbit => l10n.collageOrbit,
    MixCollageStyle.cutouts => l10n.collageCutouts,
    MixCollageStyle.fan => l10n.collageFan,
  };

  static MixCollageStyle fromName(String name) =>
      values.where((style) => style.name == name).firstOrNull ?? mosaic;
}

class DailyMixView extends StatefulWidget {
  const DailyMixView({
    super.key,
    required this.library,
    required this.audio,
    required this.saveAsPlaylist,
  });

  final LibraryController library;
  final MusicHandler audio;
  final Future<void> Function(String, List<String>) saveAsPlaylist;

  @override
  State<DailyMixView> createState() => _DailyMixViewState();
}

class _DailyMixViewState extends State<DailyMixView>
    with WidgetsBindingObserver {
  Timer? _midnight;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _scheduleRefresh();
  }

  void _scheduleRefresh() {
    _midnight?.cancel();
    final now = DateTime.now();
    final next = DateTime(now.year, now.month, now.day + 1);
    _midnight = Timer(next.difference(now), () {
      setState(() {});
      _scheduleRefresh();
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    _scheduleRefresh();
    setState(() {});
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _midnight?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final library = widget.library;
    final now = DateTime.now();
    final day = DailyMix.dayFor(now);
    final previous = DailyMix.fromJson(library.dailyMix);
    if (library.loading || (library.scanning && previous?.day != day)) {
      return const Center(child: CircularProgressIndicator());
    }
    final stats = widget.audio.listeningStats;
    bool current() =>
        library.dailyMix?['day'] == day &&
        library.dailyMix?['algorithm'] == DailyMix.algorithm;
    final variation = library.dailyMix?['variation'] is int
        ? library.dailyMix!['variation'] as int
        : 0;
    DailyMix generate(int seed) => DailyMix.generate(
      day,
      library.tracks,
      {
        for (final entry in stats?.tracksFor(null) ?? [])
          entry.id: entry.track.count,
      },
      previous: previous,
      favorites: library.favorites,
      lessOften: library.lessOften,
      variation: seed,
      recentListens: {
        for (final entry
            in stats?.tracksFor([
                  for (var i = 0; i < 14; i++)
                    DateTime(now.year, now.month, now.day - i),
                ]) ??
                [])
          entry.id: entry.track.count,
      },
    );
    final mix = current() ? previous! : generate(0);
    void replace(DailyMix next, int seed) {
      unawaited(library.saveDailyMix({...next.toJson(), 'variation': seed}));
      if (mounted) setState(() {});
    }

    void regenerate() {
      final seed = variation + 1;
      final next = generate(seed);
      // Even a tiny library can get a different opening track.
      if (next.ids.length > 1 && next.ids.first == mix.ids.first) {
        next.ids.add(next.ids.removeAt(0));
      }
      replace(next, seed);
    }

    void downrank(String id) {
      if (!library.lessOften.add(id)) return;
      regenerate();
      final updated = library.dailyMix;
      showQueueUndo(context, l10n.appearLessInMix, () {
        library.lessOften.remove(id);
        if (identical(updated, library.dailyMix)) {
          replace(mix, variation);
        } else {
          unawaited(library.persist());
        }
      });
    }

    final tracks = [for (final id in mix.ids) ?library.trackById(id)];
    if (mix.ids.isNotEmpty && mix != previous) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !current()) {
          unawaited(library.saveDailyMix(mix.toJson()));
        }
      });
    }
    if (tracks.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                mix.ids.isEmpty
                    ? l10n.dailyMixAddSongs
                    : l10n.dailyMixUnavailable,
                textAlign: TextAlign.center,
              ),
              if (library.tracks.isNotEmpty)
                TextButton.icon(
                  onPressed: library.scanning ? null : regenerate,
                  icon: const Icon(Icons.refresh),
                  label: Text(l10n.regenerateMix),
                ),
            ],
          ),
        ),
      );
    }

    final artists = tracks
        .map((t) => t.artist)
        .where((name) => name.isNotEmpty && name != 'Artista desconocido')
        .toSet()
        .take(2)
        .join(l10n.joinAnd);
    final hasFavorites = tracks.any((t) => library.favorites.contains(t.id));
    final description = artists.isEmpty
        ? (hasFavorites
              ? l10n.dailyMixFavsOnly
              : l10n.dailyMixSelectionToday)
        : hasFavorites
        ? l10n.dailyMixFavsAndArtists(artists)
        : l10n.dailyMixTodayWithArtists(artists);
    final selectedStyle = MixCollageStyle.fromName(library.mixCollage);
    final style = library.rotateMixCollage
        ? MixCollageStyle.values[(day + selectedStyle.index) %
              MixCollageStyle.values.length]
        : selectedStyle;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final audio = widget.audio;
    void play(int index, {bool shuffle = false}) {
      unawaited(audio.select(tracks, index, shuffleSelection: shuffle));
    }

    return StreamBuilder(
      stream: audio.mediaItem.map((item) => item?.id).distinct(),
      initialData: audio.mediaItem.value?.id,
      builder: (context, item) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 660),
          child: ListView(
            key: PageStorageKey(day),
            padding: EdgeInsets.fromLTRB(
              20,
              8,
              20,
              28 + MediaQuery.paddingOf(context).bottom,
            ),
            children: [
              Text(
                mix.title == 'Redescubre tu biblioteca'
                    ? mix.title
                    : l10n.todayYourMixIs(mix.title),
                style: theme.textTheme.headlineMedium,
              ),
              const SizedBox(height: 4),
              Text(
                l10n.mixSongsAndDescription(tracks.length, description),
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: MixCollage(
                    style: style,
                    count: math.min(5, tracks.length),
                    tile: (context, index) {
                      final track = tracks[index];
                      final selected = item.data == track.id;
                      return Tooltip(
                        message: l10n.playTrackTitle(track.title),
                        child: Material(
                          color: theme.colorScheme.surfaceContainerHigh,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Artwork(
                                id: track.id,
                                library: library,
                                size: double.infinity,
                              ),
                              if (selected)
                                ColoredBox(
                                  color: colors.scrim.withValues(alpha: .38),
                                  child: Center(
                                    child: CircleAvatar(
                                      radius: 14,
                                      backgroundColor: colors.primaryContainer,
                                      foregroundColor:
                                          colors.onPrimaryContainer,
                                      child: TrackPlaybackBars(
                                        audio: audio,
                                        animate: library.animateTabChanges,
                                        size: 18,
                                      ),
                                    ),
                                  ),
                                ),
                              Material(
                                type: MaterialType.transparency,
                                child: InkWell(onTap: () => play(index)),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 10,
                runSpacing: 8,
                children: [
                  IconButton.filled(
                    tooltip: l10n.playMix,
                    onPressed: () => play(0),
                    icon: const Icon(Icons.play_arrow_rounded),
                  ),
                  IconButton.filledTonal(
                    tooltip: l10n.playMixShuffle,
                    onPressed: tracks.length < 2
                        ? null
                        : () => play(
                            math.Random().nextInt(tracks.length),
                            shuffle: true,
                          ),
                    icon: const Icon(Icons.shuffle_rounded),
                  ),
                  IconButton.outlined(
                    tooltip: l10n.regenerateMix,
                    onPressed: library.scanning ? null : regenerate,
                    icon: const Icon(Icons.refresh_rounded),
                  ),
                  if (library.lessOften.isNotEmpty)
                    IconButton.outlined(
                      tooltip: l10n.mixPreferences,
                      icon: const Icon(Icons.tune_rounded),
                      onPressed: () async {
                        final reset = await showDialog<bool>(
                          context: context,
                          builder: (dialog) => AlertDialog(
                            title: Text(l10n.mixPreferences),
                            content: Text(
                              l10n.mixResetDislikedPrompt(
                                library.lessOften.length,
                              ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(dialog, false),
                                child: Text(l10n.cancel),
                              ),
                              TextButton(
                                onPressed: () => Navigator.pop(dialog, true),
                                child: Text(l10n.resetAction),
                              ),
                            ],
                          ),
                        );
                        if (reset == true && mounted) {
                          library.lessOften.clear();
                          regenerate();
                        }
                      },
                    ),
                  IconButton.outlined(
                    tooltip: l10n.saveAsPlaylist,
                    onPressed: () {
                      final months = [
                        l10n.monthJanShort,
                        l10n.monthFebShort,
                        l10n.monthMarShort,
                        l10n.monthAprShort,
                        l10n.monthMayShort,
                        l10n.monthJunShort,
                        l10n.monthJulShort,
                        l10n.monthAugShort,
                        l10n.monthSepShort,
                        l10n.monthOctShort,
                        l10n.monthNovShort,
                        l10n.monthDecShort,
                      ];
                      widget.saveAsPlaylist(
                        '${mix.title} · ${now.day} ${months[now.month - 1]}',
                        tracks.map((track) => track.id).toList(),
                      );
                    },
                    icon: const Icon(Icons.playlist_add_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                l10n.holdSongForRecommendations,
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: 8),
              for (final (index, track) in tracks.indexed)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Material(
                    type: MaterialType.transparency,
                    child: ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      selected: item.data == track.id,
                      selectedTileColor: colors.primaryContainer,
                      selectedColor: colors.onPrimaryContainer,
                      leading: Artwork(id: track.id, library: library),
                      title: Text(
                        track.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight: item.data == track.id
                              ? FontWeight.w700
                              : null,
                        ),
                      ),
                      subtitle: Text(
                        track.artist,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: item.data == track.id
                          ? TrackPlaybackBars(
                              audio: audio,
                              animate: library.animateTabChanges,
                            )
                          : null,
                      onLongPress: () => showModalBottomSheet<void>(
                        context: context,
                        showDragHandle: true,
                        builder: (sheet) => SafeArea(
                          child: ListTile(
                            leading: const Icon(Icons.thumb_down_outlined),
                            title: Text(l10n.notInterested),
                            subtitle: Text(l10n.notInterestedSubtitle),
                            onTap: () {
                              Navigator.pop(sheet);
                              downrank(track.id);
                            },
                          ),
                        ),
                      ),
                      onTap: () => play(index),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class MixCollage extends StatelessWidget {
  const MixCollage({
    super.key,
    required this.style,
    required this.count,
    required this.tile,
  });

  final MixCollageStyle style;
  final int count;
  final Widget Function(BuildContext, int) tile;

  @override
  Widget build(BuildContext context) {
    final slots = switch (style) {
      MixCollageStyle.mosaic => const [
        Rect.fromLTWH(.02, .08, .57, .84),
        Rect.fromLTWH(.62, .02, .17, .46),
        Rect.fromLTWH(.81, .02, .17, .46),
        Rect.fromLTWH(.62, .52, .17, .46),
        Rect.fromLTWH(.81, .52, .17, .46),
      ],
      MixCollageStyle.orbit => const [
        Rect.fromLTWH(.32, .15, .36, .70),
        Rect.fromLTWH(.07, .03, .21, .41),
        Rect.fromLTWH(.72, .03, .21, .41),
        Rect.fromLTWH(.09, .57, .21, .41),
        Rect.fromLTWH(.70, .57, .21, .41),
      ],
      MixCollageStyle.cutouts => const [
        Rect.fromLTWH(.04, .12, .40, .77),
        Rect.fromLTWH(.50, .04, .23, .43),
        Rect.fromLTWH(.76, .06, .20, .40),
        Rect.fromLTWH(.47, .54, .24, .44),
        Rect.fromLTWH(.73, .52, .23, .44),
      ],
      MixCollageStyle.fan => const [
        Rect.fromLTWH(.12, .17, .33, .65),
        Rect.fromLTWH(.34, .08, .32, .64),
        Rect.fromLTWH(.56, .17, .31, .65),
        Rect.fromLTWH(.21, .58, .23, .38),
        Rect.fromLTWH(.56, .59, .23, .38),
      ],
    };

    return AspectRatio(
      aspectRatio: 1.65,
      child: LayoutBuilder(
        builder: (context, box) {
          return Stack(
            children: [
              for (var i = 0; i < count; i++)
                Positioned.fromRect(
                  rect: count == 1
                      ? Rect.fromCenter(
                          center: Offset(box.maxWidth / 2, box.maxHeight / 2),
                          width: box.maxHeight * .94,
                          height: box.maxHeight * .94,
                        )
                      : Rect.fromLTWH(
                          slots[i].left * box.maxWidth,
                          slots[i].top * box.maxHeight,
                          slots[i].width * box.maxWidth,
                          slots[i].height * box.maxHeight,
                        ),
                  child: Transform.rotate(
                    angle: style == MixCollageStyle.fan
                        ? const [-.20, 0.0, .19, -.10, .10][i]
                        : 0,
                    child: switch (style) {
                      MixCollageStyle.orbit => ClipOval(
                        child: tile(context, i),
                      ),
                      MixCollageStyle.cutouts => ClipPath(
                        clipper: _Cutout(i),
                        child: tile(context, i),
                      ),
                      _ => ClipRRect(
                        borderRadius: BorderRadius.circular(
                          box.maxWidth * .035,
                        ),
                        child: tile(context, i),
                      ),
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _Cutout extends CustomClipper<Path> {
  const _Cutout(this.index);
  final int index;

  @override
  Path getClip(Size size) {
    final path = Path();
    for (var step = 0; step < 100; step++) {
      final angle = math.pi * 2 * step / 100;
      final radius = .44 + .055 * math.cos(angle * (index.isEven ? 5 : 4));
      final x = size.width * (.5 + radius * math.cos(angle));
      final y = size.height * (.5 + radius * math.sin(angle));
      if (step == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    return path..close();
  }

  @override
  bool shouldReclip(_Cutout oldClipper) => oldClipper.index != index;
}

Future<void> chooseMixCollage(
  BuildContext context,
  LibraryController library,
) async {
  final l10n = context.l10n;
  final selected = MixCollageStyle.fromName(library.mixCollage);
  final choice = await showModalBottomSheet<MixCollageStyle>(
    context: context,
    showDragHandle: true,
    builder: (context) {
      final colors = Theme.of(context).colorScheme;
      return SafeArea(
        top: false,
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                l10n.collageStyle,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            for (final style in MixCollageStyle.values)
              Card(
                child: ListTile(
                  selected: selected == style,
                  leading: SizedBox(
                    width: 76,
                    child: MixCollage(
                      style: style,
                      count: 5,
                      tile: (_, index) => ColoredBox(
                        color: [
                          colors.primary,
                          colors.tertiary,
                          colors.secondary,
                          colors.primaryContainer,
                          colors.tertiaryContainer,
                        ][index],
                      ),
                    ),
                  ),
                  title: Text(style.localizedLabel(l10n)),
                  trailing: selected == style
                      ? const Icon(Icons.check_rounded)
                      : null,
                  onTap: () => Navigator.pop(context, style),
                ),
              ),
          ],
        ),
      );
    },
  );
  if (choice != null && context.mounted) {
    await library.setMixCollage(choice.name);
  }
}
