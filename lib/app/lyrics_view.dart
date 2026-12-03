import '../themes/theme_library.dart';

import 'dart:typed_data';
import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollDirection;
import 'package:path_provider/path_provider.dart';
import 'package:crypto/crypto.dart';

import '../domain/lyrics.dart';
import '../playback/music_handler.dart';
import '../lyrics/lyrics_controller.dart';
import 'lyric_stage.dart';

class LyricsView extends StatefulWidget {
  const LyricsView({
    super.key,
    required this.audio,
    this.directory,
    this.controller,
    this.loadCover,
    this.animate = true,
    this.motion = 'Original RP',
  });
  final MusicHandler audio;
  final Future<Directory> Function()? directory;
  final LyricsController? controller;
  final Future<Uint8List?> Function(String)? loadCover;
  final String motion;
  final bool animate;
  @override
  State<LyricsView> createState() => _LyricsViewState();
}

class _LyricsViewState extends State<LyricsView> {
  @override
  void initState() {
    super.initState();
    widget.controller?.addListener(refresh);
  }

  void refresh() {
    if (!mounted || trackId == null) return;
    final controller = widget.controller!;
    final value = controller.values[trackId];
    setState(() {
      error = controller.errors[trackId];
      fetching = controller.pending.containsKey(trackId);
    });
    if (!identical(value, lyrics)) setLyrics(value);
  }

  bool scene = false, chrome = true, following = true;
  bool locked = false;
  Lyrics? lyrics;
  Future<Uint8List?>? cover;
  String? trackId, error;
  int generation = 0, active = -2;
  final scroll = ScrollController();
  bool headerHidden = false;
  final keys = <GlobalKey>[];
  bool get reduceMotion =>
      !widget.animate || MediaQuery.disableAnimationsOf(context);

  Duration? readPlayingPosition() {
    final player = widget.audio.player;
    return player.playing ? player.position : null;
  }

  Future<File> file(String id) async {
    final root =
        await (widget.directory?.call() ?? getApplicationSupportDirectory());
    return File('${root.path}/lyrics/${sha256.convert(utf8.encode(id))}.lrc');
  }

  Future<void> load(String id) async {
    final current = ++generation;
    try {
      final controller = widget.controller;
      if (controller != null) {
        final track = widget.audio.tracks.where((t) => t.id == id).firstOrNull;
        if (track != null) await controller.ensure(track);
        if (mounted && current == generation) refresh();
        return;
      }
      final target = await file(id);
      final text = await target.exists() ? await target.readAsString() : '';
      if (!mounted || current != generation) return;
      setLyrics(text.isEmpty ? null : Lyrics.parse(text));
    } catch (_) {
      if (mounted && current == generation) {
        setState(() => error = 'No se pudo leer la letra guardada.');
      }
    }
  }

  void setLyrics(Lyrics? value) {
    setState(() {
      lyrics = value;
      active = -2;
      keys.clear();
      keys.addAll(List.generate(value?.lines.length ?? 0, (_) => GlobalKey()));
    });
  }

  bool get canImport {
    final id = trackId;
    return id != null && (widget.controller?.canImport(id) ?? true);
  }

