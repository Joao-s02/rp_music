import 'dart:math';

import 'track.dart';

class DailyMix {
  const DailyMix(this.day, this.title, this.ids, {this.recent = const {}});
  final Map<String, int> recent;
  static const algorithm = 3;

  final int day;
  final String title;
  final List<String> ids;

  static int dayFor(DateTime date) =>
      DateTime.utc(date.year, date.month, date.day).millisecondsSinceEpoch ~/
      Duration.millisecondsPerDay;

  static DailyMix? fromJson(Map<String, dynamic>? json) {
    if (json?['day'] case final int day) {
      if (json?['title'] case final String title) {
        if (json?['ids'] case final List ids) {
          final history = json?['recent'];
          return DailyMix(
            day,
            title,
            ids.whereType<String>().toList(),
            recent: {
              if (history is Map)
                for (final entry in history.entries)
                  if (entry.key is String && entry.value is int)
                    entry.key as String: entry.value as int,
            },
          );
        }
      }
    }
    return null;
  }

  Map<String, dynamic> toJson() => {
    'day': day,
    'title': title,
    'ids': ids,
    'recent': recent,
    'algorithm': algorithm,
  };

  static DailyMix generate(
    int day,
    Iterable<Track> tracks,
    Map<String, int> listens, {
    DailyMix? previous,
    Set<String> favorites = const {},
    Map<String, int> recentListens = const {},
    Set<String> lessOften = const {},
    int variation = 0,
  }) {
    final local = {
      for (final track in tracks)
        if (track.sourceId == null) track.id: track,
    };
    final ordered = local.values.toList()..sort((a, b) => a.id.compareTo(b.id));
    final random = Random(day + variation * 1000003);
    final themes = <String, List<Track>>{};
    const moods = {
      'Alegría': [
        'cumbia',
        'salsa',
        'merengue',
        'disco',
        'dance',
        'funk',
        'ska',
      ],
      'Calma': [
        'ambient',
        'lo fi',
        'chillout',
        'acustico',
        'acoustic',
        'bossa nova',
      ],
      'Energía': ['punk', 'metal', 'drum and bass', 'hard rock', 'techno'],
    };
    for (final track in ordered) {
      final genreNames = track.genre.split(RegExp(r'[,;/|]'));
      final genres = genreNames.map(_normalize).where(_validGenre).toSet();
      // Folder and album names often contain a genre even without audio tags.
      final hints = _normalize('${track.folder} ${track.album}');
      for (final genre in [
        'corridos tumbados',
        'cumbia',
        'bachata',
        'salsa',
        'merengue',
        'reggaeton',
      ]) {
        if (' $hints '.contains(' $genre ')) genres.add(genre);
      }
      for (final genre in genres) {
        (themes[genre] ??= []).add(track);
      }
      for (final mood in moods.entries) {
        if (genres.any(
          (genre) => mood.value.any((hint) => ' $genre '.contains(' $hint ')),
        )) {
          (themes[mood.key] ??= []).add(track);
        }
      }
    }
    // A narrow genre can otherwise force the same short playlist every day.
    // Only restrict the pool when it includes enough of the listener's music.
    double affinity(Track track) => min(
      5.5,
      log(1 + max(0, listens[track.id] ?? 0)) * 1.6 +
          (favorites.contains(track.id) ? 4.0 : 0.0),
    );
    final taste = {
      for (final track in ordered)
        track.id: lessOften.contains(track.id)
            ? 0.0
            : affinity(track) +
                  min(2.5, log(1 + max(0, recentListens[track.id] ?? 0)) * 1.4),
    };
    final total = taste.values.fold<double>(0, (a, b) => a + b);
    final eligible = [
      for (final entry in themes.entries)
        if (entry.value.length >= min(30, ordered.length) &&
            entry.value.fold<double>(0, (sum, t) => sum + taste[t.id]!) >=
                total * .65)
          entry,
    ]..sort((a, b) => a.key.compareTo(b.key));
    final alternatives = eligible
        .where(
          (entry) => _normalize(entry.key) != _normalize(previous?.title ?? ''),
        )
        .toList();
    final choices = alternatives.isEmpty ? eligible : alternatives;
    final picked = choices.isEmpty
        ? null
        : choices[random.nextInt(choices.length)];
    final title = picked == null
        ? 'Redescubre tu biblioteca'
        : picked.key == 'reggaeton'
        ? 'Reggaetón'
        : picked.key[0].toUpperCase() + picked.key.substring(1);
    final pool = [...(picked?.value ?? ordered)];
    // Keep only three days of local IDs. A previous snapshot may predate history.
    final recent =
        <String, int>{
          ...?previous?.recent,
          if (previous != null)
            for (final id in previous.ids) id: previous.day,
        }..removeWhere(
          (id, last) => !local.containsKey(id) || last < day - 3 || last > day,
        );
    final scores = <String, double>{};
    for (final track in pool) {
      final id = track.id;
      final age = day - (recent[id] ?? day - 4);
      final penalty = switch (age) {
        0 || 1 => 5.0,
        2 => 2.5,
        3 => 1.0,
        _ => 0.0,
      };
      // Rotate familiar songs against each other without displacing them
      // en masse with unplayed tracks on the following day.
      final rotation = taste[id]! >= 2 ? penalty * .55 : penalty;
      scores[id] =
          taste[id]! +
          random.nextDouble() * 3 -
          rotation -
          (lessOften.contains(id) ? 14 : 0) -
          (variation > 0 && (previous?.ids.contains(id) ?? false) ? 2 : 0);
    }
    final ids = <String>[];
    final artistCounts = <String, int>{};
    final artists = {
      for (final track in pool) track.id: Track.artistKey(track.artist),
    };
    double score(Track track) =>
        scores[track.id]! - 1.25 * (artistCounts[artists[track.id]] ?? 0);
    // Leave room for rotation even in a small collection.
    final preferred = pool.where((t) => !lessOften.contains(t.id)).length;
    final limit = min(
      max(1, preferred),
      min(20, max(5, (pool.length * .8).ceil())),
    );
    while (ids.length < limit && pool.isNotEmpty) {
      var best = 0;
      var high = score(pool.first);
      for (var i = 1; i < pool.length; i++) {
        final value = score(pool[i]);
        if (value > high) {
          best = i;
          high = value;
        }
      }
      final track = pool.removeAt(best);
      ids.add(track.id);
      artistCounts.update(artists[track.id]!, (n) => n + 1, ifAbsent: () => 1);
    }
    return DailyMix(day, title, ids, recent: recent);
  }

  static bool _validGenre(String value) =>
      value.length >= 2 &&
      value.length <= 35 &&
      !const {
        'unknown',
        'desconocido',
        'other',
        'none',
        'null',
      }.contains(value) &&
      RegExp('[a-z]').hasMatch(value);

  static String _normalize(String value) => value
      .toLowerCase()
      .replaceAll(RegExp('[áàä]'), 'a')
      .replaceAll(RegExp('[éèë]'), 'e')
      .replaceAll(RegExp('[íìï]'), 'i')
      .replaceAll(RegExp('[óòö]'), 'o')
      .replaceAll(RegExp('[úùü]'), 'u')
      .replaceAll(RegExp('[^a-z0-9ñ]+'), ' ')
      .trim();
}
