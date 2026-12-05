import 'dart:convert';
import 'dart:developer' as dev;
import 'dart:isolate';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rp_music/app/library_controller.dart';
import 'package:rp_music/app/music_app.dart';
import 'package:rp_music/data/music_files.dart';
import 'package:rp_music/domain/track.dart';
import 'package:rp_music/playback/music_handler.dart';
import 'package:rp_music/themes/theme_library.dart';

import 'playback_and_ui_test.dart' show FakePlayer, MemoryStore;

// Avoid pending real file reads in the fake clock when isolating navigation.
class _NoArtwork extends LibraryController {
  _NoArtwork() : super(MemoryStore(), MusicFiles());
  @override
  Future<Uint8List?> thumbnail(String id, int modifiedMs) async => null;
  @override
  Future<Uint8List?> artwork(String id) async => null;
}

// Widget tests mock HTTP. This optional probe contacts only the local Dart VM
// running this test, and never prints its service URL.
class _LocalVm extends HttpOverrides {}

Future<void> sampleHeap(int cycle) async {
  final uri = (await dev.Service.getInfo()).serverUri;
  if (uri == null || !InternetAddress(uri.host).isLoopback) {
    throw StateError('Run the heap probe with --enable-vmservice');
  }
  final client = _LocalVm().createHttpClient(null)..findProxy = (_) => 'DIRECT';
  try {
    final url = uri
        .resolve('getAllocationProfile')
        .replace(
          queryParameters: {
            'isolateId': dev.Service.getIsolateId(Isolate.current)!,
            'gc': 'true',
          },
        );
    final request = await client.getUrl(url);
    request.followRedirects = false;
    final response = await request.close();
    final data =
        jsonDecode(await utf8.decoder.bind(response).join())['result'] as Map;
    final counts = <String, int>{};
    for (final row in data['members'] as List) {
      final name = row['class']['name'] as String;
      if (const {
        '_DailyMixViewState',
        '_ArtworkState',
        '_SearchableSettingsState',
        'StatefulElement',
        '_Closure',
      }.contains(name)) {
        counts[name] = row['instancesCurrent'] as int;
      }
    }
    debugPrint('RP_HEAP cycle=$cycle ${data["memoryUsage"]} $counts');
  } finally {
    client.close(force: true);
  }
}

void main() {
  const cycles = int.fromEnvironment('RP_MEMORY_CYCLES');
  testWidgets(
    'Repeated Liquid Glass navigation reports test-process RSS',
    (tester) async {
      final library =
          (const bool.fromEnvironment("RP_SKIP_ART")
                ? _NoArtwork()
                : LibraryController(MemoryStore(), MusicFiles()))
            ..loading = false
            ..root = 'Local'
            ..glassPalette = true
            ..tracks = [
              for (var i = 0; i < 1000; i++)
                Track(
                  id: 'test-$i',
                  title: 'Tema $i',
                  artist: 'Artista ${i % 50}',
                  folder: 'Local',
                ),
            ];
      library.themes.active = MusicAppearance.glass;
      final audio = MusicHandler(player: FakePlayer());
      await tester.pumpWidget(MusicApp(library: library, audio: audio));
      await tester.pumpAndSettle();
      for (var i = 1; i <= cycles; i++) {
        for (final label in ['Mix diario', 'Ajustes', 'Biblioteca']) {
          await tester.tap(
            find.descendant(
              of: find.byType(NavigationBar),
              matching: find.text(label),
            ),
          );
          await tester.pumpAndSettle();
        }
        expect(tester.takeException(), isNull);
        if (i == 1 || i % 10 == 0 || i == cycles) {
          if (const bool.fromEnvironment('RP_HEAP')) {
            await tester.runAsync(() => sampleHeap(i));
          }
          debugPrint(
            'RP_MEMORY cycle=$i elements=${tester.allElements.length} rssMiB=${(ProcessInfo.currentRss / 1048576).toStringAsFixed(1)}',
          );
        }
      }
      await tester.pumpWidget(const SizedBox());
      await tester.runAsync(audio.close);
      library.dispose();
    },
    skip: cycles <= 0,
    timeout: const Timeout(Duration(minutes: 10)),
  );
}
