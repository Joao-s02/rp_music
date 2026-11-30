import 'dart:math';

import 'track.dart';

class DailyMix {
  const DailyMix(this.day, this.title, this.ids);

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
          return DailyMix(day, title, ids.whereType<String>().toList());
        }
      }
    }
    return null;
  }

  Map<String, dynamic> toJson() => {'day': day, 'title': title, 'ids': ids};

  static DailyMix generate(
    int day,
    Iterable<Track> tracks,
    Map<String, int> listens, {
    DailyMix? previous,
  }) {
    final local = {
      for (final track in tracks)
        if (track.sourceId == null) track.id: track,
    };
    final ordered = local.values.toList()..sort((a, b) => a.id.compareTo(b.id));
    final random = Random(day);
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
    final eligible = [
      for (final entry in themes.entries)
        if (entry.value.length >= 5 ||
            (entry.value.length >= 3 && entry.value.length == ordered.length))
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
    pool.shuffle(random);
    final yesterday = previous?.ids.toSet() ?? const <String>{};
    final familiar = <Track>[], discovery = <Track>[];
    for (final track in pool) {
      ((listens[track.id] ?? 0) > 0 ? familiar : discovery).add(track);
    }
    final ids = <String>[];
    final artistCounts = <String, int>{};
    while (ids.length < 20 && (familiar.isNotEmpty || discovery.isNotEmpty)) {
      final playKnown =
          familiar.isNotEmpty && (discovery.isEmpty || ids.length.isEven);
      final candidates = playKnown ? familiar : discovery;
      int score(Track track) =>
          (artistCounts[Track.artistKey(track.artist)] ?? 0) * 3 +
          (yesterday.contains(track.id) ? 2 : 0) -
          (playKnown ? min(listens[track.id] ?? 0, 2) : 0);
      var best = 0;
      for (var i = 1; i < candidates.length; i++) {
        if (score(candidates[i]) < score(candidates[best])) best = i;
      }
      final track = candidates.removeAt(best);
      ids.add(track.id);
      artistCounts.update(
        Track.artistKey(track.artist),
        (count) => count + 1,
        ifAbsent: () => 1,
      );
    }
    return DailyMix(day, title, ids);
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
