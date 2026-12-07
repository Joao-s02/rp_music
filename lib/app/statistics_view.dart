import 'rewind_view.dart';

import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../artists/artist_portraits.dart';
import '../domain/track.dart';
import '../l10n/l10n.dart';
import '../playback/listening_stats.dart';
import '../playback/music_handler.dart';
import 'library_controller.dart';
import 'music_app.dart' show Artwork;
import 'settings_section.dart';
import 'profile_view.dart';

enum _Period { week, month, all }

String _streakDays(AppLocalizations l10n, int days) =>
    days == 1 ? l10n.streakOneDay : l10n.streakManyDays(days);

class StatisticsView extends StatefulWidget {
  const StatisticsView({
    super.key,
    required this.stats,
    required this.library,
    required this.audio,
    this.onEditProfile,
  });

  final ListeningStats? stats;
  final LibraryController library;
  final MusicHandler audio;
  final VoidCallback? onEditProfile;

  @override
  State<StatisticsView> createState() => _StatisticsViewState();
}

class _StatisticsViewState extends State<StatisticsView> {
  _Period _period = _Period.week;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final data = widget.stats;
    final library = widget.library;
    final audio = widget.audio;
    if (data == null) {
      return Center(child: Text(l10n.noListensYet));
    }
    return ListenableBuilder(
      listenable: data,
      builder: (context, _) {
        final now = DateTime.now();
        final streaks = data.streaks(now);
        final length = _period == _Period.week ? 7 : 30;
        final days = _period == _Period.all
            ? null
            : [
                for (var offset = length - 1; offset >= 0; offset--)
                  DateTime(now.year, now.month, now.day - offset),
              ];
        final activity = days == null
            ? data.monthlyActivity
            : [
                for (final day in days)
                  (label: '${day.day}/${day.month}', count: data.countOn(day)),
              ];
        final total = activity.fold(0, (sum, bucket) => sum + bucket.count);
        final peak = activity.fold(
          1,
          (max, bucket) => math.max(max, bucket.count),
        );
        final tracks = data.tracksFor(days)
          ..sort((a, b) {
            final count = b.track.count.compareTo(a.track.count);
            return count != 0 ? count : a.track.title.compareTo(b.track.title);
          });
        final rankedTotal = tracks.fold(
          0,
          (sum, item) => sum + item.track.count,
        );
        final artists =
            <String, ({String name, int count, String trackTitle})>{};
        for (final item in tracks) {
          final tags = Track(
            id: item.id,
            title: item.track.title,
            artist: item.track.artist,
            folder: '.',
          );
          for (final name in tags.artists) {
            final key = Track.artistKey(name);
            final previous = artists[key];
            artists[key] = (
              name: previous?.name ?? name,
              trackTitle: previous?.trackTitle ?? item.track.title,
              count: (previous?.count ?? 0) + item.track.count,
            );
          }
        }
        final topArtists = artists.values.toList()
          ..sort((a, b) {
            final count = b.count.compareTo(a.count);
            return count != 0 ? count : a.name.compareTo(b.name);
          });
        final colors = Theme.of(context).colorScheme;
        return SettingsList(
          children: [
            Card(
              margin: const EdgeInsets.only(bottom: 16),
              color: colors.primaryContainer,
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: ProfileAvatar(photo: library.profilePhoto, radius: 24),
                title: Text(
                  library.profileName.isEmpty
                      ? l10n.statsWelcome
                      : l10n.statsWelcomeUser(library.profileName),
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(color: colors.onPrimaryContainer),
                ),
                trailing: widget.onEditProfile == null
                    ? null
                    : IconButton(
                        tooltip: l10n.editProfile,
                        color: colors.onPrimaryContainer,
                        icon: const Icon(Icons.edit_outlined),
                        onPressed: widget.onEditProfile,
                      ),
                onTap: widget.onEditProfile,
              ),
            ),
            SettingsSection(
              title: l10n.playbackTimeSection,
              children: [
                for (final (label, start, icon) in [
                  (
                    l10n.today,
                    DateTime(now.year, now.month, now.day),
                    Icons.today_outlined,
                  ),
                  (
                    l10n.thisWeek,
                    DateTime(now.year, now.month, now.day - now.weekday + 1),
                    Icons.date_range_outlined,
                  ),
                  (
                    l10n.thisMonth,
                    DateTime(now.year, now.month),
                    Icons.calendar_month_outlined,
                  ),
                ])
                  ListTile(
                    leading: SettingsIcon(icon),
                    title: Text(label),
                    trailing: Text(
                      _formatPlayback(l10n, data.playbackBetween(start, now)),
                    ),
                  ),
              ],
            ),
            SettingsSection(
              title: l10n.yourActivitySection,
              children: [
                SettingsChoice<_Period>(
                  icon: Icons.date_range_outlined,
                  title: l10n.period,
                  value: _period,
                  options: {
                    _Period.week: l10n.last7Days,
                    _Period.month: l10n.last30Days,
                    _Period.all: l10n.allHistory,
                  },
                  onChanged: (period) => setState(() => _period = period),
                ),
                ListTile(
                  leading: const SettingsIcon(Icons.headphones_outlined),
                  title: Text(l10n.listensCount(total)),
                  subtitle: Text(l10n.differentSongsCount(tracks.length)),
                ),
                ListTile(
                  leading: const SettingsIcon(
                    Icons.local_fire_department_outlined,
                  ),
                  title: Text(l10n.currentStreak),
                  trailing: Text(_streakDays(l10n, streaks.current)),
                ),
                ListTile(
                  leading: const SettingsIcon(Icons.emoji_events_outlined),
                  title: Text(l10n.longestStreak),
                  trailing: Text(_streakDays(l10n, streaks.longest)),
                ),
              ],
            ),
            SettingsSection(
              title: days == null ? l10n.monthlyActivity : l10n.dailyActivity,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      if (activity.isEmpty) Text(l10n.noActivityYet),
                      for (final bucket in activity)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 5),
                          child: Row(
                            children: [
                              SizedBox(width: 68, child: Text(bucket.label)),
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(6),
                                  child: LinearProgressIndicator(
                                    value: bucket.count / peak,
                                    minHeight: 10,
                                    semanticsLabel: l10n.listensForBucket(
                                      bucket.label,
                                    ),
                                    semanticsValue: '${bucket.count}',
                                    backgroundColor:
                                        colors.surfaceContainerHighest,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text('${bucket.count}'),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            _ListeningHabits(data: data, days: days),
            RewindHistory(stats: data, library: library, now: now),
            SettingsSection(
              title: l10n.top5Songs,
              children: [
                if (days != null && total > rankedTotal)
                  ListTile(subtitle: Text(l10n.oldListensHistoryNote)),
                if (tracks.isEmpty)
                  ListTile(
                    title: Text(l10n.noListensRecorded),
                    subtitle: Text(l10n.songCountThresholdNote),
                  ),
                for (final (rank, item) in tracks.take(5).indexed)
                  ListTile(
                    leading: _RankImage(
                      rank: rank + 1,
                      child: Artwork(id: item.id, library: library, size: 48),
                    ),
                    title: Text(
                      library.trackById(item.id)?.title ?? item.track.title,
                    ),
                    subtitle: Text(
                      library.trackById(item.id)?.artist ?? item.track.artist,
                    ),
                    trailing: Text('${item.track.count}'),
                    onTap: library.trackById(item.id) == null
                        ? null
                        : () {
                            final tracks = library.ordered(library.tracks);
                            final index = tracks.indexWhere(
                              (track) => track.id == item.id,
                            );
                            audio.select(tracks, index);
                          },
                  ),
              ],
            ),
            SettingsSection(
              title: l10n.top5Artists,
              children: [
                if (topArtists.isEmpty)
                  ListTile(title: Text(l10n.noArtistsInPeriod)),
                for (final (rank, artist) in topArtists.take(5).indexed)
                  ListTile(
                    leading: _RankImage(
                      rank: rank + 1,
                      child: library.artistPhotosEnabled
                          ? ArtistPhoto(
                              artist: artist.name,
                              portraits: library.portraits,
                              trackTitle: artist.trackTitle,
                            )
                          : const CircleAvatar(
                              radius: 24,
                              child: Icon(Icons.person_outline),
                            ),
                    ),
                    title: Text(artist.name),
                    trailing: Text('${artist.count}'),
                  ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _RankImage extends StatelessWidget {
  const _RankImage({required this.rank, required this.child});

  final int rank;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 26,
          child: Text(
            '$rank',
            textAlign: TextAlign.center,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: 6),
        child,
      ],
    );
  }
}

String _formatPlayback(AppLocalizations l10n, Duration duration) {
  if (duration.inHours > 0) {
    return l10n.durationHoursMinutes(
      duration.inHours,
      duration.inMinutes % 60,
    );
  }
  if (duration.inMinutes > 0) {
    return l10n.durationMinutesSeconds(
      duration.inMinutes,
      duration.inSeconds % 60,
    );
  }
  return l10n.durationSeconds(duration.inSeconds);
}

class _ListeningHabits extends StatelessWidget {
  const _ListeningHabits({required this.data, required this.days});

  final ListeningStats data;
  final List<DateTime>? days;

  String _date(DateTime day) => '${day.day}/${day.month}/${day.year}';

  String _time(AppLocalizations l10n, int ms) =>
      _formatPlayback(l10n, Duration(milliseconds: ms));

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final shortDays = [
      l10n.weekdayMonShort,
      l10n.weekdayTueShort,
      l10n.weekdayWedShort,
      l10n.weekdayThuShort,
      l10n.weekdayFriShort,
      l10n.weekdaySatShort,
      l10n.weekdaySunShort,
    ];
    final weekdayNames = [
      l10n.weekdayMon,
      l10n.weekdayTue,
      l10n.weekdayWed,
      l10n.weekdayThu,
      l10n.weekdayFri,
      l10n.weekdaySat,
      l10n.weekdaySun,
    ];
    final habits = data.habitsFor(days);
    final peak = habits.weekdays.reduce(math.max);
    final favorite = habits.weekdays.indexOf(peak);
    final colors = Theme.of(context).colorScheme;
    return SettingsSection(
      title: l10n.listeningHabits,
      children: [
        if (peak == 0)
          ListTile(title: Text(l10n.noListeningTimeYet))
        else ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 16, 12, 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (final (index, ms) in habits.weekdays.indexed)
                  Expanded(
                    child: Tooltip(
                      message: '${weekdayNames[index]} · ${_time(l10n, ms)}',
                      child: Semantics(
                        label: '${weekdayNames[index]}, ${_time(l10n, ms)}',
                        excludeSemantics: true,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 3),
                          child: Column(
                            children: [
                              SizedBox(
                                height: 84,
                                child: Align(
                                  alignment: Alignment.bottomCenter,
                                  child: Container(
                                    height: math.max(3.0, 84 * ms / peak),
                                    decoration: BoxDecoration(
                                      color: ms == 0
                                          ? colors.outlineVariant
                                          : ms == peak
                                          ? colors.primary
                                          : colors.secondary,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              FittedBox(child: Text(shortDays[index])),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          ListTile(
            leading: const SettingsIcon(Icons.calendar_today_outlined),
            title: Text(l10n.favoriteDay),
            subtitle: Text(weekdayNames[favorite]),
          ),
          if (habits.peakDay case final day?)
            ListTile(
              leading: const SettingsIcon(Icons.bolt_outlined),
              title: Text(l10n.mostIntenseDay),
              subtitle: Text('${_date(day)} · ${_time(l10n, habits.peakMs)}'),
            ),
          ListTile(
            leading: const SettingsIcon(Icons.schedule_outlined),
            title: Text(l10n.averagePerListeningDay),
            subtitle: Text(_time(l10n, habits.averageMs)),
          ),
        ],
        if (habits.replay case final replay?)
          ListTile(
            leading: const SettingsIcon(Icons.repeat_rounded),
            title: Text(replay.title),
            subtitle: Text(
              'Tu canción más repetida en un día · ${replay.count} escuchas el ${_date(replay.day)}',
            ),
          ),
      ],
    );
  }
}
