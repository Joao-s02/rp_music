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
  final _playbackMs = <String, int>{};
  Timer? _playbackCheckpoint;
  List<VoidCallback>? _duringRestore;

  ({int current, int longest}) streaks(DateTime now) {
    now = now.toLocal();
    final today = DateTime.utc(now.year, now.month, now.day);
    final days =
        {
              for (final entry in _days.entries)
                if (entry.value > 0) entry.key,
              for (final entry in _playbackMs.entries)
                if (entry.value > 0) entry.key,
            }
            .map(_parseDay)
            .whereType<DateTime>()
            .where((day) => !day.isAfter(today))
            .toList()
          ..sort();
    var run = 0;
    var longest = 0;
    DateTime? previous;
    for (final day in days) {
      run = previous != null && day.difference(previous).inDays == 1
          ? run + 1
          : 1;
      if (run > longest) longest = run;
      previous = day;
    }
    final current = previous != null && today.difference(previous).inDays <= 1
        ? run
        : 0;
    return (current: current, longest: longest);
  }

  static DateTime? _parseDay(String key) {
    final parts = key.split('-').map(int.tryParse).toList();
    if (parts.length != 3 || parts.any((part) => part == null)) return null;
    final day = DateTime.utc(parts[0]!, parts[1]!, parts[2]!);
    return _dayKey(day) == key ? day : null;
  }

  Duration playbackBetween(DateTime start, DateTime through) {
    var total = 0;
    for (
      var day = start;
      !day.isAfter(through);
      day = DateTime(day.year, day.month, day.day + 1)
    ) {
      total += _playbackMs[_dayKey(day)] ?? 0;
    }
    return Duration(milliseconds: total);
  }

  void recordPlayback(Duration elapsed, DateTime end) {
    if (elapsed.inMilliseconds <= 0) return;
    if (_duringRestore case final events?) {
      events.add(() => recordPlayback(elapsed, end));
      return;
    }
    end = end.toLocal();
    var start = end.subtract(elapsed);
    while (start.isBefore(end)) {
      final midnight = DateTime(start.year, start.month, start.day + 1);
      final boundary = midnight.isBefore(end) ? midnight : end;
      _playbackMs.update(
        _dayKey(start),
        (value) => value + boundary.difference(start).inMilliseconds,
        ifAbsent: () => boundary.difference(start).inMilliseconds,
      );
      start = boundary;
    }
    _playbackCheckpoint ??= Timer(const Duration(seconds: 5), () {
      unawaited(flushPlayback());
    });
  }

  Future<void> flushPlayback() async {
    if (_playbackCheckpoint == null || _duringRestore != null) return;
    _playbackCheckpoint?.cancel();
    _playbackCheckpoint = null;
    notifyListeners();
    await _save();
  }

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

  ({
    List<int> weekdays,
    DateTime? peakDay,
    int peakMs,
    int averageMs,
    ({String title, DateTime day, int count})? replay,
  })
  habitsFor(List<DateTime>? days) {
    final selected = days?.map(_dayKey).toSet();
    final keys = {
      ..._playbackMs.keys,
      ..._dailyTracks.keys,
    }.where((key) => selected == null || selected.contains(key));
    final weekdays = List.filled(7, 0);
    DateTime? peakDay;
    var peakMs = 0;
    var totalMs = 0;
    var activeDays = 0;
    ({String title, DateTime day, int count})? replay;
    for (final key in keys) {
      final day = _parseDay(key);
      if (day == null) continue;
      final ms = _playbackMs[key] ?? 0;
      if (ms > 0) {
        weekdays[day.weekday - 1] += ms;
        totalMs += ms;
        activeDays++;
        if (ms > peakMs || (ms == peakMs && day.isAfter(peakDay!))) {
          peakDay = day;
          peakMs = ms;
        }
      }
      for (final entry
          in (_dailyTracks[key] ?? const <String, int>{}).entries) {
        final track = _tracks[entry.key];
        if (track == null || entry.value < 2) continue;
        if (replay == null ||
            entry.value > replay.count ||
            (entry.value == replay.count && day.isAfter(replay.day))) {
          replay = (title: track.title, day: day, count: entry.value);
        }
      }
    }
    return (
      weekdays: weekdays,
      peakDay: peakDay,
      peakMs: peakMs,
      averageMs: activeDays == 0 ? 0 : totalMs ~/ activeDays,
      replay: replay,
    );
  }

  List<DateTime> get rewindDays {
    final start = DateTime.utc(2026, 12);
    return {..._days.keys, ..._dailyTracks.keys, ..._playbackMs.keys}
        .map(_parseDay)
        .whereType<DateTime>()
        .where((day) => !day.isBefore(start))
        .toList()
      ..sort();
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
      _readSnapshot(await store.load());
    } on Exception {
      // Listening statistics never prevent playback at startup.
    }
  }

  void _readSnapshot(Map<String, dynamic> saved) {
    _tracks.clear();
    _days.clear();
    _playbackMs.clear();
    _dailyTracks.clear();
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
    if (saved['playbackMs'] case final Map durations) {
      for (final entry in durations.entries) {
        if (entry case MapEntry(key: final String day, value: final int ms)
            when ms > 0) {
          _playbackMs[day] = ms;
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
  }

  void record(Track track, DateTime time) {
    if (_duringRestore case final events?) {
      events.add(() => record(track, time));
      return;
    }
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
    unawaited(_save());
    notifyListeners();
  }

  Map<String, dynamic> _snapshot() => {
    'tracks': _tracks.map(
      (id, track) => MapEntry(id, {
        'title': track.title,
        'artist': track.artist,
        'count': track.count,
      }),
    ),
    'days': Map<String, int>.of(_days),
    'playbackMs': Map<String, int>.of(_playbackMs),
    'dailyTracks': _dailyTracks.map(
      (day, tracks) => MapEntry(day, Map<String, int>.of(tracks)),
    ),
  };

  Map<String, dynamic> createBackup() => {
    'format': 'rp-music-listening-stats',
    'version': 1,
    'statistics': _snapshot(),
  };

  Future<void> restoreBackup(Object? backup) async {
    if (backup case {
      'format': 'rp-music-listening-stats',
      'version': 1,
      'statistics': final Map<String, dynamic> snapshot,
    }) {
      _validateBackup(snapshot);
      if (_duringRestore != null) {
        throw StateError('Ya hay una restauración en curso.');
      }
      final events = _duringRestore = <VoidCallback>[];
      try {
        await store.save(snapshot);
        _playbackCheckpoint?.cancel();
        _playbackCheckpoint = null;
        _readSnapshot(snapshot);
        notifyListeners();
      } finally {
        _duringRestore = null;
        for (final event in events) {
          event();
        }
        if (_playbackCheckpoint case final checkpoint?
            when !checkpoint.isActive) {
          unawaited(flushPlayback());
        }
      }
      return;
    }
    throw const FormatException('Copia de estadísticas incompatible.');
  }

  static void _validateBackup(Map<String, dynamic> snapshot) {
    const invalid = FormatException('Copia de estadísticas dañada.');
    final tracks = snapshot['tracks'];
    final dailyTracks = snapshot['dailyTracks'];
    if (tracks is! Map || dailyTracks is! Map) throw invalid;
    for (final entry in tracks.entries) {
      if (entry.value
          case {'title': String(), 'artist': String(), 'count': final int count}
          when entry.key is String && count > 0) {
        continue;
      }
      throw invalid;
    }
    for (final field in ['days', 'playbackMs']) {
      final values = snapshot[field];
      if (values is! Map) throw invalid;
      for (final entry in values.entries) {
        if (entry case MapEntry(key: final String day, value: final int value)
            when _parseDay(day) != null && value > 0) {
          continue;
        }
        throw invalid;
      }
    }
    for (final entry in dailyTracks.entries) {
      if (entry case MapEntry(key: final String day, value: final Map counts)
          when _parseDay(day) != null) {
        for (final track in counts.entries) {
          if (track.value case final int count
              when count > 0 && tracks.containsKey(track.key)) {
            continue;
          }
          throw invalid;
        }
        continue;
      }
      throw invalid;
    }
  }

  Future<void> _save() async {
    if (_duringRestore != null) return;
    await store.save(_snapshot()).catchError((Object _) {});
  }

  @override
  void dispose() {
    _playbackCheckpoint?.cancel();
    super.dispose();
  }
}

class ListeningProgress {
  Duration? _position;
  Duration _sampleTime = Duration.zero;
  Duration _listened = Duration.zero;
  bool _counted = false;
  Duration lastDelta = Duration.zero;

  void breakSegment() => _position = null;

  void reset() {
    breakSegment();
    _listened = Duration.zero;
    _counted = false;
  }

  /// Returns true once per playback, after more than 30 seconds of audio.
  bool sample(Duration position, Duration clock) {
    lastDelta = Duration.zero;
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
    lastDelta = delta;
    if (_counted) return false;
    _listened += delta;
    _counted = _listened > const Duration(seconds: 30);
    return _counted;
  }
}
