import 'dart:async';

import 'package:flutter/foundation.dart';

import '../data/local_store.dart';
import '../domain/track.dart';

typedef TrackListen = ({String title, String artist, int count});

class ListeningStats extends ChangeNotifier {
  ListeningStats(this.store);

  final LocalStore store;
  final _tracks = <String, TrackListen>{};
  final _days = <String, int>{};

  final _dailyTracks = <String, Map<String, int>>{};

  static String _dayKey(DateTime day) => '${day.year}-${day.month}-${day.day}';

  List<({String id, TrackListen track})> tracksFor(List<DateTime>? days) {
    if (days == null) {
      return [
        for (final entry in _tracks.entries)
          (id: entry.key, track: entry.value),
      ];
    }
    final counts = <String, int>{};
    for (final day in days) {
      for (final entry
          in (_dailyTracks[_dayKey(day)] ?? const <String, int>{}).entries) {
        counts.update(
          entry.key,
          (count) => count + entry.value,
          ifAbsent: () => entry.value,
        );
      }
    }
    return [
      for (final entry in counts.entries)
        if (_tracks[entry.key] case final metadata?)
          (
            id: entry.key,
            track: (
              title: metadata.title,
              artist: metadata.artist,
              count: entry.value,
            ),
          ),
    ];
  }

  int countOn(DateTime day) => _days[_dayKey(day)] ?? 0;

  List<({String label, int count})> get monthlyActivity {
    final counts = <DateTime, int>{};
    for (final entry in _days.entries) {
      final parts = entry.key.split('-').map(int.tryParse).toList();
      if (parts.length != 3 || parts.any((part) => part == null)) continue;
      final month = DateTime(parts[0]!, parts[1]!);
      counts.update(
        month,
        (count) => count + entry.value,
        ifAbsent: () => entry.value,
      );
    }
    final months = counts.keys.toList()..sort();
    return [
      for (final month in months)
        (label: '${month.month}/${month.year}', count: counts[month]!),
    ];
  }

  Future<void> load() async {
    try {
      final saved = await store.load();
      if (saved['tracks'] case final Map tracks) {
        for (final entry in tracks.entries) {
          if (entry
              case MapEntry(
                key: final String id,
                value: {
                  'title': final String title,
                  'artist': final String artist,
                  'count': final int count,
                },
              )
              when count > 0) {
            _tracks[id] = (title: title, artist: artist, count: count);
          }
        }
      }
      if (saved['days'] case final Map days) {
        for (final entry in days.entries) {
          if (entry case MapEntry(key: final String day, value: final int count)
              when count > 0) {
            _days[day] = count;
          }
        }
      }
      if (saved['dailyTracks'] case final Map dailyTracks) {
        for (final entry in dailyTracks.entries) {
          if (entry case MapEntry(
            key: final String day,
            value: final Map tracks,
          )) {
            _dailyTracks[day] = {
              for (final entry in tracks.entries)
                if (entry
                    case MapEntry(key: final String id, value: final int count)
                    when count > 0 && _tracks.containsKey(id))
                  id: count,
            };
          }
        }
      }
    } on Exception {
      // Listening statistics never prevent playback at startup.
    }
  }

  void record(Track track, DateTime time) {
    _tracks[track.id] = (
      title: track.title,
      artist: track.artist,
      count: (_tracks[track.id]?.count ?? 0) + 1,
    );
    final day = _dayKey(time.toLocal());
    _days[day] = (_days[day] ?? 0) + 1;
    _dailyTracks
        .putIfAbsent(day, () => {})
        .update(track.id, (count) => count + 1, ifAbsent: () => 1);
    unawaited(
      store
          .save({
            'tracks': _tracks.map(
              (id, track) => MapEntry(id, {
                'title': track.title,
                'artist': track.artist,
                'count': track.count,
              }),
            ),
            'days': Map<String, int>.of(_days),
            'dailyTracks': _dailyTracks.map(
              (day, tracks) => MapEntry(day, Map<String, int>.of(tracks)),
            ),
          })
          .catchError((Object _) {}),
    );
    notifyListeners();
  }
}

class ListeningProgress {
  Duration? _position;
  Duration _sampleTime = Duration.zero;
  Duration _listened = Duration.zero;
  bool _counted = false;

  void breakSegment() => _position = null;

  void reset() {
    breakSegment();
    _listened = Duration.zero;
    _counted = false;
  }

  /// Returns true once per playback, after more than 30 seconds of audio.
  bool sample(Duration position, Duration clock) {
    if (_counted) return false;
    final previous = _position;
    final elapsed = clock - _sampleTime;
    _position = position;
    _sampleTime = clock;
    if (previous == null) return false;
    final delta = position - previous;
    if (delta <= Duration.zero ||
        delta > elapsed + const Duration(milliseconds: 250)) {
      return false;
    }
    _listened += delta;
    _counted = _listened > const Duration(seconds: 30);
    return _counted;
  }
}
