import 'music_theme.dart' show artworkPalette;

import 'dart:ui' show Color, Locale;
import 'dart:async';

import 'package:crypto/crypto.dart';

import 'dart:io';

import '../artists/artist_portraits.dart';

import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../data/local_store.dart';
import '../data/music_files.dart';
import '../domain/track.dart';
import '../domain/track_sort.dart';
import '../themes/theme_library.dart';
import '../lyrics/lyrics_controller.dart';
import '../l10n/l10n.dart' show supportedLanguageCodes;
import 'app_icon.dart';

const minInterfaceScalePercent = 85;
const maxInterfaceScalePercent = 120;

enum AppThemeMode { system, light, dark }

class CacheUsage {
  const CacheUsage({
    required this.thumbnailsBytes,
    required this.portraitsBytes,
    required this.lyricsBytes,
  });

  final int thumbnailsBytes;
  final int portraitsBytes;
  final int lyricsBytes;

  int get totalBytes => thumbnailsBytes + portraitsBytes + lyricsBytes;
}

class LibraryController extends ChangeNotifier {
  LibraryController(
    this.store,
    this.files, {
    this.applyNativeAppIcon,
    this.navigationStore,
  });
  final LocalStore? navigationStore;
  int lastView = 0;
  final recentSearches = <String>[];
  final lessOften = <String>{};
  Future<void> saveNavigation() async {
    final target = navigationStore;
    if (target == null) return;
    try {
      await target.save({
        'view': lastView,
        'searches': List.of(recentSearches),
      });
    } catch (_) {
      message = 'No se pudo guardar la navegación.';
      notifyListeners();
    }
  }

  void rememberView(int value) {
    if (lastView == value) return;
    lastView = value;
    unawaited(saveNavigation());
  }

  void rememberSearch(String value) {
    final text = value.trim();
    if (text.isEmpty || recentSearches.firstOrNull == text) return;
    recentSearches.removeWhere((s) => s.toLowerCase() == text.toLowerCase());
    recentSearches.insert(0, text);
    if (recentSearches.length > 10) recentSearches.removeLast();
    unawaited(saveNavigation());
  }

  void clearSearches() {
    recentSearches.clear();
    unawaited(saveNavigation());
    notifyListeners();
  }

  final LocalStore store;
  final MusicFiles files;
  final Future<void> Function(AppIcon)? applyNativeAppIcon;
  late final profileStore = LocalStore(store.directory, baseName: 'profile');
  String profileName = '';
  Uint8List? profilePhoto;

  Future<void> saveProfile(String name, Uint8List? photo) async {
    final trimmed = name.trim();
    await profileStore.save({
      'name': trimmed,
      if (photo != null) 'photo': base64Encode(photo),
    });
    profileName = trimmed;
    profilePhoto = photo;
    notifyListeners();
  }

  List<Track> tracks = [];
  List<Track>? _stableTracks;
  String? _stableRoot;
  String? root;
  bool scanWholeDevice = false;
  int minimumAudioSeconds = 0;
  List<String> excludedFolders = [];
  bool get hasLibrary => scanWholeDevice || root != null;

  bool loading = true;
  bool needsWelcome = false;
  bool scanning = false;
  bool deleting = false;
  int scanProcessed = 0;
  int scanTotal = 0;
  bool choosing = false;
  TrackSort sort = TrackSort.title;
  bool ascending = true;
  List<Track> ordered(Iterable<Track> source) =>
      sortTracks(source, sort, ascending);
  AppThemeMode themeMode = AppThemeMode.dark;
  bool get dark => themeMode != AppThemeMode.light;
  set dark(bool value) =>
      themeMode = value ? AppThemeMode.dark : AppThemeMode.light;
  bool amoled = false;
  bool glassPalette = false;
  bool hapticsEnabled = true;
  bool keepScreenOnLyrics = false;
  String lyricFontSize = 'normal';
  String lyricStyle = 'Original RP';
  final _palettes = <(String, int?), Future<List<Color>>>{};
  Future<List<Color>> coverPalette(String id) {
    final key = (id, trackById(id)?.modifiedMs);
    if (_palettes.length >= 32 && !_palettes.containsKey(key)) {
      _palettes.remove(_palettes.keys.first);
    }
    return _palettes.putIfAbsent(key, () async {
      try {
        final bytes =
            cachedArtwork(id) ??
            await thumbnail(id, key.$2 ?? 0) ??
            await artwork(id);
        if (bytes != null) return await artworkPalette(bytes);
      } catch (_) {}
      return <Color>[];
    });
  }

  int accentColor = 0;
  AppIcon appIconPreference = AppIcon.automatic;
  AppIcon? _appliedAppIcon;
  bool _changingAppIcon = false;
  String mixCollage = 'mosaic';
  bool rotateMixCollage = false;
  Map<String, dynamic>? dailyMix;
  bool artworkColors = false;
  bool playlistGrid = false;
  bool animateTabChanges = true;
  int interfaceScalePercent = 100;
  bool closeToTray = true;
  bool artistPhotosEnabled = false;
  String languageCode = '';
  Locale? get locale => languageCode.isEmpty ? null : Locale(languageCode);
  double volume = 1;
  String? message;
  Set<String> favorites = {};
  Map<String, List<String>> playlists = {};
  Map<String, Map<String, dynamic>> playlistMeta = {};
  late final themes = ThemeLibrary(
    LocalStore(store.directory, baseName: 'themes'),
  );
  LyricsController? lyrics;
  ArtistPortraits? _portraits;
  ArtistPortraits get portraits => _portraits ??= ArtistPortraits(
    Directory('${store.directory.path}/artist_portraits'),
  );

