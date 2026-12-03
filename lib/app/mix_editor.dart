import '../domain/mix_tone.dart';
import '../themes/theme_library.dart';
import 'library_controller.dart';
import 'music_app.dart' show Artwork;
import '../domain/mix_pattern.dart';

import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

import '../data/beat_grid.dart';
import '../data/music_files.dart';
import '../domain/track.dart';
import '../playback/music_handler.dart';
import '../playback/native_audio_player.dart';

Future<void> openMixEditor(
  BuildContext context,
  MusicHandler audio,
  List<Track> tracks,
  int initial, {
  LibraryController? library,
  String? playlist,
}) async {
  if (tracks.length < 2) return;
  final snapshot = List<Track>.of(tracks);
  await Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => _Editor(audio, snapshot, initial, library, playlist),
    ),
  );
}

class _Editor extends StatefulWidget {
  const _Editor(
    this.audio,
    this.tracks,
    this.initial,
    this.library,
    this.playlist,
  );
  final LibraryController? library;
  final String? playlist;
  final MusicHandler audio;
  final List<Track> tracks;
  final int initial;
  @override
  State<_Editor> createState() => _EditorState();
}

typedef _Window = ({int start, int end, Uint8List peaks});

class _EditorState extends State<_Editor> {
  late int index;
  late int durationMs, start, entry;
  String preset = 'Fundido', section = 'Volumen';
  double outShape = 1, inShape = 1;
  int bars = 0;
  bool incomingLane = false;
  MixTone toneA = const MixTone(), toneB = const MixTone();
  MixTone get selectedTone => incomingLane ? toneB : toneA;
  void setTone(int band, int value) => setState(() {
    dirty = true;
    preset = 'Personalizado';
    if (incomingLane) {
      toneB = toneB.change(band, value);
    } else {
      toneA = toneA.change(band, value);
    }
  });
  void usePreset(String name) => setState(() {
    dirty = true;
    final style = MixStyle.presets[name]!;
    preset = name;
    outShape = style.outShape;
    inShape = style.inShape;
    toneA = style.outgoing;
    toneB = style.incoming;
    pattern = switch (name) {
      'Onda' => MixPattern.wave(),
      'Corte' => MixPattern.cut(),
      'Corte rítmico' => MixPattern.alternating(),
      _ => null,
    };
    power = name != 'Fundido';
  });
  static const volumePresets = <String, (double, double, bool)>{
    'Uniforme': (1, 1, false),
    'Suave': (1, 1, true),
    'Entrada tardía': (1.5, 2.5, true),
    'Salida rápida': (.4, .65, true),
  };
  static const eqPresets = <String, (int, int, int)>{
    'Plano': (0, 0, 0),
    'Reducir graves': (-10, 0, 0),
    'Resaltar medios': (-3, 5, -2),
    'Suavizar agudos': (0, 0, -8),
  };
  static const effectPresets = <String, int>{
    'Sin efecto': 0,
    'Pasa-bajo suave': -45,
    'Pasa-bajo intenso': -85,
    'Pasa-alto suave': 45,
    'Pasa-alto intenso': 85,
  };
  Widget presetChoices<T>(
    Map<String, T> options,
    T? active,
    void Function(T) apply,
  ) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final option in options.entries)
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: ChoiceChip(
                label: Text(option.key),
                selected: active == option.value,
                onSelected: (_) => setState(() {
                  dirty = true;
                  preset = 'Personalizado';
                  apply(option.value);
                }),
              ),
            ),
        ],
      ),
    );
  }

  void applyLaneTone(MixTone tone) {
    if (incomingLane) {
      toneB = tone;
    } else {
      toneA = tone;
    }
  }

  void length(int ms, int count) => edit(() {
    final endAligned = start == limit(a);
    durationMs = ms;
    bars = count;
    if (endAligned) start = limit(a);
  });
  late bool power;
  MixPattern? pattern;
  int eqBand = 0;
  bool dirty = false;
  Track get a => widget.tracks[index];
  Track get b => widget.tracks[index + 1];
  final cache = <String, Future<MixOverview?>>{};
  final windows = <String, _Window>{};
  final files = MusicFiles();

  Future<MixOverview?> overview(Track t) {
    final existing = cache[t.id];
    if (existing != null) return existing;
    if (cache.length >= 4) {
      windows.remove(cache.keys.first);
      cache.remove(cache.keys.first);
    }
    final full = files.overview(t).catchError((Object _) => null);
    cache[t.id] = full;
    if (Platform.isAndroid && t.format != 'FLAC' && t.durationMs > 0) {
      final cue = t.id == a.id ? start : entry;
      final from = math.max(0, cue - 2000);
      final to = math.min(t.durationMs, cue + durationMs + 2000);
      if (to - from < t.durationMs && from < to) {
        bool finished = false;
        // Cache hits and quick full decodes never start a second decoder.
        final timer = Timer(const Duration(milliseconds: 180), () async {
          bool current() =>
              mounted && cache[t.id] == full && (a.id == t.id || b.id == t.id);
          if (!current()) return;
          try {
            final peaks = await files.waveformWindow(t, from, to);
            if (!finished && current() && peaks != null) {
              setState(
                () => windows[t.id] = (start: from, end: to, peaks: peaks),
              );
            }
          } on Exception {
            // The full analysis can still succeed with the Rust decoder.
          }
        });
        full.then((result) {
          if (result != null) {
            finished = true;
            timer.cancel();
          }
        });
      }
    }
    return full;
  }

  int get maxSeconds =>
      math.min(128, math.min(a.durationMs, b.durationMs) ~/ 1000);
  int limit(Track t) => math.max(0, t.durationMs - durationMs);
  @override
  void initState() {
    super.initState();
    index = widget.initial;
    load();
  }

  void load() {
    final transition = widget.audio.transitionFor(a, b),
        cues = widget.audio.cuesFor(a, b);
    final style = widget.audio.styleFor(a, b) ?? const MixStyle();
    durationMs =
        (style.durationMs > 0 ? style.durationMs : transition.seconds * 1000)
            .clamp(1, math.max(1, maxSeconds * 1000));
    preset = style.name;
    bars = style.bars;
    outShape = style.outShape;
    inShape = style.inShape;
    toneA = style.outgoing;
    toneB = style.incoming;
    power = transition.equalPower;
    pattern = widget.audio.patternFor(a, b);
    start = (cues?.start ?? limit(a)).clamp(0, limit(a));
    entry = (cues?.entry ?? 0).clamp(0, limit(b));
    dirty = false;
  }

  Future<void> save() async {
    await widget.audio.configureTransition(
      a,
      b,
      (durationMs / 1000).round(),
      power,
      enableGlobal: widget.playlist == null,
      style: MixStyle(
        name: preset,
        outShape: outShape,
        inShape: inShape,
        bars: bars,
        durationMs: durationMs,
        outgoing: toneA,
        incoming: toneB,
      ),
      startMs: start,
      entryMs: entry,
      pattern: pattern,
    );
    final list = widget.playlist;
    if (list != null &&
        widget.library != null &&
        widget.library!.playlistMeta[list]?['mixEnabled'] != true) {
      widget.audio.setListMix(list, true);
      await widget.library!.setPlaylistMix(list, true);
    }
    if (mounted) setState(() => dirty = false);
  }

  AudioPlayer? out, inc;
  bool get previewing => out != null;
  double? cursor;
  String? error;
  Timer? restart;
  int generation = 0;
  Future<void> stop() async {
    generation++;
    restart?.cancel();
    final players = [out, inc].whereType<AudioPlayer>();
    out = null;
    inc = null;
    cursor = null;
    await Future.wait(players.map((p) => p.dispose()));
  }

  void edit(VoidCallback change) {
    final wasPlaying = previewing || (restart?.isActive ?? false);
    unawaited(stop());
    setState(() {
      change();
      dirty = true;
      start = start.clamp(0, limit(a));
      entry = entry.clamp(0, limit(b));
    });
    if (wasPlaying) restart = Timer(const Duration(milliseconds: 220), preview);
  }

  Future<void> preview() async {
    final token = ++generation;
    final left = createNativeAudioPlayer(), right = createNativeAudioPlayer();
    final from = a, to = b;
    setState(() {
      out = left;
      inc = right;
      error = null;
    });
    bool active() => mounted && token == generation;
    Future<void> run(AudioPlayer p) async {
      try {
        await p.play();
      } catch (_) {
        if (active()) {
          await stop();
          if (mounted) {
            setState(() => error = 'Se interrumpió la escucha previa.');
          }
        }
      }
    }

    Uri uri(Track t) =>
        t.id.startsWith('content://') ? Uri.parse(t.id) : Uri.file(t.id);
    try {
      await widget.audio.pause();
      if (!active()) return;
      await Future.wait([
        left.setAudioSource(AudioSource.uri(uri(from))),
        right.setAudioSource(AudioSource.uri(uri(to))),
      ]);
      while (active()) {
        await Future.wait([
          left.seek(Duration(milliseconds: math.max(0, start - 2000))),
          right.seek(Duration(milliseconds: entry)),
          left.setVolume(widget.audio.appVolume),
          right.setVolume(0),
        ]);
        if (!active()) return;
        unawaited(run(left));
        bool joined = false;
        while (active()) {
          final elapsed = joined
              ? right.position.inMilliseconds - entry
              : left.position.inMilliseconds - start;
          if (!joined && elapsed >= 0) {
            joined = true;
            unawaited(run(right));
          }
          final fraction = (elapsed / (durationMs)).clamp(0.0, 1.0);
          final volume = widget.audio.appVolume;
          await Future.wait([
            applyMixTone(left, toneA, fraction),
            applyMixTone(right, toneB, 1 - fraction),
            left.setVolume(
              volume * mixGain(false, fraction, power, pattern, outShape),
            ),
            right.setVolume(
              volume * mixGain(true, fraction, power, pattern, inShape),
            ),
          ]);
          if (!active()) return;
          setState(() => cursor = elapsed.toDouble());
          if (elapsed >= durationMs + 1800 ||
              (joined && right.processingState == ProcessingState.completed)) {
            break;
          }
          await Future<void>.delayed(const Duration(milliseconds: 40));
        }
        if (active()) await Future.wait([left.pause(), right.pause()]);
      }
    } catch (_) {
      if (active()) {
        await stop();
        if (mounted) {
          setState(() => error = 'No se pudo reproducir esta transición.');
        }
      }
    }
  }

  @override
  void dispose() {
    unawaited(stop());
    super.dispose();
  }

  String time(int ms) =>
      '${ms ~/ 60000}:${((ms ~/ 1000) % 60).toString().padLeft(2, '0')}.${ms % 1000 ~/ 100}';
  Widget deck(Track track, bool incoming) {
    final cue = incoming ? entry : start;
    final color = incoming
        ? Theme.of(context).colorScheme.tertiary
        : Theme.of(context).colorScheme.primary;
    return FutureBuilder<MixOverview?>(
      key: ValueKey((track.id, incoming)),
      future: overview(track),
      builder: (context, snapshot) {
        final data = snapshot.data;
        final window = data == null ? windows[track.id] : null;
        final period = (data?.grid ?? 0) >> 16;
        final header = ListTile(
          leading: widget.library == null
              ? null
              : Artwork(
                  id: track.id,
                  library: widget.library!,
                  modifiedMs: track.modifiedMs,
                  size: 40,
                ),
          contentPadding: EdgeInsets.zero,
          title: Text(
            track.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          subtitle: Text(
            track.artist,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          trailing: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (period > 0) Text('${(60000 / period).round()} BPM'),
              if (data != null && data.key > 0 && data.key <= 24)
                Text(
                  '${const ['Do', 'Do♯', 'Re', 'Mi♭', 'Mi', 'Fa', 'Fa♯', 'Sol', 'La♭', 'La', 'Si♭', 'Si'][(data.key - 1) % 12]} ${data.key <= 12 ? 'mayor' : 'menor'}',
                  style: Theme.of(context).textTheme.labelSmall,
                ),
            ],
          ),
        );
        final wave = LayoutBuilder(
          builder: (_, bounds) => GestureDetector(
            onHorizontalDragEnd: (_) {
              if (bars == 0 || period <= 0) return;
              final phase = data!.grid & 65535;
              edit(() {
                int snap(int ms) =>
                    phase + ((ms - phase) / period).round() * period;
                if (incoming) {
                  entry = snap(entry);
                } else {
                  start = snap(start);
                }
              });
            },
            onHorizontalDragUpdate: (event) {
              final delta =
                  (event.delta.dx * (durationMs + 4000) / bounds.maxWidth)
                      .round();
              edit(() {
                if (incoming) {
                  entry -= delta;
                } else {
                  start -= delta;
                }
              });
            },
            child: CustomPaint(
              painter: _Wave(
                data,
                window,
                track.durationMs,
                cue,
                durationMs,
                incoming,
                power,
                pattern,
                incoming ? inShape : outShape,
                section == 'Ecualizador'
                    ? (incoming ? toneB : toneA).values[eqBand] / 12
                    : section == 'Efectos'
                    ? (incoming ? toneB : toneA).sweep / 100
                    : null,
                cursor,
                color,
              ),
              child: SizedBox(
                height: 80,
                width: double.infinity,
                child: data != null || window != null
                    ? null
                    : Center(
                        child: Text(
                          snapshot.connectionState == ConnectionState.waiting
                              ? 'Leyendo audio…'
                              : 'Onda no disponible',
                        ),
                      ),
              ),
            ),
          ),
        );
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: incoming ? [wave, header] : [header, wave],
        );
      },
    );
  }

  Widget stepControls(bool incoming) {
    final color = incoming
        ? Theme.of(context).colorScheme.tertiary
        : Theme.of(context).colorScheme.primary;
    return LayoutBuilder(
      builder: (context, bounds) => Wrap(
        spacing: 2,
        children: [
          for (var i = 0; i < MixPattern.steps; i++)
            SizedBox(
              width: math.max(44, (bounds.maxWidth - 14) / 8),
              child: TextButton(
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  backgroundColor: color.withValues(
                    alpha:
                        .08 +
                        .25 *
                            (incoming
                                ? pattern!.incoming[i]
                                : pattern!.outgoing[i]) /
                            100,
                  ),
                ),
                onPressed: () async {
                  final level = await showModalBottomSheet<int>(
                    context: context,
                    builder: (_) => SafeArea(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ListTile(
                            title: Text(
                              '${incoming ? 'Entrada' : 'Salida'} · Paso ${i + 1}',
                            ),
                          ),
                          for (final v in [0, 25, 50, 75, 100])
                            ListTile(
                              title: Text(v == 0 ? 'Silencio' : '$v %'),
                              selected:
                                  v ==
                                  (incoming
                                      ? pattern!.incoming[i]
                                      : pattern!.outgoing[i]),
                              onTap: () => Navigator.pop(context, v),
                            ),
                        ],
                      ),
                    ),
                  );
                  if (level != null && mounted && pattern != null) {
                    setState(() {
                      dirty = true;
                      preset = 'Personalizado';
                      pattern = pattern!.change(incoming, i, level);
                    });
                  }
                },
                child: Text(
                  '${incoming ? pattern!.incoming[i] : pattern!.outgoing[i]}%',
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget positionControl(Track track, bool incoming) {
    final cue = incoming ? entry : start;
    return Row(
      children: [
        Text(incoming ? 'Entrada' : 'Inicio del cruce'),
        Expanded(
          child: Slider(
            value: cue.toDouble(),
            max: math.max(1, limit(track)).toDouble(),
            onChanged: limit(track) == 0
                ? null
                : (v) => edit(() {
                    if (incoming) {
                      entry = v.round();
                    } else {
                      start = v.round();
                    }
                  }),
          ),
        ),
        Text(time(cue)),
      ],
    );
  }

  Future<void> move(int delta) async {
    final destination = index + delta;
    if (destination < 0 || destination >= widget.tracks.length - 1) return;
    if (dirty) await save();
    await stop();
    if (mounted) {
      setState(() {
        index = destination;
        error = null;
        load();
      });
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Editar mezcla')),
    bottomNavigationBar: maxSeconds < 1
        ? null
        : SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  OutlinedButton.icon(
                    icon: ThemeIcon(
                      previewing ? 'stop' : 'repeat',
                      previewing ? Icons.stop : Icons.loop,
                    ),
                    label: Text(
                      previewing ? 'Detener previa' : 'Escuchar en bucle',
                    ),
                    onPressed: () async {
                      if (previewing) {
                        await stop();
                        if (mounted) setState(() {});
                      } else {
                        await preview();
                      }
                    },
                  ),
                  FilledButton(
                    onPressed: dirty ? save : null,
                    child: const Text('Guardar mezcla'),
                  ),
                ],
              ),
            ),
          ),
    body: SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                tooltip: 'Transición anterior',
                onPressed: index > 0 ? () => move(-1) : null,
                icon: const Icon(Icons.chevron_left),
              ),
              Text('Transición ${index + 1} de ${widget.tracks.length - 1}'),
              IconButton(
                tooltip: 'Siguiente transición',
                onPressed: index + 2 < widget.tracks.length
                    ? () => move(1)
                    : null,
                icon: const Icon(Icons.chevron_right),
              ),
            ],
          ),
          if (maxSeconds < 1)
            const Text(
              'Se necesita la duración de ambas canciones para editar esta transición.',
            )
          else ...[
            deck(a, false),
            deck(b, true),
            FutureBuilder<MixOverview?>(
              future: overview(a),
              builder: (_, snapshot) {
                final period = (snapshot.data?.grid ?? 0) >> 16;
                return Wrap(
                  spacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    if (period > 0)
                      for (final count in [1, 2, 4, 8, 16])
                        ChoiceChip(
                          label: Text('$count comp.'),
                          selected: bars == count,
                          onSelected: period * 4 * count <= maxSeconds * 1000
                              ? (_) => length(period * 4 * count, count)
                              : null,
                        ),
                    ActionChip(
                      label: Text(
                        '${(durationMs / 1000).toStringAsFixed(1)} s',
                      ),
                      onPressed: () async {
                        final result = await showModalBottomSheet<int>(
                          context: context,
                          builder: (ctx) {
                            var value = (durationMs / 1000).round().clamp(
                              1,
                              maxSeconds,
                            );
                            return StatefulBuilder(
                              builder: (_, update) => SafeArea(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    ListTile(
                                      title: Text('Duración · $value s'),
                                    ),
                                    Slider(
                                      min: 1,
                                      max: math.max(2, maxSeconds).toDouble(),
                                      divisions: math.max(1, maxSeconds - 1),
                                      value: value.toDouble(),
                                      onChanged: maxSeconds <= 1
                                          ? null
                                          : (v) =>
                                                update(() => value = v.round()),
                                    ),
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(ctx, value),
                                      child: const Text('Aplicar'),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                        if (result != null && mounted) length(result * 1000, 0);
                      },
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 8),
            Text(
              'Transición completa',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (final name in MixStyle.presets.keys)
                    Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: ChoiceChip(
                        label: Text(name),
                        selected: preset == name,
                        onSelected: (_) => usePreset(name),
                      ),
                    ),
                ],
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SegmentedButton<String>(
                segments: [
                  for (final label in [
                    'Volumen',
                    'Ecualizador',
                    'Efectos',
                    'Posición',
                  ])
                    ButtonSegment(value: label, label: Text(label)),
                ],
                selected: {section},
                showSelectedIcon: false,
                onSelectionChanged: (v) => setState(() => section = v.first),
              ),
            ),
            if (section == 'Volumen') ...[
              Text(
                'Preajustes de volumen · ambas pistas',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              presetChoices(
                volumePresets,
                pattern == null ? (outShape, inShape, power) : null,
                (v) {
                  pattern = null;
                  outShape = v.$1;
                  inShape = v.$2;
                  power = v.$3;
                },
              ),
            ],
            if (section != 'Posición')
              Wrap(
                spacing: 8,
                children: [
                  for (final inLane in [false, true])
                    ChoiceChip(
                      label: Text(inLane ? 'Entrada' : 'Salida'),
                      selected: incomingLane == inLane,
                      onSelected: (_) => setState(() => incomingLane = inLane),
                    ),
                ],
              ),
            if (section == 'Volumen') ...[
              SwitchListTile(
                title: const Text('Volumen por pasos'),
                value: pattern != null,
                onChanged: (on) => edit(() {
                  preset = 'Personalizado';
                  pattern = on ? MixPattern.alternating() : null;
                }),
              ),
              if (pattern == null)
                SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(value: false, label: Text('Lineal')),
                    ButtonSegment(
                      value: true,
                      label: Text('Potencia constante'),
                    ),
                  ],
                  selected: {power},
                  onSelectionChanged: (v) => edit(() {
                    preset = 'Personalizado';
                    power = v.first;
                  }),
                ),
            ],
            if (section == 'Volumen' && pattern == null) ...[
              Text(incomingLane ? 'Curva de entrada' : 'Curva de salida'),
              Slider(
                min: -2,
                max: 2,
                divisions: 16,
                value: math.log(incomingLane ? inShape : outShape) / math.ln2,
                onChanged: (v) => setState(() {
                  dirty = true;
                  preset = 'Personalizado';
                  final shape = math.pow(2, v).toDouble();
                  if (incomingLane) {
                    inShape = shape;
                  } else {
                    outShape = shape;
                  }
                }),
              ),
            ],
            if (section == 'Volumen' && pattern != null)
              stepControls(incomingLane),
            if (section == 'Posición') ...[
              positionControl(a, false),
              positionControl(b, true),
            ],
            if (section == 'Ecualizador') ...[
              Text(
                'Preajustes de ecualizador',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              presetChoices(
                eqPresets,
                (selectedTone.low, selectedTone.mid, selectedTone.high),
                (v) {
                  applyLaneTone(
                    MixTone(
                      low: v.$1,
                      mid: v.$2,
                      high: v.$3,
                      sweep: selectedTone.sweep,
                    ),
                  );
                },
              ),
              Wrap(
                spacing: 6,
                children: [
                  for (final (i, label) in [
                    'Graves',
                    'Medios',
                    'Agudos',
                  ].indexed)
                    ChoiceChip(
                      label: Text(label),
                      selected: eqBand == i,
                      onSelected: (_) => setState(() => eqBand = i),
                    ),
                ],
              ),
              Text('${selectedTone.values[eqBand]} dB'),
              Slider(
                min: -12,
                max: 12,
                divisions: 24,
                value: selectedTone.values[eqBand].toDouble(),
                onChanged: (v) => setTone(eqBand, v.round()),
              ),
            ],
            if (section == 'Efectos') ...[
              Text(
                'Preajustes de efectos',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              presetChoices(
                effectPresets,
                selectedTone.sweep,
                (v) => applyLaneTone(selectedTone.change(3, v)),
              ),
              Text(
                selectedTone.sweep == 0
                    ? 'Sin filtro'
                    : selectedTone.sweep < 0
                    ? 'Pasa-bajo · ${-selectedTone.sweep} %'
                    : 'Pasa-alto · ${selectedTone.sweep} %',
              ),
              Slider(
                min: -100,
                max: 100,
                divisions: 40,
                value: selectedTone.sweep.toDouble(),
                onChanged: (v) => setTone(3, v.round()),
              ),
            ],
            const SizedBox(height: 12),
            TextButton(
              onPressed: () async {
                await stop();
                await widget.audio.resetTransition(a, b);
                if (widget.playlist == null) await widget.audio.setMixer(true);
                if (mounted) setState(load);
              },
              child: const Text('Usar automático'),
            ),
            if (error != null) Text(error!),
          ],
        ],
      ),
    ),
  );
}

class _Wave extends CustomPainter {
  _Wave(
    this.data,
    this.window,
    this.length,
    this.cue,
    this.durationMs,
    this.incoming,
    this.power,
    this.pattern,
    this.shape,
    this.toneLevel,
    this.cursor,
    this.color,
  );
  final MixOverview? data;
  final _Window? window;
  final int length, cue, durationMs;
  final bool incoming, power;
  final MixPattern? pattern;
  final double shape;
  final double? toneLevel, cursor;
  final Color color;
  @override
  void paint(Canvas canvas, Size size) {
    final span = durationMs + 4000;
    double x(num t) => (t + 2000) * size.width / span;
    final paint = Paint()..color = color.withValues(alpha: .08);
    canvas.drawRect(Offset.zero & size, paint);
    canvas.drawRect(
      Rect.fromLTRB(x(0), 0, x(durationMs), size.height),
      paint..color = color.withValues(alpha: .16),
    );
    final overview = data;
    if (length <= 0) return;
    final grid = overview?.grid ?? 0;
    final period = grid >> 16, phase = grid & 65535;
    if (period > 0) {
      final first = (phase - cue + 2000) % period - 2000;
      for (int t = first; t < span - 2000; t += period) {
        canvas.drawLine(
          Offset(x(t), 0),
          Offset(x(t), size.height),
          paint..color = color.withValues(alpha: .28),
        );
      }
    }
    final peaks = overview?.peaks ?? window?.peaks;
    final waveStart = window?.start ?? 0;
    final waveLength = window == null ? length : window!.end - waveStart;
    final curve = Path();
    for (int px = 0; px < size.width; px++) {
      final t = px * span / size.width - 2000;
      final bin = ((cue + t - waveStart) / waveLength * (peaks?.length ?? 0))
          .floor();
      if (peaks != null && bin >= 0 && bin < peaks.length) {
        final h = peaks[bin] / 255 * size.height * .45;
        canvas.drawLine(
          Offset(px.toDouble(), size.height / 2 - h),
          Offset(px.toDouble(), size.height / 2 + h),
          paint..color = color.withValues(alpha: .65),
        );
      }
      final f = (t / (durationMs)).clamp(0.0, 1.0);
      final gain = mixGain(incoming, f, power, pattern, shape);
      final level = toneLevel == null
          ? gain
          : .5 + .5 * toneLevel! * (incoming ? 1 - f : f);
      final y = 3 + (1 - level) * (size.height - 6);
      if (px == 0) {
        curve.moveTo(0, y);
      } else {
        curve.lineTo(px.toDouble(), y);
      }
    }
    canvas.drawPath(
      curve,
      paint
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
    if (cursor != null) {
      canvas.drawLine(
        Offset(x(cursor!), 0),
        Offset(x(cursor!), size.height),
        paint..color = Colors.white,
      );
    }
  }

  @override
  bool shouldRepaint(_Wave old) =>
      shape != old.shape ||
      toneLevel != old.toneLevel ||
      pattern != old.pattern ||
      data != old.data ||
      window != old.window ||
      length != old.length ||
      cue != old.cue ||
      durationMs != old.durationMs ||
      cursor != old.cursor ||
      power != old.power ||
      color != old.color ||
      incoming != old.incoming;
}