  Future<void> import() async {
    final id = trackId;
    if (id == null || !canImport) return;
    final current = ++generation;
    try {
      final picked = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: ['lrc', 'txt'],
      );
      if (picked == null || !mounted || current != generation) return;
      final length = await picked.length();
      if (length == null || length > 262144) {
        throw const FormatException(
          'El archivo supera 256 KB o no se pudo leer.',
        );
      }
      final bytes = await picked.readAsBytes();
      if (bytes.length > 262144) {
        throw const FormatException('El archivo supera 256 KB.');
      }
      final text = utf8.decode(bytes).replaceFirst('\ufeff', '');
      final value = Lyrics.parse(text);
      if (text.trim().isEmpty) {
        throw const FormatException('El archivo está vacío.');
      }
      if (!mounted || current != generation || !canImport) return;
      if (widget.controller != null) {
        await widget.controller!.save(id, text);
        if (mounted && current == generation) setLyrics(value);
        return;
      }
      final target = await file(id);
      await target.parent.create(recursive: true);
      await target.writeAsString(text, flush: true);
      if (!mounted || current != generation) return;
      setState(() => error = null);
      setLyrics(value);
    } catch (e) {
      if (mounted && current == generation) {
        setState(
          () => error = e is FormatException
              ? e.message.toString()
              : 'No se pudo importar la letra.',
        );
      }
    }
  }

  bool fetching = false;
  @override
  void dispose() {
    widget.controller?.removeListener(refresh);
    generation++;
    scroll.dispose();
    super.dispose();
  }

  ImageProvider? songCover(Uint8List? bytes, Uri? uri) {
    if (bytes != null) return ResizeImage(MemoryImage(bytes), width: 256);
    if (uri?.scheme == 'file') {
      return ResizeImage(FileImage(File.fromUri(uri!)), width: 256);
    }
    return null;
  }

  Widget lockButton() => IconButton(
    tooltip: locked ? 'Desbloquear letra' : 'Bloquear letra',
    isSelected: locked,
    icon: const Icon(Icons.lock_open_rounded),
    selectedIcon: const Icon(Icons.lock_rounded),
    onPressed: () => setState(() {
      locked = !locked;
      if (locked) {
        following = true;
        active = -2;
        headerHidden = false;
      }
    }),
  );

  Widget synchronized(Duration position) {
    final selected = lyrics!.activeAt(position);
    if (selected != active) {
      active = selected;
      final expected = generation;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted ||
            !following ||
            expected != generation ||
            selected != active ||
            selected < 0 ||
            selected >= keys.length) {
          return;
        }
        final target = keys[selected].currentContext;
        if (target != null) {
          Scrollable.ensureVisible(
            target,
            alignment: .42,
            duration: reduceMotion
                ? Duration.zero
                : const Duration(milliseconds: 480),
            curve: Curves.easeOutCubic,
          );
        }
      });
    }
    return Stack(
      children: [
        NotificationListener<UserScrollNotification>(
          onNotification: (event) {
            if (!locked &&
                event.direction != ScrollDirection.idle &&
                following) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted && !locked) setState(() => following = false);
              });
            }
            return false;
          },
          child: ShaderMask(
            blendMode: BlendMode.dstIn,
            shaderCallback: (rect) => const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                Colors.white,
                Colors.white,
                Colors.transparent,
              ],
              stops: [0, .08, .90, 1],
            ).createShader(rect),
            child: SingleChildScrollView(
              controller: scroll,
              physics: locked
                  ? const NeverScrollableScrollPhysics()
                  : const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 48, 16, 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < lyrics!.lines.length; i++)
                    RepaintBoundary(
                      child: AnimatedContainer(
                        key: keys[i],
                        duration: reduceMotion
                            ? Duration.zero
                            : const Duration(milliseconds: 420),
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          color: i == selected
                              ? Theme.of(context).colorScheme.primary
                                    .withValues(alpha: .055)
                              : Colors.transparent,
                        ),
                        child: Material(
                          type: MaterialType.transparency,
                          child: ListTile(
                            selected: i == selected,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                            ),
                            title: LyricPhrase(
                              line: lyrics!.lines[i],
                              motion: widget.motion,
                              end:
                                  lyrics!.lines.elementAtOrNull(i + 1)?.time ??
                                  widget.audio.player.duration,
                              position: i < selected
                                  ? lyrics!.lines[i + 1].time
                                  : i == selected
                                  ? position
                                  : Duration.zero,
                              active: i == selected,
                              blurInactive: following && selected >= 0,
                              animate: widget.animate,
                              readPlayingPosition: readPlayingPosition,
                            ),
                            onTap: locked
                                ? null
                                : () =>
                                      widget.audio.seek(lyrics!.lines[i].time),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
        if (!following)
          Positioned(
            bottom: 16,
            left: 0,
            right: 0,
            child: Center(
              child: FilledButton.tonalIcon(
                onPressed: () => setState(() {
                  following = true;
                  active = -2;
                }),
                icon: const Icon(Icons.my_location),
                label: const Text('Seguir canción'),
              ),
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) => StreamBuilder(
    stream: widget.audio.mediaItem,
    initialData: widget.audio.mediaItem.value,
    builder: (context, snapshot) {
      final item = snapshot.data;
      if (trackId != item?.id) {
        trackId = item?.id;
        cover = item == null || item.id.startsWith('rpmusic-source:')
            ? null
            : widget.loadCover?.call(item.id);
        lyrics = null;
        fetching = false;
        error = null;
        active = -2;
        following = true;
        headerHidden = false;
        generation++;
        keys.clear();
        final expectedId = trackId;
        if (expectedId != null) {
          Future.microtask(() {
            if (mounted && trackId == expectedId) load(expectedId);
          });
        }
      }
      final timed = lyrics?.lines.isNotEmpty == true;
      final toolbar = AppBar(
        primary: false,
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        title: const Text('Letras'),
        actions: [
          if (timed) lockButton(),
          if (timed)
            IconButton(
              tooltip: 'Abrir escena',
              onPressed: () => setState(() {
                scene = true;
                chrome = true;
                active = -2;
                following = true;
              }),
              icon: const Icon(Icons.fullscreen_rounded),
            ),
          if (canImport)
            IconButton(
              tooltip: 'Importar LRC o TXT',
              onPressed: import,
              icon: const Icon(Icons.file_open_outlined),
            ),
        ],
      );
      return Scaffold(
        body: SafeArea(
          child: FutureBuilder<Uint8List?>(
            key: ValueKey(item?.id),
            future: cover,
            builder: (context, image) => StreamBuilder<Duration>(
              stream: widget.audio.positionStream,
              initialData: widget.audio.player.position,
              builder: (context, position) => LyricBackdrop(
                position: position.data ?? Duration.zero,
                animate: widget.animate,
                cover: songCover(image.data, item?.artUri),
                child: scene && timed
                    ? GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => setState(() => chrome = !chrome),
                        child: Stack(
                          children: [
                            Positioned.fill(
                              child: AnimatedPadding(
                                duration: reduceMotion
                                    ? Duration.zero
                                    : const Duration(milliseconds: 230),
                                curve: Curves.easeInOutCubic,
                                padding: EdgeInsets.only(
                                  top: chrome ? 64 : 16,
                                  bottom: chrome ? 80 : 16,
                                ),
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 24,
                                        vertical: 12,
                                      ),
                                      child: LyricSongHeader(
                                        title: item?.title ?? 'Sin canción',
                                        artist: item?.artist ?? '',
                                        cover: songCover(
                                          image.data,
                                          item?.artUri,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: synchronized(
                                        position.data ?? Duration.zero,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            if (chrome)
                              Positioned(
                                top: 8,
                                left: 12,
                                right: 12,
                                child: Row(
                                  children: [
                                    IconButton(
                                      tooltip: 'Salir de escena',
                                      onPressed: () => setState(() {
                                        scene = false;
                                        active = -2;
                                        following = true;
                                      }),
                                      icon: const Icon(
                                        Icons.fullscreen_exit_rounded,
                                      ),
                                    ),
                                    lockButton(),
                                    const Spacer(),
                                    const Flexible(
                                      child: Text(
                                        'Toca el fondo para ocultar controles',
                                        style: TextStyle(fontSize: 11),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            if (chrome)
                              Positioned(
                                bottom: 16,
                                left: 0,
                                right: 0,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    IconButton(
                                      tooltip: 'Anterior',
                                      onPressed: widget.audio.skipToPrevious,
                                      icon: const ThemeIcon(
                                        'previous',
                                        Icons.skip_previous,
                                      ),
                                    ),
                                    StreamBuilder(
                                      stream: widget.audio.playerStateStream,
                                      initialData:
                                          widget.audio.player.playerState,
                                      builder: (context, _) =>
                                          IconButton.filled(
                                            tooltip: widget.audio.player.playing
                                                ? 'Pausar'
                                                : 'Reproducir',
                                            onPressed: () =>
                                                widget.audio.player.playing
                                                ? widget.audio.pause()
                                                : widget.audio.play(),
                                            icon: Icon(
                                              widget.audio.player.playing
                                                  ? Icons.pause
                                                  : Icons.play_arrow,
                                            ),
                                          ),
                                    ),
                                    IconButton(
                                      tooltip: 'Siguiente',
                                      onPressed: widget.audio.skipToNext,
                                      icon: const ThemeIcon(
                                        'next',
                                        Icons.skip_next,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      )
                    : NotificationListener<UserScrollNotification>(
                        onNotification: (event) {
                          if ((!timed || !locked) &&
                              event.depth == 0 &&
                              event.metrics.axis == Axis.vertical &&
                              event.direction != ScrollDirection.idle) {
                            final hide =
                                event.direction == ScrollDirection.reverse &&
                                event.metrics.maxScrollExtent >
                                    event.metrics.minScrollExtent;
                            if (hide != headerHidden) {
                              setState(() => headerHidden = hide);
                            }
                          }
                          return false;
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            AnimatedCrossFade(
                              duration: reduceMotion
                                  ? Duration.zero
                                  : const Duration(milliseconds: 230),
                              sizeCurve: Curves.easeInOut,
                              crossFadeState: headerHidden
                                  ? CrossFadeState.showSecond
                                  : CrossFadeState.showFirst,
                              firstChild: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  SizedBox(
                                    height: toolbar.preferredSize.height,
                                    child: toolbar,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.fromLTRB(
                                      24,
                                      12,
                                      24,
                                      8,
                                    ),
                                    child: LyricSongHeader(
                                      title: item?.title ?? 'Sin canción',
                                      artist: item?.artist ?? '',
                                      cover: songCover(
                                        image.data,
                                        item?.artUri,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              secondChild: const SizedBox(
                                width: double.infinity,
                              ),
                            ),
                            if (error != null)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                ),
                                child: Text(error!),
                              ),
                            if (fetching) const LinearProgressIndicator(),
                            Expanded(
                              child: lyrics == null
                                  ? Center(
                                      child: Padding(
                                        padding: const EdgeInsets.all(24),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              canImport
                                                  ? 'Importa una letra en formato LRC o TXT.'
                                                  : fetching
                                                  ? 'Buscando letra…'
                                                  : 'No hay letra disponible.',
                                            ),
                                            if (canImport) ...[
                                              const SizedBox(height: 16),
                                              FilledButton.icon(
                                                onPressed: import,
                                                icon: const Icon(
                                                  Icons.file_open_outlined,
                                                ),
                                                label: const Text(
                                                  'Importar letra',
                                                ),
                                              ),
                                            ],
                                          ],
                                        ),
                                      ),
                                    )
                                  : timed
                                  ? synchronized(position.data ?? Duration.zero)
                                  : SingleChildScrollView(
                                      physics:
                                          const AlwaysScrollableScrollPhysics(),
                                      padding: const EdgeInsets.all(24),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                        children: [
                                          Text(
                                            'Esta copia no incluye tiempos de sincronización.',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall,
                                          ),
                                          const SizedBox(height: 20),
                                          SelectableText(
                                            lyrics!.plain,
                                            style: const TextStyle(
                                              fontFamily: 'Plus Jakarta Sans',
                                              fontSize: 25,
                                              height: 1.6,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                            ),
                          ],
                        ),
                      ),
              ),
            ),
          ),
        ),
      );
    },
  );
}
