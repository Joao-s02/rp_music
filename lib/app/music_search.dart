import 'package:flutter/material.dart';

import '../artists/artist_portraits.dart';
import '../domain/track.dart';
import '../l10n/l10n.dart';
import '../themes/theme_library.dart';
import 'library_controller.dart';
import 'music_app.dart' show Artwork;

final _combiningAccents = RegExp(r'[\u0300-\u036f]');

String searchKey(String value) {
  var result = value.trim().toLowerCase();
  const accents = 'áàâäãçéèêëíìîïóòôöõúùûüñ';
  const plain = 'aaaaaceeeeiiiiooooouuuun';
  for (var i = 0; i < accents.length; i++) {
    result = result.replaceAll(accents[i], plain[i]);
  }
  return result.replaceAll(_combiningAccents, '');
}

class MusicResults extends StatefulWidget {
  const MusicResults({
    super.key,
    required this.library,
    required this.query,
    required this.repeat,
    required this.open,
    required this.play,
    required this.menu,
    this.extraBottomPadding = 0,
  });
  final LibraryController library;
  final String query;
  final ValueChanged<String> repeat;
  final void Function(int, String) open;
  final void Function(List<Track>, int) play;
  final ValueChanged<Track> menu;
  final double extraBottomPadding;
  @override
  State<MusicResults> createState() => _MusicResultsState();
}

class _MusicResultsState extends State<MusicResults> {
  final expanded = <String>{};
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final library = widget.library;
    final query = widget.query;
    final bottomPadding =
        MediaQuery.paddingOf(context).bottom + widget.extraBottomPadding;
    if (query.isEmpty) {
      return ListView(
        padding: EdgeInsets.only(bottom: bottomPadding),
        children: [
          if (library.recentSearches.isNotEmpty) ...[
            ListTile(
              title: Text(l10n.recentSearches),
              trailing: TextButton(
                onPressed: library.clearSearches,
                child: Text(l10n.clearHistory),
              ),
            ),
            for (final term in library.recentSearches)
              ListTile(
                leading: const Icon(Icons.history),
                title: Text(term),
                onTap: () => widget.repeat(term),
              ),
          ] else
            ListTile(title: Text(l10n.searchPrompt)),
        ],
      );
    }
    final words = query.split(RegExp(r'\s+'));
    bool matches(String value) => words.every(searchKey(value).contains);
    final songs = <Track>[];
    final artists = <String, String>{};
    final artistTracks = <String, String>{};
    final albums = <String, Track>{};
    for (final t in library.tracks) {
      if (matches('${t.title} ${t.artist} ${t.album} ${t.folder}')) {
        songs.add(t);
      }
      if (matches(t.artist)) {
        for (final artist in t.artists) {
          if (matches(artist)) {
            final key = Track.artistKey(artist);
            artists[key] = artist;
            artistTracks.putIfAbsent(key, () => t.title);
          }
        }
      }
      if (matches('${t.album} ${t.albumArtist}')) albums[t.albumKey] = t;
    }
    final names = artists.values.toList()..sort();
    final records = albums.values.toList()
      ..sort((a, b) => a.album.compareTo(b.album));
    final lists = library.playlists.keys.where(matches).toList()..sort();
    final sections = <Widget>[];
    void section(
      String key,
      String title,
      int count,
      Widget Function(int) tile,
    ) {
      if (count == 0) return;
      final all = expanded.contains(key);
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
                        expanded.remove(key);
                      } else {
                        expanded.add(key);
                      }
                    }),
                    child: Text(all ? l10n.seeLess : l10n.seeAllCount(count)),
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

    section('songs', l10n.libraryCategorySongs, songs.length, (i) {
      final t = songs[i];
      return ListTile(
        leading: Artwork(id: t.id, library: library),
        title: Text(t.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(t.artist, maxLines: 1, overflow: TextOverflow.ellipsis),
        onTap: () => widget.play(songs, i),
        onLongPress: () => widget.menu(t),
        trailing: PopupMenuButton<String>(
          tooltip: l10n.songOptionsTooltip,
          icon: const Icon(Icons.more_horiz),
          itemBuilder: (_) => [
            PopupMenuItem(
              value: 'album',
              child: Text(l10n.goToAlbumItem(t.album)),
            ),
            for (final artist in t.artists)
              PopupMenuItem(
                value: 'artist:$artist',
                child: Text(l10n.goToArtistItem(artist)),
              ),
            PopupMenuItem(value: 'more', child: Text(l10n.moreOptions)),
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
      'artists',
      l10n.libraryCategoryArtists,
      names.length,
      (i) => ListTile(
        leading: library.artistPhotosEnabled
            ? ArtistPhoto(
                artist: names[i],
                portraits: library.portraits,
                trackTitle: artistTracks[Track.artistKey(names[i])],
              )
            : const ThemeIcon('artist', Icons.person_outline),
        title: Text(names[i]),
        onTap: () => widget.open(2, names[i]),
      ),
    );
    section(
      'albums',
      l10n.libraryCategoryAlbums,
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
      'playlists',
      l10n.libraryCategoryPlaylists,
      lists.length,
      (i) => ListTile(
        leading: const Icon(Icons.queue_music),
        title: Text(lists[i]),
        onTap: () => widget.open(5, lists[i]),
      ),
    );
    if (sections.isEmpty) return Center(child: Text(l10n.noResults));
    if (bottomPadding > 0) {
      sections.add(SliverToBoxAdapter(child: SizedBox(height: bottomPadding)));
    }
    return CustomScrollView(
      key: ValueKey(query),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: sections,
    );
  }
}
