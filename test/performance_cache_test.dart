import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:rp_music/app/library_controller.dart';
import 'package:rp_music/data/local_store.dart';
import 'package:rp_music/data/music_files.dart';
import 'package:rp_music/domain/track.dart';

class _Files extends MusicFiles {
  int reads = 0;
  Completer<Uint8List?> next = Completer<Uint8List?>();
  @override
  Future<Uint8List?> artwork(String id) {
    reads++;
    return next.future;
  }
}

void main() {
  late _Files files;
  late LibraryController library;
  setUp(() {
    files = _Files();
    library = LibraryController(LocalStore(Directory.systemTemp), files);
  });
  tearDown(() => library.dispose());

  test(
    'large covers share pending reads but are released after delivery',
    () async {
      final pending = library.artwork('a');
      expect(identical(pending, library.artwork('a')), isTrue);
      files.next.complete(Uint8List(8 * 1024 * 1024 + 1));
      await pending;
      files.next = Completer<Uint8List?>()..complete(Uint8List(1));
      await library.artwork('a');
      expect(files.reads, 2);
      expect(library.cachedArtwork('a')?.length, 1);
    },
  );

  test(
    'old reads cannot refill or replace caches after memory pressure',
    () async {
      final old = files.next;
      final pending = library.artwork('a');
      library.releaseImageCaches();
      files.next = Completer<Uint8List?>()..complete(Uint8List(2));
      await library.artwork('a');
      old.complete(Uint8List(1));
      await pending;
      expect(library.cachedArtwork('a')?.length, 2);
      library.releaseImageCaches();
      expect(library.cachedArtwork('a'), isNull);
    },
  );

  test('playlist previews preserve duplicates and track replacements', () {
    const a = Track(id: 'a', title: 'A', folder: '.');
    const b = Track(id: 'b', title: 'B', folder: '.');
    library.tracks = [a, b];
    library.playlists['mix'] = ['b', 'missing', 'a', 'b'];
    expect(library.availablePlaylistTracks('mix').take(2), [b, a]);
    expect(library.playlistTracks('mix'), [b, a, b]);
    expect(library.missingInPlaylist('mix'), 1);
    library.tracks = [a];
    expect(library.playlistTracks('mix'), [a]);
    expect(library.missingInPlaylist('mix'), 3);
  });
}
