import 'dart:math' as math;

import '../domain/mix_tone.dart';

import 'dart:io';

import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_media_kit/just_audio_media_kit.dart';

import 'equalizer_settings.dart';

bool _desktopInitialized = false;
final nativeEqualizers = Expando<AndroidEqualizer>();
const _equalizerChannel = MethodChannel('rp_music/equalizer');

Future<bool> supportsNativeDynamicsControls() async {
  if (Platform.isAndroid) return true;
  if (!Platform.isWindows) return false;
  try {
    return await _equalizerChannel.invokeMethod<bool>('hasDynamicsFilters') ??
        false;
  } on MissingPluginException {
    return false;
  } on PlatformException {
    return false;
  }
}

AudioPlayer createNativeAudioPlayer() {
  if (Platform.isWindows && !_desktopInitialized) {
    JustAudioMediaKit.ensureInitialized(windows: true, linux: false);
    JustAudioMediaKit.title = 'RP Music';
    JustAudioMediaKit.prefetchPlaylist = true;
    // Only the protocols used by local music and the host's HTTP audio bridge.
    JustAudioMediaKit.protocolWhitelist = [
      'file',
      'http',
      'https',
      'tcp',
      'tls',
      'crypto',
      'data',
    ];
    _desktopInitialized = true;
  }
  if (!Platform.isAndroid) return AudioPlayer();
  final equalizer = AndroidEqualizer();
  final player = AudioPlayer(
    handleInterruptions: false,
    audioPipeline: AudioPipeline(androidAudioEffects: [equalizer]),
  );
  nativeEqualizers[player] = equalizer;
  return player;
}

Future<List<int>> legacyAndroidEqualizerFrequencies(int sessionId) async =>
    await _equalizerChannel.invokeListMethod<int>(
      'legacyFrequencies',
      sessionId,
    ) ??
    const [];

Future<void> configureNativeEqualizer({
  required bool enabled,
  required List<int> frequencies,
  required List<double> gains,
  required EqualizerEffects effects,
  required bool dynamicsControls,
}) async {
  final bands = <ParametricBand>[
    for (final (index, hz) in frequencies.indexed)
      ParametricBand(
        hz: hz.toDouble(),
        gain: gains.elementAtOrNull(index)?.clamp(-12, 12) ?? 0,
        q: 1.41421356237,
      ),
    ...effects.filters,
  ];
  if (Platform.isAndroid) {
    await _equalizerChannel.invokeMethod<void>('configure', {
      'enabled': enabled,
      'bands': bands.map((band) => band.toJson()).toList(),
      'preamp': effects.preamp,
      'balance': effects.balance,
      'limiter': effects.limiter,
    });
  } else if (Platform.isWindows) {
    await JustAudioMediaKit.setAudioFilters(
      enabled ? desktopEqualizerFilters(bands, effects, dynamicsControls) : '',
    );
  }
}

String desktopEqualizerFilters(
  List<ParametricBand> bands,
  EqualizerEffects effects,
  bool dynamicsControls,
) {
  final filters = [
    if (dynamicsControls && effects.preamp != 0)
      'volume=volume=${effects.preamp}dB',
    for (final band in bands)
      if (band.gain != 0)
        'equalizer=f=${band.hz}:t=q:w=${band.q}:g=${band.gain}',
    if (dynamicsControls && effects.balance != 0)
      'stereotools=balance_out=${effects.balance}:bmode_out=balance',
    if (dynamicsControls && effects.limiter)
      'alimiter=limit=0.95:level=0:latency=1',
  ];
  return filters.isEmpty ? '' : 'lavfi=[${filters.join(',')}]';
}

final _mixValues = Expando<(String, int, int, int, int)>();
Future<void> applyMixTone(
  AudioPlayer player,
  MixTone tone,
  double amount,
) async {
  final id = player.nativePlayerId;
  if (id == null) return;
  final (low, mid, high, sweep) = tone.at(amount);
  final value = (id, low, mid, high, sweep);
  final previous = _mixValues[player];
  if (previous == value ||
      previous == null && (low, mid, high, sweep) == (0, 0, 0, 0)) {
    return;
  }
  _mixValues[player] = value;
  if (Platform.isAndroid) {
    await MethodChannel('com.ryanheise.just_audio.methods.$id')
        .invokeMethod<void>('rpMixTone', {
          'low': low,
          'mid': mid,
          'high': high,
          'sweep': sweep,
        });
  } else if (Platform.isWindows) {
    final filters = [
      for (final (hz, gain) in [(160, low), (1100, mid), (6500, high)])
        if (gain != 0) 'equalizer=f=$hz:t=q:w=0.75:g=$gain',
      // This Windows distribution includes the parametric EQ filter. Sample
      // the roll-off at octave intervals to approximate the mobile sweep.
      if (sweep != 0)
        for (final hz in [
          40,
          80,
          160,
          320,
          640,
          1280,
          2560,
          5120,
          10240,
          16000,
        ])
          if (_rolloff(hz, sweep) < -0.5)
            'equalizer=f=$hz:t=q:w=1.4:g=${_rolloff(hz, sweep).toStringAsFixed(1)}',
    ];
    await JustAudioMediaKit.setMixFilters(
      id,
      filters.isEmpty ? '' : 'lavfi=[${filters.join(',')}]',
    );
  }
}

double _rolloff(int hz, int sweep) {
  final cutoff = sweep < 0
      ? 20000 * math.pow(.015, -sweep / 100)
      : 20 * math.pow(150, sweep / 100);
  final ratio = sweep < 0 ? hz / cutoff : cutoff / hz;
  return (-10 * math.log(1 + ratio * ratio) / math.ln10).clamp(-24, 0);
}
