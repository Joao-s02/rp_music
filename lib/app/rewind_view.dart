import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';

import '../artists/artist_portraits.dart';
import '../domain/track.dart';
import '../playback/listening_stats.dart';
import 'library_controller.dart';
import 'music_app.dart' show Artwork;
import 'settings_section.dart';

class RewindHistory extends StatelessWidget {
  const RewindHistory({
    super.key,
    required this.stats,
    required this.library,
    required this.now,
  });
  final ListeningStats stats;
  final LibraryController library;
  final DateTime now;
  @override
  Widget build(BuildContext context) {
    final years =
        stats.rewindDays
            .map((d) => d.year)
            .toSet()
            .where((year) => !now.isBefore(DateTime(year, 12, 31)))
            .toList()
          ..sort((a, b) => b.compareTo(a));
    return SettingsSection(
      title: 'RP Rewind',
      children: [
        if (years.isEmpty)
          ListTile(
            leading: const Icon(Icons.auto_awesome),
            title: Text(
              now.isBefore(DateTime(2026, 12, 31))
                  ? 'Tu Rewind llega el 31 de diciembre'
                  : 'Todavía no hay un Rewind disponible',
            ),
            subtitle: const Text(
              'Tu resumen se prepara con las escuchas guardadas en este dispositivo.',
            ),
          ),
        for (final year in years)
          ListTile(
            title: Text('Tu RP Rewind $year'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () async {
              const system = MethodChannel('rp_music/system');
              if (Platform.isAndroid) {
                await system.invokeMethod<void>('playerImmersive', true);
              }
              try {
                if (!context.mounted) return;
                await Navigator.of(context).push<void>(
                  MaterialPageRoute(
                    builder: (_) =>
                        RewindView(year: year, library: library, stats: stats),
                  ),
                );
              } finally {
                if (Platform.isAndroid) {
                  await system.invokeMethod<void>('playerImmersive', false);
                }
              }
            },
          ),
      ],
    );
  }
}

class RewindView extends StatefulWidget {
  const RewindView({
    super.key,
    required this.year,
    required this.stats,
    required this.library,
  });
  final int year;
  final ListeningStats stats;
  final LibraryController library;
  @override
  State<RewindView> createState() => _RewindViewState();
}

class _RewindViewState extends State<RewindView> {
  late final days = widget.stats.rewindDays
      .where((d) => d.year == widget.year)
      .toList();
  late final ranked = widget.stats.tracksFor(days)
    ..sort((a, b) {
      final n = b.track.count.compareTo(a.track.count);
      return n != 0 ? n : a.track.title.compareTo(b.track.title);
    });
  late final minutes = widget.stats
      .playbackBetween(DateTime(widget.year), DateTime(widget.year, 12, 31))
      .inMinutes;
  late final artists = <String, int>{};
  final names = <String, String>{};
  final months = <int, int>{};
  final genres = <String, int>{};
  late final List<String> top;
  late final String detail;
  final boundary = GlobalKey();
  final pages = PageController();
  int index = 0;
  int height = 1920;
  Color? coverColor;
  bool auto = true;
  bool busy = false;
  String date(DateTime d) => '${d.day}/${d.month}';
  @override
  void initState() {
    super.initState();
    for (final item in ranked) {
      final track =
          widget.library.trackById(item.id) ??
          Track(
            id: item.id,
            folder: '.',
            artist: item.track.artist,
            title: item.track.title,
          );
      for (final artist in track.artists) {
        final key = Track.artistKey(artist);
        names[key] = artist;
        artists.update(
          key,
          (count) => count + item.track.count,
          ifAbsent: () => item.track.count,
        );
      }
      if (track.genre.isNotEmpty) {
        genres.update(
          track.genre,
          (n) => n + item.track.count,
          ifAbsent: () => item.track.count,
        );
      }
    }
    top = artists.keys.toList()
      ..sort((a, b) {
        final n = artists[b]!.compareTo(artists[a]!);
        return n != 0 ? n : a.compareTo(b);
      });
    var run = 0, longest = 0;
    DateTime? previous, bestDay;
    int peak = -1;
    for (final day in days) {
      final ms = widget.stats.playbackBetween(day, day).inMilliseconds;
      months.update(day.month, (n) => n + ms, ifAbsent: () => ms);
      if (ms > peak) {
        peak = ms;
        bestDay = day;
      }
      run = previous != null && day.difference(previous).inDays == 1
          ? run + 1
          : 1;
      longest = math.max(run, longest);
      previous = day;
    }
    final month = months.entries
        .where((e) => e.value > 0)
        .fold<MapEntry<int, int>?>(
          null,
          (a, b) => a == null || b.value > a.value ? b : a,
        )
        ?.key;
    final genre = genres.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    detail = [
      '${ranked.length} canciones · ${artists.length} artistas',
      'Mejor racha · $longest días',
      if (peak > 0 && bestDay != null) 'Día más activo · ${date(bestDay)}',
      if (month != null) 'Mes más activo · $month/${widget.year}',
      if (genre.isNotEmpty) 'Género más escuchado · ${genre.first.key}',
    ].join('\n');
    if (ranked.isNotEmpty) {
      widget.library.coverPalette(ranked.first.id).then((colors) {
        if (mounted) setState(() => coverColor = colors.firstOrNull);
      });
    }
  }

  @override
  void dispose() {
    pages.dispose();
    super.dispose();
  }

  Widget slide(String label, String value, {Widget? image}) => Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (image != null)
            Padding(padding: const EdgeInsets.only(bottom: 20), child: image),
          Text(
            label,
            style: Theme.of(context).textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    ),
  );

