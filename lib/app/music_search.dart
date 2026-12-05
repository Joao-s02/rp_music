import 'package:flutter/material.dart';

import '../domain/track.dart';
import 'library_controller.dart';
import 'music_app.dart' show Artwork;

final _combiningAccents = RegExp(r'[\u0300\u0301\u0308]');

String searchKey(String value) => value
    .trim()
    .toLowerCase()
    .replaceAll('á', 'a')
    .replaceAll('é', 'e')
    .replaceAll('í', 'i')
    .replaceAll('ó', 'o')
    .replaceAll('ú', 'u')
    .replaceAll('ü', 'u')
    .replaceAll(_combiningAccents, '');

class MusicResults extends StatefulWidget {
  const MusicResults({
    super.key,
    required this.library,
    required this.query,
    required this.repeat,
    required this.open,
    required this.play,
    required this.menu,
  });
  final LibraryController library;
  final String query;
  final ValueChanged<String> repeat;
  final void Function(int, String) open;
  final void Function(List<Track>, int) play;
  final ValueChanged<Track> menu;
  @override
  State<MusicResults> createState() => _MusicResultsState();
}

class _MusicResultsState extends State<MusicResults> {
  final expanded = <String>{};
  @override
  Widget build(BuildContext context) {
    final library = widget.library;
    final query = widget.query;
    if (query.isEmpty) {
      return ListView(
        children: [
          if (library.recentSearches.isNotEmpty) ...[
            ListTile(
              title: const Text('Búsquedas recientes'),
              trailing: TextButton(
                onPressed: library.clearSearches,
                child: const Text('Borrar historial'),
              ),
            ),
            for (final term in library.recentSearches)
              ListTile(
                leading: const Icon(Icons.history),
                title: Text(term),
                onTap: () => widget.repeat(term),
              ),
          ] else
            const ListTile(
              title: Text('Busca canciones, artistas, álbumes o listas'),
            ),
        ],
      );
    }
    final words = query.split(RegExp(r'\s+'));
    bool matches(String value) => words.every(searchKey(value).contains);
    final songs = <Track>[];
    final artists = <String, String>{};
    final albums = <String, Track>{};
    for (final t in library.tracks) {
      if (matches('${t.title} ${t.artist} ${t.album} ${t.folder}')) {
        songs.add(t);
      }
      if (matches(t.artist)) {
        for (final artist in t.artists) {
          if (matches(artist)) artists[Track.artistKey(artist)] = artist;
        }
      }
      if (matches('${t.album} ${t.albumArtist}')) albums[t.albumKey] = t;
    }
    final names = artists.values.toList()..sort();
    final records = albums.values.toList()
      ..sort((a, b) => a.album.compareTo(b.album));
    final lists = library.playlists.keys.where(matches).toList()..sort();
    final sections = <Widget>[];
    void section(String title, int count, Widget Function(int) tile) {
      if (count == 0) return;
      final all = expanded.contains(title);
      sections.add(
        SliverToBoxAdapter(
          child: ListTile(
            title: Text(
              title,
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            trailing: count <= 4
                ? null
                : TextButton(
                    onPressed: () => setState(() {
                      if (all) {
                        expanded.remove(title);
                      } else {
                        expanded.add(title);
                      }
                    }),
                    child: Text(all ? 'Ver menos' : 'Ver todo ($count)'),
                  ),
          ),
        ),
      );
      sections.add(
        SliverList.builder(
          itemCount: all || count <= 4 ? count : 4,
          itemBuilder: (_, i) => tile(i),
        ),
      );
    }

    section('Canciones', songs.length, (i) {
      final t = songs[i];
      return ListTile(
        leading: Artwork(id: t.id, library: library),
        title: Text(t.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(t.artist, maxLines: 1, overflow: TextOverflow.ellipsis),
        onTap: () => widget.play(songs, i),
        onLongPress: () => widget.menu(t),
        trailing: PopupMenuButton<String>(
          tooltip: 'Opciones de la canción',
          icon: const Icon(Icons.more_horiz),
          itemBuilder: (_) => [
            PopupMenuItem(
              value: 'album',
              child: Text('Ir al álbum · ${t.album}'),
            ),
            for (final artist in t.artists)
              PopupMenuItem(
                value: 'artist:$artist',
                child: Text('Ir al artista · $artist'),
              ),
            const PopupMenuItem(value: 'more', child: Text('Más opciones')),
          ],
          onSelected: (action) {
            if (action == 'album') {
              widget.open(1, t.albumKey);
            } else if (action.startsWith('artist:')) {
              widget.open(2, action.substring(7));
            } else {
              widget.menu(t);
            }
          },
        ),
      );
    });
    section(
      'Artistas',
      names.length,
      (i) => ListTile(
        leading: const Icon(Icons.person_outline),
        title: Text(names[i]),
        onTap: () => widget.open(2, names[i]),
      ),
    );
    section(
      'Álbumes',
      records.length,
      (i) => ListTile(
        leading: Artwork(id: records[i].id, library: library),
        title: Text(records[i].album),
        subtitle: Text(
          records[i].albumArtist.isEmpty
              ? records[i].artist
              : records[i].albumArtist,
        ),
        onTap: () => widget.open(1, records[i].albumKey),
      ),
    );
    section(
      'Listas',
      lists.length,
      (i) => ListTile(
        leading: const Icon(Icons.queue_music),
        title: Text(lists[i]),
        onTap: () => widget.open(5, lists[i]),
      ),
    );
    if (sections.isEmpty) return const Center(child: Text('No hay resultados'));
    return CustomScrollView(
      key: ValueKey(query),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: sections,
    );
  }
}