  final _artwork = <String, Future<Uint8List?>>{};
  int _imageEpoch = 0;
  final _artworkValues = <String, Uint8List>{};

  List<Track>? _indexedTracks;
  Map<String, Track> _tracksById = {};

  Track? trackById(String id) {
    if (!identical(_indexedTracks, tracks)) {
      _indexedTracks = tracks;
      _tracksById = {for (final track in tracks) track.id: track};
    }
    return _tracksById[id];
  }

  String _artworkKey(String id) {
    final track = trackById(id);
    return '$id:${track?.modifiedMs}:${track?.size}';
  }

  Uint8List? cachedArtwork(String? id) =>
      id == null ? null : _artworkValues[_artworkKey(id)];

  Future<Uint8List?> artwork(String id) {
    final key = _artworkKey(id);
    final existing = _artwork.remove(key);
    if (existing != null) {
      _artwork[key] = existing;
      final bytes = _artworkValues.remove(key);
      if (bytes != null) _artworkValues[key] = bytes;
      return existing;
    }
    final epoch = _imageEpoch;
    return _artwork.putIfAbsent(key, () async {
      try {
        final bytes = await files.artwork(id);
        if (epoch != _imageEpoch) return bytes;
        // A completed Future also owns its result, even outside the byte cache.
        if (bytes != null && bytes.length > 8 * 1024 * 1024) {
          _artwork.remove(key);
          return bytes;
        }
        if (bytes != null) {
          _artworkValues[key] = bytes;
        }
        while (_artworkValues.length > 8 ||
            _artworkValues.values.fold<int>(
                  0,
                  (sum, value) => sum + value.length,
                ) >
                16 * 1024 * 1024) {
          final first = _artworkValues.keys.first;
          _artworkValues.remove(first);
          _artwork.remove(first);
        }
        while (_artwork.length > 16) {
          final oldest = _artwork.keys.first;
          _artwork.remove(oldest);
          _artworkValues.remove(oldest);
        }
        return bytes;
      } catch (_) {
        if (epoch == _imageEpoch) _artwork.remove(key);
        return null;
      }
    });
  }

  // In-flight reads may still serve visible widgets, but must not refill caches.
  void releaseImageCaches() {
    _imageEpoch++;
    _artwork.clear();
    _artworkValues.clear();
    _palettes.clear();
    _thumbnails.clear();
    _thumbnailSizes.clear();
    _thumbnailValues.clear();
    _thumbnailBytes = 0;
  }

  final _thumbnails = <(String, int), Future<Uint8List?>>{};
  final _thumbnailSizes = <(String, int), int>{};
  final _thumbnailValues = <(String, int), Uint8List>{};
  int _thumbnailBytes = 0;
  int _thumbnailWrites = 0;
  bool _trimmingThumbnails = false;
  late final _thumbnailDirectory = Directory(
    '${store.directory.path}/artwork-thumbnails-v1',
  );

  int thumbnailStamp(String id) => trackById(id)?.modifiedMs ?? 0;

  Uint8List? cachedThumbnail(String id, int modifiedMs) =>
      _thumbnailValues[(id, modifiedMs)];

  Future<Uint8List?> thumbnailFor(String id) =>
      thumbnail(id, thumbnailStamp(id));

  Future<void> warmLibraryThumbnails() async {
    for (final track in ordered(tracks).take(24)) {
      await thumbnailFor(track.id);
    }
  }

  Future<Uint8List?> _diskThumbnail((String, int) key) async {
    final id = sha256.convert(
      utf8.encode(jsonEncode([key.$1, key.$2, trackById(key.$1)?.size])),
    );
    final path = File('${_thumbnailDirectory.path}/$id');
    try {
      if (await path.exists()) {
        final bytes = await path.readAsBytes();
        if (bytes.isNotEmpty) return bytes;
      }
    } on FileSystemException {
      // Embedded artwork remains the fallback.
    }
    final bytes = await files.thumbnail(key.$1);
    if (bytes == null ||
        bytes.isEmpty ||
        bytes.length > 256 * 1024 ||
        key.$2 <= 0 ||
        root == null ||
        !await store.directory.exists()) {
      return bytes;
    }
    try {
      await _thumbnailDirectory.create(recursive: true);
      await path.writeAsBytes(bytes);
      if (_thumbnailWrites++ % 64 == 0) unawaited(_trimThumbnails());
    } on FileSystemException {
      // Cache writes are optional.
    }
    return bytes;
  }

