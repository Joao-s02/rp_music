import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rp_music/data/local_store.dart';
import 'package:rp_music/domain/track.dart';
import 'package:rp_music/playback/listening_stats.dart';

class _StatsStore extends LocalStore {
  _StatsStore() : super(Directory('unused-stats-store'));

  Map<String, dynamic> state = {};

  @override
  Future<Map<String, dynamic>> load() async => state;

  @override
  Future<void> save(Map<String, dynamic> value) async => state = value;
}

void main() {
  test(
    'la racha sigue vigente hasta que pasa un día entero sin escuchar',
    () async {
      final stats = ListeningStats(
        _StatsStore()
          ..state = {
            'days': {'2026-11-29': 1, '2026-11-30': 3},
            'playbackMs': {'2026-12-1': 1000},
          },
      );
      addTearDown(stats.dispose);
      await stats.load();
      expect(stats.streaks(DateTime(2026, 12, 2)), (current: 3, longest: 3));
      expect(stats.streaks(DateTime(2026, 12, 3)), (current: 0, longest: 3));
    },
  );

  test(
    'la copia restaura todas las estadísticas y rechaza fechas inválidas',
    () async {
      final source = ListeningStats(_StatsStore());
      final store = _StatsStore();
      final target = ListeningStats(store);
      addTearDown(source.dispose);
      addTearDown(target.dispose);
      final today = DateTime(2026, 11, 29, 12);
      const track = Track(
        id: 'a',
        title: 'Canción',
        artist: 'Artista',
        folder: '.',
      );
      source.record(track, today);
      source.recordPlayback(const Duration(minutes: 2), today);
      target.record(track, today.subtract(const Duration(days: 1)));
      final backup = source.createBackup();
      await target.restoreBackup(jsonDecode(jsonEncode(backup)));
      final reloaded = ListeningStats(store);
      addTearDown(reloaded.dispose);
      await reloaded.load();
      expect(reloaded.createBackup(), backup);
      final invalid = source.createBackup();
      (invalid['statistics'] as Map)['days'] = {'2026-11-31': 1};
      await expectLater(target.restoreBackup(invalid), throwsFormatException);
      expect(target.createBackup(), backup);
    },
  );

  test(
    'conserva totales anteriores y filtra las nuevas escuchas por fecha',
    () async {
      final store = _StatsStore()
        ..state = {
          'tracks': {
            'a': {'title': 'Canción', 'artist': 'Artista', 'count': 3},
          },
          'days': {'2026-11-28': 3},
        };
      final stats = ListeningStats(store);
      addTearDown(stats.dispose);
      await stats.load();
      final today = DateTime(2026, 11, 29);
      stats.record(
        const Track(id: 'a', title: 'Canción', artist: 'Artista', folder: '.'),
        today,
      );
      final restored = ListeningStats(store);
      addTearDown(restored.dispose);
      await restored.load();

      expect(restored.tracksFor(null).single.track.count, 4);
      expect(restored.tracksFor([today]).single.track.count, 1);
      expect(restored.tracksFor([DateTime(2026, 11, 28)]), isEmpty);
      expect(restored.countOn(DateTime(2026, 11, 28)), 3);
      expect(restored.monthlyActivity.single.count, 4);
    },
  );
  test('cuenta después de 30 segundos sin incluir saltos ni pausas', () {
    final progress = ListeningProgress();
    bool sample(int position, int clock) =>
        progress.sample(Duration(seconds: position), Duration(seconds: clock));

    expect(sample(0, 0), isFalse);
    expect(sample(15, 15), isFalse);
    expect(sample(120, 16), isFalse);
    progress.breakSegment();
    expect(sample(120, 60), isFalse);
    expect(sample(135, 75), isFalse);
    expect(sample(136, 76), isTrue);
    expect(sample(180, 120), isFalse);

    progress.reset();
    expect(sample(150, 150), isFalse);
    expect(sample(181, 181), isTrue);
  });
}