  Widget card() {
    final accent = auto
        ? coverColor ?? const Color(0xff647988)
        : const Color(0xff444958);
    final hero = ranked.firstOrNull;
    final square = height == 1080;
    final cover = hero == null
        ? const Icon(Icons.album, size: 200, color: Colors.white)
        : Artwork(
            id: hero.id,
            library: widget.library,
            size: square ? 320 : 440,
            cornerRadius: 24,
          );
    return RepaintBoundary(
      key: boundary,
      child: SizedBox(
        width: 1080,
        height: height.toDouble(),
        child: ColoredBox(
          color: Color.alphaBlend(Colors.black.withValues(alpha: .58), accent),
          child: Padding(
            padding: const EdgeInsets.all(64),
            child: DefaultTextStyle(
              style: const TextStyle(
                fontSize: 44,
                color: Colors.white,
                height: 1.2,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        'assets/branding/rp-music-variant-a.png',
                        width: 66,
                        height: 66,
                      ),
                      const SizedBox(width: 20),
                      Text('RP Rewind ${widget.year}'),
                    ],
                  ),
                  if (!square)
                    Align(
                      alignment: height == 1920
                          ? Alignment.center
                          : Alignment.centerRight,
                      child: cover,
                    ),
                  Row(
                    children: [
                      if (square) ...[cover, const SizedBox(width: 38)],
                      Expanded(
                        child: Text(
                          '$minutes min',
                          style: TextStyle(
                            fontSize: square ? 86 : 120,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (hero != null)
                        Text(
                          hero.track.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 66,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      if (top.isNotEmpty)
                        Text(
                          'Artista del año · ${names[top.first]}',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                    ],
                  ),
                  Text(
                    'Desde el ${date(days.first)} · ${widget.library.profileName.isEmpty ? 'Mi año musical' : widget.library.profileName}',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> export(bool share) async {
    setState(() => busy = true);
    try {
      await WidgetsBinding.instance.endOfFrame;
      final render =
          boundary.currentContext!.findRenderObject() as RenderRepaintBoundary;
      final image = await render.toImage(pixelRatio: 1);
      late final Uint8List bytes;
      try {
        bytes = (await image.toByteData(format: ui.ImageByteFormat.png))!.buffer
            .asUint8List();
      } finally {
        image.dispose();
      }
      if (share && Platform.isWindows) {
        await const MethodChannel('rp_music/desktop')
            .invokeMethod<void>('shareRewind', bytes);
      } else if (share) {
        await const MethodChannel('rp_music/system')
            .invokeMethod<void>('shareRewind', {'bytes': bytes});
      } else {
        await FilePicker.saveFile(
          fileName: 'RP-Rewind-${widget.year}-$height.png',
          bytes: bytes,
          mimeType: 'image/png',
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No se pudo exportar el Rewind.')),
        );
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final first = ranked.firstOrNull;
    final winner = top.firstOrNull;
    final slides = [
      slide(
        'RP Rewind ${widget.year}',
        '${widget.library.profileName.isEmpty ? 'Tu año musical' : widget.library.profileName}\nEscuchas desde el ${date(days.first)}',
      ),
      slide('Tiempo de escucha', '$minutes minutos'),
      if (first != null)
        slide(
          'Tu canción del año',
          first.track.title,
          image: Artwork(id: first.id, library: widget.library, size: 180),
        ),
      if (winner != null)
        slide(
          'Tu artista del año',
          names[winner]!,
          image: widget.library.artistPhotosEnabled
              ? ArtistPhoto(
                  artist: names[winner]!,
                  cachedOnly: true,
                  portraits: widget.library.portraits,
                )
              : null,
        ),
      if (first != null)
        slide(
          'Top 5 de canciones',
          ranked
              .take(5)
              .indexed
              .map((e) => '${e.$1 + 1}. ${e.$2.track.title}')
              .join('\n'),
        ),
      if (winner != null)
        slide(
          'Top 5 de artistas',
          top
              .take(5)
              .indexed
              .map((e) => '${e.$1 + 1}. ${names[e.$2]}')
              .join('\n'),
        ),
      slide('Así escuchaste', detail),
      Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: FittedBox(child: card()),
            ),
          ),
          Wrap(
            alignment: WrapAlignment.center,
            children: [
              for (final entry in {
                1920: 'Historia',
                1080: 'Cuadrado',
                1350: 'Vertical',
              }.entries)
                ChoiceChip(
                  label: Text(entry.value),
                  selected: height == entry.key,
                  onSelected: busy
                      ? null
                      : (_) => setState(() => height = entry.key),
                ),
            ],
          ),
          SwitchListTile(
            title: const Text('Color de la carátula'),
            value: auto,
            onChanged: busy ? null : (v) => setState(() => auto = v),
          ),
          Wrap(
            children: [
              TextButton.icon(
                onPressed: busy ? null : () => export(false),
                icon: const Icon(Icons.download),
                label: const Text('Guardar PNG'),
              ),
              if (Platform.isAndroid || Platform.isWindows)
                TextButton.icon(
                  onPressed: busy ? null : () => export(true),
                  icon: const Icon(Icons.share),
                  label: const Text('Compartir'),
                ),
            ],
          ),
        ],
      ),
    ];
    return Scaffold(
      appBar: AppBar(title: Text('RP Rewind ${widget.year}')),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: pages,
                onPageChanged: (v) => setState(() => index = v),
                children: slides,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  icon: const Icon(Icons.chevron_left),
                  onPressed: index == 0 ? null : () => move(index - 1),
                ),
                Text('${index + 1} / ${slides.length}'),
                IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed: index + 1 == slides.length
                      ? null
                      : () => move(index + 1),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void move(int page) {
    if (widget.library.animateTabChanges &&
        !MediaQuery.disableAnimationsOf(context)) {
      pages.animateToPage(
        page,
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOut,
      );
    } else {
      pages.jumpToPage(page);
    }
  }
}
