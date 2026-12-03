/// Eight equal time slots in the overlap. Each lane has its own gain.
class MixPattern {
  MixPattern(List<int> outgoing, List<int> incoming)
    : outgoing = List.unmodifiable(outgoing),
      incoming = List.unmodifiable(incoming);
  final List<int> outgoing, incoming;
  static const steps = 8;
  static MixPattern wave() => MixPattern(
    [100, 65, 85, 45, 65, 25, 40, 0],
    [0, 35, 15, 55, 35, 75, 60, 100],
  );
  static MixPattern cut() => MixPattern(
    [100, 100, 100, 100, 0, 0, 0, 0],
    [0, 0, 0, 0, 100, 100, 100, 100],
  );
  static MixPattern alternating() => MixPattern(
    [100, 0, 100, 0, 100, 0, 100, 0],
    [0, 100, 0, 100, 0, 100, 0, 100],
  );
  static MixPattern? decode(Object? a, Object? b) {
    bool valid(Object? lane) =>
        lane is List &&
        lane.length == steps &&
        lane.every((v) => v is int && v >= 0 && v <= 100);
    if (!valid(a) || !valid(b)) return null;
    return MixPattern((a as List).cast<int>(), (b as List).cast<int>());
  }

  MixPattern change(bool entering, int step, int value) {
    final lane = List.of(entering ? incoming : outgoing)..[step] = value;
    return MixPattern(entering ? outgoing : lane, entering ? lane : incoming);
  }

  double gain(bool entering, double progress) {
    if (progress <= 0) return entering ? 0 : 1;
    if (progress >= 1) return entering ? 1 : 0;
    final lane = entering ? incoming : outgoing;
    return lane[(progress * steps).floor()] / 100;
  }
}
