import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../domain/track.dart';
import '../playback/listening_stats.dart';
import '../playback/music_handler.dart';
import 'library_controller.dart';
import 'settings_section.dart';

enum _Period { week, month, all }

class StatisticsView extends StatefulWidget {
  const StatisticsView({
    super.key,
    required this.stats,
    required this.library,
    required this.audio,
  });

  final ListeningStats? stats;
  final LibraryController library;
  final MusicHandler audio;

  @override
  State<StatisticsView> createState() => _StatisticsViewState();
}

class _StatisticsViewState extends State<StatisticsView> {
  _Period _period = _Period.week;

  @override
  Widget build(BuildContext context) {
    final data = widget.stats;
    final library = widget.library;
    final audio = widget.audio;
    if (data == null) {
      return const Center(child: Text('Todavía no hay escuchas registradas.'));
    }
    return ListenableBuilder(
      listenable: data,
      builder: (context, _) {
        final now = DateTime.now();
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
        final artists = <String, ({String name, int count})>{};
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
            SettingsSection(
              title: 'Tu actividad',
              children: [
                SettingsChoice<_Period>(
                  icon: Icons.date_range_outlined,
                  title: 'Periodo',
                  value: _period,
                  options: const {
                    _Period.week: 'Últimos 7 días',
                    _Period.month: 'Últimos 30 días',
                    _Period.all: 'Todo el historial',
                  },
                  onChanged: (period) => setState(() => _period = period),
                ),
                ListTile(
                  leading: const SettingsIcon(Icons.headphones_outlined),
                  title: Text('$total escuchas'),
                  subtitle: Text('${tracks.length} canciones diferentes'),
                ),
              ],
            ),
            SettingsSection(
              title: days == null ? 'Actividad por mes' : 'Actividad diaria',
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      if (activity.isEmpty)
                        const Text('Todavía no hay actividad registrada.'),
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
                                    semanticsLabel:
                                        'Escuchas de ${bucket.label}',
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
            SettingsSection(
              title: 'Top 10 de canciones',
              children: [
                if (days != null && total > rankedTotal)
                  const ListTile(
                    subtitle: Text(
                      'Las escuchas antiguas sin detalle diario aparecen en el ranking de Todo el historial.',
                    ),
                  ),
                if (tracks.isEmpty)
                  const ListTile(
                    title: Text('Todavía no hay escuchas registradas'),
                    subtitle: Text(
                      'Una canción cuenta al escuchar más de 30 segundos.',
                    ),
                  ),
                for (final (rank, item) in tracks.take(10).indexed)
                  ListTile(
                    leading: CircleAvatar(child: Text('${rank + 1}')),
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
              title: 'Top 10 de artistas',
              children: [
                if (topArtists.isEmpty)
                  const ListTile(
                    title: Text('Todavía no hay artistas en este periodo.'),
                  ),
                for (final (rank, artist) in topArtists.take(10).indexed)
                  ListTile(
                    leading: CircleAvatar(child: Text('${rank + 1}')),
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