  Future<void> _trimThumbnails() async {
    if (_trimmingThumbnails) return;
    _trimmingThumbnails = true;
    try {
      final entries = <(File, FileStat)>[];
      await for (final entity in _thumbnailDirectory.list()) {
        if (entity is File) entries.add((entity, await entity.stat()));
      }
      entries.sort((a, b) => b.$2.modified.compareTo(a.$2.modified));
      var bytes = 0;
      for (final (file, stat) in entries) {
        bytes += stat.size;
        if (bytes > 48 * 1024 * 1024) await file.delete();
      }
    } on FileSystemException {
      // A cache entry may have been removed concurrently.
    } finally {
      _trimmingThumbnails = false;
    }
  }

  Future<Uint8List?> thumbnail(String id, int modifiedMs) {
    final key = (id, modifiedMs);
    final existing = _thumbnails.remove(key);
    if (existing != null) {
      _thumbnails[key] = existing;
      return existing;
    }
    final request = _readThumbnail(key);
    _thumbnails[key] = request;
    return request;
  }

  Future<Uint8List?> _readThumbnail((String, int) key) async {
    final epoch = _imageEpoch;
    try {
      final bytes = await _diskThumbnail(key);
      if (epoch != _imageEpoch) return bytes;
      if (bytes != null) _thumbnailValues[key] = bytes;
      final size = bytes?.length ?? 0;
      _thumbnailSizes[key] = size;
      _thumbnailBytes += size;
      while (_thumbnailSizes.length > 512 ||
          _thumbnailBytes > 20 * 1024 * 1024) {
        final oldest = _thumbnails.keys.firstWhere(_thumbnailSizes.containsKey);
        _thumbnails.remove(oldest);
        _thumbnailValues.remove(oldest);
        _thumbnailBytes -= _thumbnailSizes.remove(oldest)!;
      }
      return bytes;
    } catch (_) {
      if (epoch == _imageEpoch) _thumbnails.remove(key);
      return null;
    }
  }

  bool automaticPlaylist(String name) =>
      playlistMeta[name]?['owner'] is String &&
      playlistMeta[name]?['rule'] is Map;
  Future<void> createPlaylistWithTracks(
    String name,
    List<String> ids, {
    bool keepTrackOrder = false,
  }) async {
    final clean = name.trim();
    if (clean.isEmpty || clean.length > 80 || playlists.containsKey(clean)) {
      throw const FormatException('Elige un nombre nuevo para la lista.');
    }
    final available = tracks.map((track) => track.id).toSet();
    playlists[clean] = ids.where(available.contains).toSet().toList();
    if (keepTrackOrder) {
      (playlistMeta[clean] ??= {})['keepTrackOrder'] = true;
    }
    await persist();
    notifyListeners();
  }

  Future<void> setPlaylistMix(String name, bool enabled) async {
    if (!playlists.containsKey(name)) return;
    (playlistMeta[name] ??= {})['mixEnabled'] = enabled;
    notifyListeners();
    await persist();
  }

  Future<void> setPlaylistCover(String name, String? path) async {
    if (!playlists.containsKey(name)) return;
    final meta = playlistMeta.putIfAbsent(name, () => {});
    if (path == null) {
      meta.remove('cover');
    } else {
      meta['cover'] = path;
    }
    await persist();
    notifyListeners();
  }

  bool _recoveryRequired = false;
  static const _recoveryMessage =
      'No se pudo recuperar la biblioteca guardada. El guardado está bloqueado para conservar los archivos originales.';

