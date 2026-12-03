import 'dart:ffi';
import 'dart:io';
import 'dart:typed_data';

import 'package:ffi/ffi.dart';

int analyzeBeatGrid(File file) {
  final module = DynamicLibrary.open(
    Platform.isWindows ? 'rp_mixer.dll' : 'librp_mixer.so',
  );
  final analyze = module
      .lookupFunction<
        Uint32 Function(Pointer<Utf8>),
        int Function(Pointer<Utf8>)
      >('rp_beat_grid');
  final path = file.path.toNativeUtf8();
  try {
    return analyze(path);
  } finally {
    calloc.free(path);
  }
}

typedef MixOverview = ({Uint8List peaks, int grid, int key});
MixOverview? analyzeOverview(File file, int durationMs) {
  final module = DynamicLibrary.open(
    Platform.isWindows ? 'rp_mixer.dll' : 'librp_mixer.so',
  );
  final analyze = module
      .lookupFunction<
        Int64 Function(Pointer<Utf8>, Pointer<Uint8>, Uint32),
        int Function(Pointer<Utf8>, Pointer<Uint8>, int)
      >('rp_waveform');
  final path = file.path.toNativeUtf8();
  final peaks = calloc<Uint8>(8192);
  try {
    final grid = analyze(path, peaks, durationMs);
    return grid < 0
        ? null
        : (
            grid: grid & 0xffffffff,
            key: grid >> 32,
            peaks: Uint8List.fromList(peaks.asTypedList(8192)),
          );
  } finally {
    calloc.free(peaks);
    calloc.free(path);
  }
}
