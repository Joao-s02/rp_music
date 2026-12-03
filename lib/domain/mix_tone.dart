import 'dart:math' as math;

import 'mix_pattern.dart';

double mixGain(
  bool incoming,
  double progress,
  bool power,
  MixPattern? steps,
  double shape,
) {
  if (steps != null) return steps.gain(incoming, progress);
  final t = math.pow(progress.clamp(0.0, 1.0), shape).toDouble();
  if (incoming) return power ? math.sin(t * math.pi / 2) : t;
  return power ? math.cos(t * math.pi / 2) : 1 - t;
}

/// Maximum tonal change at the outgoing end or the incoming start of a mix.
class MixTone {
  const MixTone({this.low = 0, this.mid = 0, this.high = 0, this.sweep = 0});
  final int low, mid, high, sweep;
  List<int> get values => [low, mid, high, sweep];
  MixTone change(int band, int value) {
    final next = values..[band] = value;
    return MixTone.from(next);
  }

  factory MixTone.from(Object? raw) {
    if (raw is! List || raw.length != 4 || !raw.every((v) => v is int)) {
      return const MixTone();
    }
    return MixTone(
      low: (raw[0] as int).clamp(-12, 12),
      mid: (raw[1] as int).clamp(-12, 12),
      high: (raw[2] as int).clamp(-12, 12),
      sweep: (raw[3] as int).clamp(-100, 100),
    );
  }
  (int, int, int, int) at(double amount) => (
    (low * amount).round(),
    (mid * amount).round(),
    (high * amount).round(),
    (sweep * amount * 0.2).round() * 5,
  );
}

class MixStyle {
  const MixStyle({
    this.outShape = 1,
    this.inShape = 1,
    this.name = 'Fundido',
    this.outgoing = const MixTone(),
    this.incoming = const MixTone(),
    this.durationMs = 0,
    this.bars = 0,
  });
  final double outShape, inShape;
  final String name;
  final MixTone outgoing, incoming;
  final int durationMs, bars;
  Map<String, dynamic> get json => {
    'outShape': outShape,
    'inShape': inShape,
    'name': name,
    'out': outgoing.values,
    'in': incoming.values,
    'ms': durationMs,
    'bars': bars,
  };
  factory MixStyle.read(Map data) => MixStyle(
    outShape: _shape(data['outShape']),
    inShape: _shape(data['inShape']),
    name: data['name'] is String ? data['name'] : 'Fundido',
    outgoing: MixTone.from(data['out']),
    incoming: MixTone.from(data['in']),
    durationMs: data['ms'] is int ? (data['ms'] as int).clamp(0, 128000) : 0,
    bars: data['bars'] is int ? (data['bars'] as int).clamp(0, 16) : 0,
  );
  static double _shape(Object? value) =>
      value is num && value.isFinite ? value.clamp(.25, 4).toDouble() : 1;
  static const presets = <String, MixStyle>{
    'Crescendo': MixStyle(
      name: 'Crescendo',
      inShape: 2,
      outShape: 1.4,
      incoming: MixTone(low: -6, sweep: -80),
    ),
    'Fusión': MixStyle(
      name: 'Fusión',
      inShape: .85,
      outShape: 1.35,
      outgoing: MixTone(low: -8),
      incoming: MixTone(low: -6),
    ),
    'Onda': MixStyle(
      name: 'Onda',
      outgoing: MixTone(sweep: 40),
      incoming: MixTone(sweep: -40),
    ),
    'Fundido': MixStyle(),
    'Corte': MixStyle(name: 'Corte'),
    'Mezcla gradual': MixStyle(
      name: 'Mezcla gradual',
      outShape: 1.4,
      inShape: 1.3,
      incoming: MixTone(low: -4),
    ),
    'Subida': MixStyle(name: 'Subida', incoming: MixTone(sweep: -85, low: -6)),
    'Intercambio de graves': MixStyle(
      name: 'Intercambio de graves',
      outgoing: MixTone(low: -12),
      incoming: MixTone(low: -12),
    ),
    'Barrido': MixStyle(
      name: 'Barrido',
      outgoing: MixTone(sweep: 85),
      incoming: MixTone(sweep: -75),
    ),
    'Corte rítmico': MixStyle(name: 'Corte rítmico'),
  };
}