  // Parse every field into detached values, including lazy collection casts,
  // before returning the single publication step. No candidate mutates state.
  VoidCallback _prepareSnapshot(Map<String, dynamic> json) {
    if (json['schema'] != 1) {
      throw const FormatException('Unsupported library schema.');
    }
    final nextRoot = json['root'] as String?;
    final nextTracks = (json['tracks'] as List)
        .map((e) => Track.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
    final nextFavorites = (json['favorites'] as List).cast<String>().toSet();
    final nextPlaylists = (json['playlists'] as Map).map(
      (key, value) => MapEntry(key as String, List<String>.from(value as List)),
    );
    final nextMeta = {
      for (final entry in (json['playlistMeta'] as Map? ?? {}).entries)
        if (entry.key is String && entry.value is Map)
          entry.key as String: (Map<String, dynamic>.from(entry.value as Map)
            ..remove('owner')
            ..remove('rule')),
    };
    final nextSort =
        TrackSort.values
            .where((value) => value.name == json['sort'])
            .firstOrNull ??
        TrackSort.title;
    final nextAscending = json['ascending'] as bool? ?? true;
    final nextPlaylistGrid = json['playlistGrid'] as bool? ?? false;
    final nextAnimateTabChanges = json['animateTabChanges'] as bool? ?? true;
    final nextInterfaceScale = (json['interfaceScalePercent'] as int? ?? 100)
        .clamp(minInterfaceScalePercent, maxInterfaceScalePercent)
        .toInt();
    final nextDark = json['dark'] as bool? ?? true;
    final nextThemeMode =
        AppThemeMode.values
            .where((mode) => mode.name == json['themeMode'])
            .firstOrNull ??
        (nextDark ? AppThemeMode.dark : AppThemeMode.light);
    final nextHapticsEnabled = json['hapticsEnabled'] != false;
    final nextKeepScreenOnLyrics = json['keepScreenOnLyrics'] == true;
    final rawFontSize = json['lyricFontSize'];
    final nextLyricFontSize =
        rawFontSize is String &&
            const {'compact', 'normal', 'large'}.contains(rawFontSize)
        ? rawFontSize
        : 'normal';
    final nextArtistPhotos = json['artistPhotosEnabled'] == true;
    final rawLanguage = json['languageCode'];
    final nextLanguage =
        rawLanguage is String && supportedLanguageCodes.contains(rawLanguage)
        ? rawLanguage
        : '';
    final nextCloseToTray = json['closeToTray'] as bool? ?? true;
    final nextVolume = ((json['volume'] as num?)?.toDouble() ?? 1).clamp(
      0.0,
      1.0,
    );
    final nextWholeDevice = json['scanWholeDevice'] == true;
    final nextMinimum = (json['minimumAudioSeconds'] as int? ?? 0).clamp(
      0,
      3600,
    );
    final nextExcluded = (json['excludedFolders'] as List? ?? const [])
        .whereType<String>()
        .toList();
    return () {
      root = nextRoot;
      scanWholeDevice = nextWholeDevice;
      minimumAudioSeconds = nextMinimum;
      excludedFolders = nextExcluded;
      tracks = nextTracks;
      favorites = nextFavorites;
      playlists = nextPlaylists;
      playlistMeta = nextMeta;
      sort = nextSort;
      ascending = nextAscending;
      themeMode = nextThemeMode;
      amoled = json['amoled'] == true;
      hapticsEnabled = nextHapticsEnabled;
      keepScreenOnLyrics = nextKeepScreenOnLyrics;
      lyricFontSize = nextLyricFontSize;
      mixCollage = json['mixCollage'] as String? ?? 'mosaic';
      rotateMixCollage = json['rotateMixCollage'] == true;
      lessOften.clear();
      if (json['lessOften'] case final List ids) {
        lessOften.addAll(ids.whereType<String>());
      }
      final storedMix = json['dailyMix'];
      dailyMix = storedMix is Map<String, dynamic> ? storedMix : null;
      glassPalette = json['glassPalette'] == true;
      lyricStyle = json['lyricStyle'] as String? ?? 'Original RP';
      final storedAccent = json['accentColor'];
      accentColor = storedAccent is int ? storedAccent : 0;
      appIconPreference = AppIcon.fromName(json['appIcon']);
      artworkColors = json['artworkColors'] == true;
      playlistGrid = nextPlaylistGrid;
      animateTabChanges = nextAnimateTabChanges;
      interfaceScalePercent = nextInterfaceScale;
      artistPhotosEnabled = nextArtistPhotos;
      languageCode = nextLanguage;
      closeToTray = nextCloseToTray;
      volume = nextVolume;
    };
  }

  Future<void> initialize() async {
    try {
      VoidCallback? publish;
      final saved = await store.loadValidated(
        (json) => publish = _prepareSnapshot(json),
      );
      needsWelcome = saved.isEmpty || saved['welcomeComplete'] == false;
      publish?.call();
      _recoveryRequired = false;
    } catch (_) {
      _recoveryRequired = true;
      message = _recoveryMessage;
    }
    try {
      final profile = await profileStore.load();
      profileName = profile['name'] as String? ?? '';
      final photo = profile['photo'];
      if (photo is String && photo.length <= 400000) {
        profilePhoto = base64Decode(photo);
      }
    } on Exception {
      // An unreadable optional profile does not block the library.
    }
    try {
      final nav = await navigationStore?.load();
      if (nav?['view'] case final int value) lastView = value;
      if (nav?['searches'] case final List items) {
        recentSearches
          ..clear()
          ..addAll(items.whereType<String>().take(10));
      }
    } catch (_) {
      /* Optional navigation state must not block playback. */
    }
    loading = false;
    notifyListeners();
  }

  Future<void> persist() async {
    if (_recoveryRequired) {
      message = _recoveryMessage;
      notifyListeners();
      return;
    }
    final snapshot = {
      'schema': 1,
      'welcomeComplete': !needsWelcome,
      'scanWholeDevice': scanWholeDevice,
      'minimumAudioSeconds': minimumAudioSeconds,
      'excludedFolders': List<String>.of(excludedFolders),
      'root': _stableTracks == null ? root : _stableRoot,
      'tracks': (_stableTracks ?? tracks).map((e) => e.toJson()).toList(),
      'favorites': favorites.toList(),
      'playlistMeta': jsonDecode(jsonEncode(playlistMeta)),
      'playlists': playlists.map((k, v) => MapEntry(k, List<String>.of(v))),
      'sort': sort.name,
      'ascending': ascending,
      'themeMode': themeMode.name,
      'dark': dark,
      'amoled': amoled,
      'hapticsEnabled': hapticsEnabled,
      'keepScreenOnLyrics': keepScreenOnLyrics,
      'lyricFontSize': lyricFontSize,
      'accentColor': accentColor,
      'lyricStyle': lyricStyle,
      'glassPalette': glassPalette,
      'appIcon': appIconPreference.name,
      'mixCollage': mixCollage,
      'rotateMixCollage': rotateMixCollage,
      'dailyMix': dailyMix,
      'lessOften': lessOften.toList(),
      'artworkColors': artworkColors,
      'playlistGrid': playlistGrid,
      'animateTabChanges': animateTabChanges,
      'interfaceScalePercent': interfaceScalePercent,
      'closeToTray': closeToTray,
      'artistPhotosEnabled': artistPhotosEnabled,
      'languageCode': languageCode,
      'volume': volume,
    };
    try {
      await store.save(snapshot);
    } catch (_) {
      message = 'No se pudieron guardar los cambios en el dispositivo.';
      notifyListeners();
    }
  }

  Future<void> completeWelcome() async {
    needsWelcome = false;
    await persist();
    notifyListeners();
  }

  Future<void> chooseRoot() async {
    if (scanning || choosing || deleting) return;
    choosing = true;
    notifyListeners();
    try {
      final selected = await files.chooseRoot();
      if (selected != null) await _refresh(selected, wholeDevice: false);
    } catch (_) {
      message = 'No se pudo abrir la carpeta. Comprueba su permiso de acceso.';
    } finally {
      choosing = false;
      notifyListeners();
    }
  }

  Future<void> useDeviceLibrary() async {
    if (scanning || choosing || deleting) return;
    choosing = true;
    notifyListeners();
    try {
      if (await files.requestDeviceAudio()) {
        await _refresh(null, wholeDevice: true);
      } else {
        message = 'Permite el acceso a los archivos de audio para escanear el dispositivo.';
      }
    } catch (_) {
      message = 'No se pudo solicitar el acceso al audio.';
    } finally {
      choosing = false;
      notifyListeners();
    }
  }

  Future<void> useFolderLibrary() async {
    if (scanning || choosing || deleting) return;
    final folder = root;
    if (folder == null) {
      await chooseRoot();
    } else {
      await _refresh(folder, wholeDevice: false);
    }
  }

  Future<void> setMinimumAudioSeconds(int value) async {
    if (scanning || choosing || deleting) return;
    minimumAudioSeconds = value.clamp(0, 3600);
    await _applyScanFilters();
  }

  Future<void> addExcludedFolder() async {
    if (scanning || choosing || deleting) return;
    choosing = true;
    notifyListeners();
    try {
      final folder = await files.chooseExcludedFolder();
      if (folder != null && !excludedFolders.contains(folder)) {
        excludedFolders = [...excludedFolders, folder];
        await _applyScanFilters();
      }
    } catch (_) {
      message = 'No se pudo seleccionar la carpeta para excluir.';
    } finally {
      choosing = false;
      notifyListeners();
    }
  }

  Future<void> removeExcludedFolder(String folder) async {
    if (scanning || choosing || deleting) return;
    excludedFolders = excludedFolders.where((item) => item != folder).toList();
    await _applyScanFilters();
  }

  Future<void> _applyScanFilters() async {
    notifyListeners();
    final saved = persist();
    await refresh();
    await saved;
  }

  static String folderLabel(String value) {
    final uri = Uri.tryParse(value);
    return uri?.scheme == 'content'
        ? uri!.pathSegments.lastOrNull ?? value
        : value;
  }

  String _normalizeScanPath(String value) {
    final path = value.replaceAll(r'\', '/').replaceFirst(RegExp(r'/+$'), '');
    if (Platform.isWindows) return path.toLowerCase();
    final volume = path.indexOf(':');
    return volume < 0
        ? path
        : path.substring(0, volume).toLowerCase() + path.substring(volume);
  }

  String _trackFolder(Track track, bool device) {
    if (!Platform.isAndroid) {
      return _normalizeScanPath(File(track.id).parent.path);
    }
    if (device) return _normalizeScanPath(track.folder);
    final document = folderLabel(track.id);
    final slash = document.lastIndexOf('/');
    if (slash >= 0) return _normalizeScanPath(document.substring(0, slash));
    final colon = document.indexOf(':');
    return _normalizeScanPath(
      colon >= 0 ? document.substring(0, colon + 1) : document,
    );
  }

  Future<void> rescanMetadata() =>
      _refresh(null, wholeDevice: null, forceMetadata: true);

  Future<int> _directoryBytes(Directory dir) async {
    var total = 0;
    try {
      if (!await dir.exists()) return 0;
      await for (final entity in dir.list(recursive: true, followLinks: false)) {
        if (entity is File) {
          try {
            total += await entity.length();
          } on FileSystemException {
            continue;
          }
        }
      }
    } on FileSystemException {
      return total;
    }
    return total;
  }

  Future<CacheUsage> measureCacheUsage() async {
    final thumbnails = await _directoryBytes(_thumbnailDirectory);
    final portraits = await _directoryBytes(
      Directory('${store.directory.path}/artist_portraits'),
    );
    final lyricsBytes = await _directoryBytes(
      Directory('${store.directory.path}/lyrics'),
    );
    return CacheUsage(
      thumbnailsBytes: thumbnails,
      portraitsBytes: portraits,
      lyricsBytes: lyricsBytes,
    );
  }

  Future<void> _clearDirectory(Directory dir) async {
    try {
      if (!await dir.exists()) return;
      await for (final entity in dir.list(followLinks: false)) {
        try {
          await entity.delete(recursive: true);
        } on FileSystemException {
          continue;
        }
      }
    } on FileSystemException {
      // Ignore concurrent filesystem changes when clearing caches.
    }
  }

  Future<void> clearVisualCaches() async {
    releaseImageCaches();
    _portraits?.dispose();
    _portraits = null;
    await _clearDirectory(_thumbnailDirectory);
    await _clearDirectory(
      Directory('${store.directory.path}/artist_portraits'),
    );
    notifyListeners();
  }

  Future<void> refresh([String? selectedRoot]) =>
      _refresh(selectedRoot, wholeDevice: null);

  Future<void> refreshOnStartup() => _refresh(null, retryStartupScan: true);

  Future<void> _refresh(
    String? selectedRoot, {
    bool? wholeDevice,
    bool retryStartupScan = false,
    bool forceMetadata = false,
  }) async {
    final device = wholeDevice ?? scanWholeDevice;
    final candidate = selectedRoot ?? root;
    if ((!device && candidate == null) || scanning || deleting) return;
    scanning = true;
    message = null;
    scanProcessed = 0;
    scanTotal = 0;
    final previousRoot = root;
    final previousTracks = tracks;
    _stableTracks = previousTracks;
    _stableRoot = previousRoot;
    final staging = <Track>[];
    final positions = <String, int>{};
    notifyListeners();
    try {
      final filtered = minimumAudioSeconds > 0 || excludedFolders.isNotEmpty;
      Future<ScanResult> scan() async => device
          ? await files.scanDevice(
              cached: forceMetadata ? const [] : previousTracks,
            )
          : await files.scan(
              candidate!,
              cached: !forceMetadata && candidate == previousRoot
                  ? previousTracks
                  : const [],
              onProgress: (progress) {
                if (progress.discovery) {
                  if (!progress.append) {
                    staging.clear();
                    positions.clear();
                  }
                  final start = staging.length;
                  staging.addAll(progress.batch);
                  for (var i = start; i < staging.length; i++) {
                    positions[staging[i].id] = i;
                  }
                } else {
                  for (final track in progress.batch) {
                    final index = positions[track.id];
                    if (index != null) staging[index] = track;
                  }
                }
                if (!filtered && !scanWholeDevice) {
                  root = candidate;
                  tracks = List.unmodifiable(staging);
                }
                scanProcessed = progress.processed;
                scanTotal = progress.total;
                notifyListeners();
              },
            );
      late ScanResult result;
      try {
        result = await scan();
      } on Exception {
        if (!retryStartupScan) rethrow;
        tracks = previousTracks;
        root = previousRoot;
        staging.clear();
        positions.clear();
        scanProcessed = 0;
        scanTotal = 0;
        notifyListeners();
        await Future<void>.delayed(const Duration(milliseconds: 900));
        result = await scan();
      }
      // Commit only after a successful scan; cancellation/failure keeps the previous library.
      final excluded = excludedFolders
          .map((folder) => _normalizeScanPath(folderLabel(folder)))
          .toList();
      root = candidate;
      scanWholeDevice = device;
      tracks = List.unmodifiable(
        result.tracks.where((track) {
          if (track.durationMs < minimumAudioSeconds * 1000) return false;
          if (excluded.isEmpty) return true;
          final folder = _trackFolder(track, device);
          return !excluded.any(
            (path) =>
                folder == path ||
                folder.startsWith(
                  path.endsWith(':') && Platform.isAndroid ? path : '$path/',
                ),
          );
        }),
      );
      _stableTracks = null;
      _stableRoot = null;
      message = result.skipped > 0
          ? '${result.skipped} archivos o carpetas no pudieron leerse completamente.'
          : null;
      await persist();
    } catch (_) {
      root = previousRoot;
      tracks = previousTracks;
      _stableTracks = null;
      _stableRoot = null;
      message = device
          ? 'No se pudo escanear el dispositivo. Comprueba el permiso de audio.'
          : 'No se pudo leer la carpeta. Se conserva la biblioteca anterior.';
    } finally {
      scanning = false;
      notifyListeners();
    }
  }

  Future<bool> deleteTrack(
    Track track, {
    Future<void> Function()? beforeDelete,
  }) async {
    if ((Platform.isAndroid && scanWholeDevice) ||
        scanning ||
        choosing ||
        deleting ||
        !tracks.any((t) => t.id == track.id)) {
      return false;
    }
    deleting = true;
    notifyListeners();
    try {
      if (root != null && !await files.ensureWritable(root!)) {
        message = 'No se concedió escritura. No se eliminó ningún archivo.';
        return false;
      }
      await beforeDelete?.call();
      await files.delete(track.id);
      tracks = tracks.where((t) => t.id != track.id).toList();
      favorites.remove(track.id);
      for (final list in playlists.values) {
        list.removeWhere((id) => id == track.id);
      }
      await persist();
      return true;
    } catch (_) {
      message = 'No se pudo eliminar el archivo. Comprueba el permiso de escritura; en Android vuelve a elegir la carpeta desde Ajustes.';
      return false;
    } finally {
      deleting = false;
      notifyListeners();
    }
  }

  Future<void> setSort(TrackSort value) async {
    sort = value;
    notifyListeners();
    await persist();
  }

  Future<void> toggleSortDirection() async {
    ascending = !ascending;
    notifyListeners();
    await persist();
  }

  Future<void> requestWriteAccess() async {
    if (root == null || choosing || scanning || deleting) return;
    choosing = true;
    notifyListeners();
    try {
      final granted = await files.ensureWritable(root!);
      message = granted ? 'Acceso de escritura autorizado para esta carpeta.' : 'No se concedió escritura. Puedes seguir escuchando sin borrar archivos.';
    } catch (_) {
      message = 'El proveedor no permitió autorizar escritura en esta carpeta.';
    } finally {
      choosing = false;
      notifyListeners();
    }
  }

  Future<void> toggleFavorite(String id) async {
    if (!favorites.remove(id)) favorites.add(id);
    notifyListeners();
    await persist();
  }

  Future<void> addPlaylist(String name) async {
    final clean = name.trim();
    if (clean.isEmpty || playlists.containsKey(clean)) return;
    playlists[clean] = [];
    notifyListeners();
    await persist();
  }

  Future<void> deletePlaylist(String name) async {
    if (playlists.remove(name) == null) return;
    playlistMeta.remove(name);
    notifyListeners();
    await persist();
  }

  Future<int> addTracksToPlaylist(String name, Iterable<String> ids) async {
    if (!playlists.containsKey(name) || automaticPlaylist(name)) {
      throw const FormatException('Elige una lista manual existente.');
    }
    final available = tracks.map((t) => t.id).toSet();
    final before = playlists[name]!.length;
    playlists[name] = {
      ...playlists[name]!,
      ...ids.where(available.contains),
    }.toList();
    await persist();
    notifyListeners();
    return playlists[name]!.length - before;
  }

  Future<void> addSongToPlaylists(
    String id,
    Set<String> names, {
    String? newName,
  }) async {
    if (!tracks.any((track) => track.id == id)) {
      throw const FormatException('La canción ya no está disponible.');
    }
    if (names.any(
      (name) => !playlists.containsKey(name) || automaticPlaylist(name),
    )) {
      throw const FormatException('Una de las listas ya no está disponible.');
    }
    if (newName != null &&
        (newName.trim().isEmpty ||
            newName.length > 80 ||
            playlists.containsKey(newName))) {
      throw const FormatException('Elige un nombre nuevo para la lista.');
    }
    for (final name in names) {
      final ids = playlists[name]!;
      if (!ids.contains(id)) ids.add(id);
    }
    if (newName != null) playlists[newName] = [id];
    await persist();
    notifyListeners();
  }

  Future<void> addToPlaylist(String name, String id) async {
    if (automaticPlaylist(name)) return;
    final list = playlists[name];
    if (list == null || list.contains(id)) return;
    list.add(id);
    notifyListeners();
    await persist();
  }

  Iterable<Track> availablePlaylistTracks(String name) =>
      (playlists[name] ?? const <String>[]).map(trackById).whereType<Track>();

  List<Track> playlistTracks(String name) =>
      availablePlaylistTracks(name).toList();

  int missingInPlaylist(String name) => (playlists[name] ?? const <String>[])
      .where((id) => trackById(id) == null)
      .length;

  Future<void> removeFromPlaylist(String name, String id) async {
    if (automaticPlaylist(name)) return;
    playlists[name]?.remove(id);
    notifyListeners();
    await persist();
  }

  VoidCallback? detachPlaylistTrack(String name, String id) {
    final list = playlists[name];
    final index = list?.indexOf(id) ?? -1;
    if (list == null || index < 0 || automaticPlaylist(name)) return null;
    unawaited(removeFromPlaylist(name, id));
    return () {
      if (!identical(playlists[name], list) ||
          automaticPlaylist(name) ||
          list.contains(id)) {
        return;
      }
      list.insert(index.clamp(0, list.length), id);
      notifyListeners();
      unawaited(persist());
    };
  }

  Future<void> removeMissingFromPlaylist(String name) async {
    final available = tracks.map((t) => t.id).toSet();
    playlists[name]?.removeWhere((id) => !available.contains(id));
    notifyListeners();
    await persist();
  }

  Future<void> setArtistPhotosEnabled(bool value) async {
    artistPhotosEnabled = value;
    if (!value) {
      _portraits?.dispose();
      _portraits = null;
    }
    notifyListeners();
    await persist();
  }

  Future<void> setLanguageCode(String value) async {
    if (!supportedLanguageCodes.contains(value) || languageCode == value) {
      return;
    }
    languageCode = value;
    notifyListeners();
    await persist();
  }

  Future<void> setPlaylistGrid(bool value) async {
    playlistGrid = value;
    notifyListeners();
    await persist();
  }

  Future<void> syncAppIcon() async {
    try {
      await _updateAppIcon(appIconPreference);
    } on Exception {
      // A launcher failure must not block startup or playback.
    }
  }

  Future<void> setAppIcon(AppIcon value) => _updateAppIcon(value, save: true);

  Future<void> _updateAppIcon(AppIcon value, {bool save = false}) async {
    if (_changingAppIcon) return;
    _changingAppIcon = true;
    try {
      final icon = value.resolve(DateTime.now());
      if (icon != _appliedAppIcon) {
        await applyNativeAppIcon?.call(icon);
        _appliedAppIcon = icon;
      }
      if (save) {
        appIconPreference = value;
        notifyListeners();
        await persist();
      }
    } finally {
      _changingAppIcon = false;
    }
  }

  Future<void> setAnimateTabChanges(bool value) async {
    animateTabChanges = value;
    notifyListeners();
    await persist();
  }

  Future<void> setInterfaceScalePercent(int value) async {
    interfaceScalePercent = value
        .clamp(minInterfaceScalePercent, maxInterfaceScalePercent)
        .toInt();
    notifyListeners();
    await persist();
  }

  Future<void> setMixCollage(String value) async {
    mixCollage = value;
    notifyListeners();
    await persist();
  }

  Future<void> setRotateMixCollage(bool value) async {
    rotateMixCollage = value;
    notifyListeners();
    await persist();
  }

  Future<void> saveDailyMix(Map<String, dynamic> snapshot) {
    dailyMix = snapshot;
    return persist();
  }

  Future<void> setGlassPalette(bool value) async {
    glassPalette = value;
    notifyListeners();
    await persist();
  }

  Map<String, dynamic> createPlaylistsBackup() {
    final manualPlaylists = <String, List<String>>{};
    final manualMeta = <String, Map<String, dynamic>>{};
    for (final entry in playlists.entries) {
      if (automaticPlaylist(entry.key)) continue;
      manualPlaylists[entry.key] = List<String>.of(entry.value);
      if (playlistMeta[entry.key] case final meta?) {
        manualMeta[entry.key] = Map<String, dynamic>.from(meta)
          ..remove('owner')
          ..remove('rule');
      }
    }
    return {
      'schema': 1,
      'kind': 'rp_music_playlists',
      'exportedAt': DateTime.now().toUtc().toIso8601String(),
      'favorites': favorites.toList(),
      'playlists': manualPlaylists,
      'playlistMeta': manualMeta,
    };
  }

  Future<({int playlists, int favorites})> restorePlaylistsBackup(
    Object? raw,
  ) async {
    if (raw is! Map ||
        raw['schema'] != 1 ||
        raw['kind'] != 'rp_music_playlists' ||
        raw['favorites'] is! List ||
        raw['playlists'] is! Map) {
      throw const FormatException('Respaldo de listas inválido.');
    }
    final importedFavorites = (raw['favorites'] as List)
        .whereType<String>()
        .where((id) => id.isNotEmpty)
        .toSet();
    final importedPlaylists = raw['playlists'] as Map;
    final importedMeta = raw['playlistMeta'] is Map
        ? raw['playlistMeta'] as Map
        : const <dynamic, dynamic>{};

    var restoredPlaylists = 0;
    favorites = {...favorites, ...importedFavorites};
    for (final entry in importedPlaylists.entries) {
      final rawName = entry.key;
      final rawIds = entry.value;
      if (rawName is! String || rawIds is! List) continue;
      final name = rawName.trim();
      if (name.isEmpty || name.length > 80 || automaticPlaylist(name)) continue;
      final seen = <String>{};
      final ids = [
        for (final id in rawIds.whereType<String>())
          if (id.isNotEmpty && seen.add(id)) id,
      ];
      playlists[name] = ids;
      if (importedMeta[rawName] case final Map meta) {
        playlistMeta[name] = Map<String, dynamic>.from(meta)
          ..remove('owner')
          ..remove('rule');
      }
      restoredPlaylists++;
    }
    await persist();
    notifyListeners();
    return (playlists: restoredPlaylists, favorites: importedFavorites.length);
  }

  Future<void> setLyricStyle(String value) async {
    lyricStyle = value;
    notifyListeners();
    await persist();
  }

  Future<void> setLyricFontSize(String value) async {
    if (!const {'compact', 'normal', 'large'}.contains(value) ||
        lyricFontSize == value) {
      return;
    }
    lyricFontSize = value;
    notifyListeners();
    await persist();
  }

  Future<void> setKeepScreenOnLyrics(bool value) async {
    keepScreenOnLyrics = value;
    notifyListeners();
    await persist();
  }

  Future<void> setHapticsEnabled(bool value) async {
    hapticsEnabled = value;
    notifyListeners();
    await persist();
  }

  Future<void> setThemeMode(AppThemeMode value) async {
    themeMode = value;
    notifyListeners();
    await persist();
  }

  Future<void> setAccentColor(int value) async {
    accentColor = value;
    notifyListeners();
    await persist();
  }

  Future<void> setArtworkColors(bool value) async {
    artworkColors = value;
    notifyListeners();
    await persist();
  }

  Future<void> setAmoled(bool value) async {
    amoled = value;
    notifyListeners();
    await persist();
  }

  Future<void> setDark(bool value) =>
      setThemeMode(value ? AppThemeMode.dark : AppThemeMode.light);

  Future<void> setCloseToTray(bool value) async {
    closeToTray = value;
    notifyListeners();
    await persist();
  }

  Future<void> setVolume(double value) async {
    volume = value.clamp(0.0, 1.0);
    await persist();
  }

  @override
  void dispose() {
    _portraits?.dispose();
    themes.dispose();
    lyrics?.dispose();
    super.dispose();
  }
}
