// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'RP Music';

  @override
  String get navLibrary => 'Library';

  @override
  String get navDailyMix => 'Daily Mix';

  @override
  String get navSettings => 'Settings';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get apply => 'Apply';

  @override
  String get delete => 'Delete';

  @override
  String get close => 'Close';

  @override
  String get back => 'Back';

  @override
  String get retry => 'Retry';

  @override
  String get understood => 'Got it';

  @override
  String get undo => 'Undo';

  @override
  String get play => 'Play';

  @override
  String get pause => 'Pause';

  @override
  String get previous => 'Previous';

  @override
  String get next => 'Next';

  @override
  String get shuffle => 'Shuffle';

  @override
  String get repeatOff => 'Repeat off';

  @override
  String get repeatOne => 'Repeat song';

  @override
  String get repeatAll => 'Repeat all';

  @override
  String get favorite => 'Favorite';

  @override
  String get localAudio => 'Local audio';

  @override
  String get audioFormatFallback => 'Audio';

  @override
  String get chooseSongPrompt => 'Choose a song';

  @override
  String get yourLocalLibrary => 'Your local library';

  @override
  String get unknownArtist => 'Unknown artist';

  @override
  String get noSong => 'No song';

  @override
  String get libraryViewTitle => 'Library view';

  @override
  String get libraryCategorySongs => 'Songs';

  @override
  String get libraryCategoryAlbums => 'Albums';

  @override
  String get libraryCategoryArtists => 'Artists';

  @override
  String get libraryCategoryFolders => 'Folders';

  @override
  String get libraryCategoryFavorites => 'Favorites';

  @override
  String get libraryCategoryPlaylists => 'Playlists';

  @override
  String libraryTrackCountStatus(int count) {
    return 'Library · $count tracks';
  }

  @override
  String libraryTrackCountScanningStatus(int count, int processed, int total) {
    return 'Library · $count tracks · Metadata $processed/$total';
  }

  @override
  String get search => 'Search';

  @override
  String get searchSongs => 'Search songs';

  @override
  String get closeSearch => 'Close search';

  @override
  String get searchInYourMusic => 'Search in your music';

  @override
  String get recentSearches => 'Recent searches';

  @override
  String get clearHistory => 'Clear history';

  @override
  String get searchPrompt => 'Search songs, artists, albums, or playlists';

  @override
  String get seeLess => 'Show less';

  @override
  String seeAllCount(int count) {
    return 'See all ($count)';
  }

  @override
  String get noResults => 'No results';

  @override
  String get noResultsDot => 'No results.';

  @override
  String get songOptionsTooltip => 'Song options';

  @override
  String goToAlbumItem(String album) {
    return 'Go to album · $album';
  }

  @override
  String goToArtistItem(String artist) {
    return 'Go to artist · $artist';
  }

  @override
  String get moreOptions => 'More options';

  @override
  String get newPlaylist => 'New playlist';

  @override
  String get libraryOptionsTooltip => 'Library options';

  @override
  String get chooseFolder => 'Choose folder';

  @override
  String get folderShort => 'Folder';

  @override
  String get openingYourLibrary => 'Opening your library…';

  @override
  String get favoritesEmpty => 'Your favorite songs will appear here.';

  @override
  String get emptyTracksFallback =>
      'No songs found. Refresh the folder or change your search.';

  @override
  String get pullToRefreshLibrary => 'Refresh library';

  @override
  String get filtering => 'Sorting & filtering';

  @override
  String get playNext => 'Play next';

  @override
  String get addToEndOfQueue => 'Add to end of queue';

  @override
  String get refresh => 'Refresh';

  @override
  String get orderTooltip => 'Sort';

  @override
  String get sortSongs => 'Sort songs';

  @override
  String get sortPlaylists => 'Sort playlists';

  @override
  String get descending => 'Descending';

  @override
  String get ascending => 'Ascending';

  @override
  String get sortByTitle => 'Title';

  @override
  String get sortByArtist => 'Artist';

  @override
  String get sortByAlbum => 'Album';

  @override
  String get sortByDuration => 'Duration';

  @override
  String get sortByModified => 'Date modified';

  @override
  String get sortBySize => 'Size';

  @override
  String get sortByFilename => 'File name';

  @override
  String get sortByName => 'Name';

  @override
  String get sortBySongCount => 'Song count';

  @override
  String get rootFolder => 'Root folder';

  @override
  String songsCount(int count) {
    return '$count songs';
  }

  @override
  String songsCountWithArtist(int count, String artist) {
    return '$count songs · $artist';
  }

  @override
  String tracksCount(int count) {
    return '$count tracks';
  }

  @override
  String get playAlbum => 'Play album';

  @override
  String get addAlbumToPlaylist => 'Add album to playlist';

  @override
  String get createNewPlaylist => 'Create new playlist';

  @override
  String get albumAddedToPlaylist => 'Album added to playlist';

  @override
  String get addedNext => 'Added to play next';

  @override
  String get addedToQueue => 'Added to queue';

  @override
  String get removedFromPlaylist => 'Removed from playlist';

  @override
  String get removeFromThisPlaylist => 'Remove from this playlist';

  @override
  String get addToFavorites => 'Add to favorites';

  @override
  String get removeFromFavorites => 'Remove from favorites';

  @override
  String get addToPlaylist => 'Add to playlist';

  @override
  String get songDetails => 'Song details';

  @override
  String get deleteFromDevice => 'Delete from device';

  @override
  String get createPlaylistLabel => 'Create playlist';

  @override
  String get chooseNewPlaylistName => 'Choose a new name for the playlist.';

  @override
  String get addAction => 'Add';

  @override
  String get playlistOptionsTooltip => 'Playlist options';

  @override
  String get changeCover => 'Change cover';

  @override
  String get deletePlaylist => 'Delete playlist';

  @override
  String playlistMissingCount(int count) {
    return '$count songs unavailable in this folder';
  }

  @override
  String get playlistMissingSubtitle =>
      'They are kept in case you switch back to the previous folder.';

  @override
  String get removeAction => 'Remove';

  @override
  String get savedAutomaticPlaylist => 'Saved automatic playlist';

  @override
  String get localPlaylistLabel => 'LOCAL PLAYLIST';

  @override
  String playlistDescription(int count, int minutes) {
    return '$count songs · $minutes min';
  }

  @override
  String playlistDescriptionMissing(int count, int minutes, int missing) {
    return '$count songs · $minutes min · $missing unavailable';
  }

  @override
  String get mixActive => 'Mix active';

  @override
  String get enableMix => 'Enable mix';

  @override
  String get playlistEmptyOutsideFolder =>
      'The songs in this playlist are outside the current folder.';

  @override
  String get playlistEmptyAddFromLibrary => 'Add songs from the library menu.';

  @override
  String get createPlaylistEmpty => 'Create a playlist to gather your music.';

  @override
  String playlistAvailableCount(int count) {
    return '$count available';
  }

  @override
  String playlistAvailableCountMissing(int count, int missing) {
    return '$count available · $missing unavailable';
  }

  @override
  String deletePlaylistConfirm(String name) {
    return 'Delete \"$name\"? The songs will remain on your device and in your library.';
  }

  @override
  String get mixSavedSnack => 'Mix saved in Library → Playlists';

  @override
  String get viewPlaylist => 'View playlist';

  @override
  String get deleteFromDeviceTitle => 'Delete from device?';

  @override
  String deleteFromDeviceConfirm(String title) {
    return 'The file for \"$title\" will be deleted and removed from favorites and playlists. This action cannot be undone.';
  }

  @override
  String get deleteFileButton => 'Delete file';

  @override
  String get newPlaylistTitle => 'New playlist';

  @override
  String get nameLabel => 'Name';

  @override
  String get createAction => 'Create';

  @override
  String get chooseOwnImage => 'Choose custom image';

  @override
  String get useAutomaticMosaic => 'Use automatic mosaic';

  @override
  String get imageMaxSizeError => 'Choose an image up to 8 MB.';

  @override
  String get imageTooManyPixelsError => 'The image has too many pixels.';

  @override
  String get imageSaveError => 'Could not save the image.';

  @override
  String get backToAlbums => 'Back to albums';

  @override
  String get albumOptionsTooltip => 'Album options';

  @override
  String get localAlbumLabel => 'LOCAL ALBUM';

  @override
  String get variousArtists => 'Various artists';

  @override
  String albumDescriptionKnown(int count, String duration) {
    return '$count songs · $duration known';
  }

  @override
  String albumTrackCount(int count) {
    return '$count songs';
  }

  @override
  String get currentQueueTab => 'Current queue';

  @override
  String get albumTracksTab => 'Album tracks';

  @override
  String get albumNoMatchingTracks => 'No matching songs in this album.';

  @override
  String get albumQueueEmpty => 'The queue is empty. Play the album to start.';

  @override
  String get noIndexedMusicBadge => '● No indexed music · 0 tracks';

  @override
  String get emptyLibraryTitle => 'Your library is silent';

  @override
  String get emptyLibrarySubtitle =>
      'RP Music plays local audio files stored on your device without needing an internet connection or accounts.';

  @override
  String get openingFolder => 'Opening folder…';

  @override
  String get scanDevice => 'Scan device';

  @override
  String get subfoldersIncludedNote => 'Subfolders will be included as well.';

  @override
  String get suggestedQuickPaths => 'SUGGESTED QUICK PATHS';

  @override
  String get commonFolder => 'Common folder';

  @override
  String get sdCard => 'SD Card';

  @override
  String get chooseIfAvailable => 'Choose if available';

  @override
  String get welcomeTitle1 => 'Your music, your way';

  @override
  String get welcomeDesc1 =>
      'Listen to your files on RP Music without an account or connection.';

  @override
  String get welcomeTitle2 => 'Choose where to find music';

  @override
  String get welcomeDesc2 =>
      'Pick a music folder or scan your device for compatible audio.';

  @override
  String get welcomeTitle3 => 'Controls at hand';

  @override
  String get welcomeDesc3 =>
      'Enable playback notifications to access controls from Android. You can decide later in Settings.';

  @override
  String get welcomeTitle4 => 'Press play';

  @override
  String get welcomeDesc4 =>
      'Tap a song in Library and open the player from the bottom bar. From there you can view the queue, follow lyrics, or adjust sound.';

  @override
  String get changeFolder => 'Change folder';

  @override
  String libraryReadyCount(int count) {
    return 'Library ready · $count songs';
  }

  @override
  String get notificationsEnabled => 'Notifications enabled';

  @override
  String get allowNotifications => 'Allow notifications';

  @override
  String stepOfTotal(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get openLibrary => 'Open library';

  @override
  String get chooseLater => 'Choose later';

  @override
  String get continueAction => 'Continue';

  @override
  String get openPlayerTooltip => 'Open player';

  @override
  String get nowPlayingTitle => 'Now playing';

  @override
  String get minimizePlayerLabel => 'Minimize player';

  @override
  String get showNavigationTooltip => 'Show navigation';

  @override
  String get audioOutput => 'Audio output';

  @override
  String get changeAudioOutputTooltip => 'Change audio output';

  @override
  String get soundSettings => 'Sound settings';

  @override
  String get bluetoothDevices => 'Bluetooth devices';

  @override
  String get audioOutputChangeFailed => 'Could not change audio output.';

  @override
  String get windowsSoundSettingsHint =>
      'Open System > Sound to change output.';

  @override
  String get lyrics => 'Lyrics';

  @override
  String get queue => 'Queue';

  @override
  String get volume => 'Volume';

  @override
  String get mute => 'Mute';

  @override
  String get unmute => 'Unmute';

  @override
  String volumePercentSemantic(int percent) {
    return 'Volume $percent percent';
  }

  @override
  String get playerOptionsTooltip => 'Player options';

  @override
  String get goToAlbum => 'Go to album';

  @override
  String get equalizer => 'Equalizer';

  @override
  String get shareSong => 'Share song';

  @override
  String get shareSongFailed => 'Could not share the song.';

  @override
  String get sleepTimer => 'Sleep timer';

  @override
  String sleepTimerRemaining(int minutes) {
    return '$minutes min remaining';
  }

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get cancelTimer => 'Cancel timer';

  @override
  String get timerCancelled => 'Timer cancelled';

  @override
  String timerPausedInMinutes(int minutes) {
    return 'Music will pause in $minutes min';
  }

  @override
  String get detailTitle => 'Title';

  @override
  String get detailArtists => 'Artists';

  @override
  String get detailAlbum => 'Album';

  @override
  String get detailSource => 'Source';

  @override
  String get detailFormat => 'Format';

  @override
  String get detailDuration => 'Duration';

  @override
  String get detailTrack => 'Track';

  @override
  String get detailDisc => 'Disc';

  @override
  String get detailSize => 'Size';

  @override
  String get detailLocation => 'Location';

  @override
  String get closeQueue => 'Close queue';

  @override
  String get recentlyPlayed => 'Recently played';

  @override
  String get editMix => 'Edit mix';

  @override
  String get shuffleEnabled => 'Shuffle enabled';

  @override
  String get unlockOrder => 'Unlock order';

  @override
  String get lockOrder => 'Lock order';

  @override
  String get disableQueueRepeat => 'Disable queue repeat';

  @override
  String get repeatQueueForever => 'Repeat queue endlessly';

  @override
  String get shuffleQueue => 'Shuffle queue';

  @override
  String get clearPending => 'Clear upcoming';

  @override
  String playingNowArtist(String artist) {
    return 'Playing now · $artist';
  }

  @override
  String get upNext => 'Up next';

  @override
  String get noPendingSongs => 'No upcoming songs';

  @override
  String get moveNext => 'Move to play next';

  @override
  String get moveUp => 'Move up';

  @override
  String get moveDown => 'Move down';

  @override
  String get removeFromQueue => 'Remove from queue';

  @override
  String get songRemovedFromQueue => 'Song removed';

  @override
  String get dragToReorder => 'Drag to reorder';

  @override
  String get removedFromFavorites => 'Removed from favorites';

  @override
  String get eqBasic => 'Basic';

  @override
  String get eqAdvanced => 'Advanced';

  @override
  String get eqUnavailable => 'Equalizer is not available on this device.';

  @override
  String get eqOpenSongForBands => 'Play a song to load equalizer bands.';

  @override
  String get eqDeviceNoGain =>
      'This device does not allow adjusting band gains.';

  @override
  String get eqPresets => 'Presets';

  @override
  String get eqPresetFlat => 'Flat';

  @override
  String get eqPresetBass => 'Bass';

  @override
  String get eqPresetVocals => 'Vocals';

  @override
  String get eqPresetTreble => 'Treble';

  @override
  String get eqBassLevel => 'Bass level';

  @override
  String get eqTrebleLevel => 'Treble level';

  @override
  String get eqAndroidBandsNote =>
      'The curve adapts to Android equalizer bands. Parametric filters and extra effects are unavailable.';

  @override
  String get eqPreamp => 'Preamp';

  @override
  String get eqStereoBalance => 'Stereo balance';

  @override
  String get eqBalanceCenter => 'Center';

  @override
  String eqBalanceLeft(int percent) {
    return '$percent% left';
  }

  @override
  String eqBalanceRight(int percent) {
    return '$percent% right';
  }

  @override
  String get eqPeakLimiter => 'Peak limiter';

  @override
  String get eqNoDynamics =>
      'This build does not support preamp, balance, or limiter.';

  @override
  String get eqParametricFilters => 'Parametric filters';

  @override
  String get eqRemoveFilter => 'Remove filter';

  @override
  String get eqAddFilter => 'Add filter';

  @override
  String get eqSavedProfiles => 'Saved profiles';

  @override
  String eqProfileOptions(String name) {
    return 'Options for $name';
  }

  @override
  String get eqExport => 'Export';

  @override
  String get eqSaveProfile => 'Save profile';

  @override
  String get eqImportProfile => 'Import profile';

  @override
  String get eqProfileName => 'Profile name';

  @override
  String get eqProfileTooLarge => 'The profile file is too large.';

  @override
  String get eqOperationFailed => 'Could not complete equalizer operation.';

  @override
  String eqFilterValueRange(double min, double max) {
    return 'Enter a value between $min and $max.';
  }

  @override
  String get eqParametricFilter => 'Parametric filter';

  @override
  String get eqFrequencyHz => 'Frequency (Hz)';

  @override
  String get eqGainDb => 'Gain (dB)';

  @override
  String get eqQFactor => 'Q factor · bandwidth';

  @override
  String get profile => 'Profile';

  @override
  String get profileCardSubtitle => 'Your profile, stats, and RP Rewind';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get yourProfile => 'Your profile';

  @override
  String get addPhoto => 'Add photo';

  @override
  String get changePhoto => 'Change photo';

  @override
  String get removePhoto => 'Remove photo';

  @override
  String get usernameLabel => 'Username';

  @override
  String get profileLocalNotice => 'Your profile is saved on this device.';

  @override
  String get saveProfile => 'Save profile';

  @override
  String get profileInvalidImage => 'Choose a valid image up to 12 MB.';

  @override
  String get profileSaveFailed => 'Could not save profile.';

  @override
  String get noListensYet => 'No listens recorded yet.';

  @override
  String get statsWelcome => 'Welcome to your stats';

  @override
  String statsWelcomeUser(String name) {
    return 'Welcome to your stats, $name';
  }

  @override
  String get playbackTimeSection => 'Listening time';

  @override
  String get today => 'Today';

  @override
  String get thisWeek => 'This week';

  @override
  String get thisMonth => 'This month';

  @override
  String get yourActivitySection => 'Your activity';

  @override
  String get period => 'Period';

  @override
  String get last7Days => 'Last 7 days';

  @override
  String get last30Days => 'Last 30 days';

  @override
  String get allHistory => 'All history';

  @override
  String listensCount(int count) {
    return '$count listens';
  }

  @override
  String differentSongsCount(int count) {
    return '$count different songs';
  }

  @override
  String get currentStreak => 'Current streak';

  @override
  String get longestStreak => 'Longest streak';

  @override
  String get streakOneDay => '1 day';

  @override
  String streakManyDays(int days) {
    return '$days days';
  }

  @override
  String get monthlyActivity => 'Monthly activity';

  @override
  String get dailyActivity => 'Daily activity';

  @override
  String get noActivityYet => 'No activity recorded yet.';

  @override
  String listensForBucket(String label) {
    return 'Listens on $label';
  }

  @override
  String get top5Songs => 'Top 5 songs';

  @override
  String get oldListensHistoryNote =>
      'Older listens without daily detail appear in the All history ranking.';

  @override
  String get noListensRecorded => 'No listens recorded yet';

  @override
  String get songCountThresholdNote =>
      'A song counts after listening for more than 30 seconds.';

  @override
  String get top5Artists => 'Top 5 artists';

  @override
  String get noArtistsInPeriod => 'No artists in this period yet.';

  @override
  String get listeningHabits => 'Listening habits';

  @override
  String get noListeningTimeYet => 'No listening time recorded yet';

  @override
  String get favoriteDay => 'Favorite day';

  @override
  String get mostIntenseDay => 'Your busiest day';

  @override
  String get averagePerListeningDay => 'Average per listening day';

  @override
  String get weekdayMonShort => 'Mon';

  @override
  String get weekdayTueShort => 'Tue';

  @override
  String get weekdayWedShort => 'Wed';

  @override
  String get weekdayThuShort => 'Thu';

  @override
  String get weekdayFriShort => 'Fri';

  @override
  String get weekdaySatShort => 'Sat';

  @override
  String get weekdaySunShort => 'Sun';

  @override
  String get weekdayMon => 'Monday';

  @override
  String get weekdayTue => 'Tuesday';

  @override
  String get weekdayWed => 'Wednesday';

  @override
  String get weekdayThu => 'Thursday';

  @override
  String get weekdayFri => 'Friday';

  @override
  String get weekdaySat => 'Saturday';

  @override
  String get weekdaySun => 'Sunday';

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '$minutes min $seconds s';
  }

  @override
  String durationSeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String get listeningHistorySection => 'Listening history';

  @override
  String get saveBackup => 'Save backup';

  @override
  String get saveBackupSubtitle =>
      'Choose where to save the JSON file. You can also upload it to Drive.';

  @override
  String get restoreBackup => 'Restore backup';

  @override
  String get restoreBackupSubtitle => 'Select an RP Music stats file.';

  @override
  String get backupIncompatible =>
      'The backup is incompatible, corrupted, or exceeds 32 MB.';

  @override
  String get operationFailedTryAgain =>
      'Could not complete the operation. Please try again.';

  @override
  String get backupExceeds32Mb => 'The backup exceeds 32 MB.';

  @override
  String get backupSaved => 'Stats backup saved.';

  @override
  String get restoreStatsTitle => 'Restore statistics?';

  @override
  String get restoreStatsConfirm =>
      'The backup will replace the listening history on this device.';

  @override
  String get restoreAction => 'Restore';

  @override
  String get statsRestored => 'Statistics restored.';

  @override
  String get rewindTitle => 'RP Rewind';

  @override
  String get rewindArrivesDec31 => 'Your Rewind arrives on December 31';

  @override
  String get rewindNotAvailableYet => 'No Rewind available yet';

  @override
  String get rewindLocalNote =>
      'Your recap is prepared using listens saved on this device.';

  @override
  String yourRewindYear(int year) {
    return 'Your RP Rewind $year';
  }

  @override
  String rewindYearTitle(int year) {
    return 'RP Rewind $year';
  }

  @override
  String get rewindExportFailed => 'Could not export Rewind.';

  @override
  String rewindSongsAndArtists(int songs, int artists) {
    return '$songs songs · $artists artists';
  }

  @override
  String rewindBestStreak(int days) {
    return 'Best streak · $days days';
  }

  @override
  String rewindMostActiveDay(String date) {
    return 'Most active day · $date';
  }

  @override
  String rewindMostActiveMonth(int month, int year) {
    return 'Most active month · $month/$year';
  }

  @override
  String rewindTopGenre(String genre) {
    return 'Top genre · $genre';
  }

  @override
  String rewindMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String rewindArtistOfYearLabel(String artist) {
    return 'Artist of the year · $artist';
  }

  @override
  String rewindSinceDate(String date, String name) {
    return 'Since $date · $name';
  }

  @override
  String get rewindMyMusicalYear => 'My musical year';

  @override
  String get rewindYourMusicalYear => 'Your musical year';

  @override
  String rewindListensSince(String date) {
    return 'Listens since $date';
  }

  @override
  String get rewindListeningTime => 'Listening time';

  @override
  String rewindMinutesLong(int minutes) {
    return '$minutes minutes';
  }

  @override
  String get rewindYourSongOfYear => 'Your song of the year';

  @override
  String get rewindYourArtistOfYear => 'Your artist of the year';

  @override
  String get rewindHowYouListened => 'How you listened';

  @override
  String get rewindFormatStory => 'Story';

  @override
  String get rewindFormatSquare => 'Square';

  @override
  String get rewindFormatPortrait => 'Portrait';

  @override
  String get rewindCoverColor => 'Cover color';

  @override
  String get rewindSavePng => 'Save PNG';

  @override
  String get shareAction => 'Share';

  @override
  String get appearLessInMix => 'Will appear less in your mix';

  @override
  String get dailyMixAddSongs =>
      'Add songs to your library to listen to your daily mix.';

  @override
  String get dailyMixUnavailable =>
      'Today\'s mix songs are no longer available in your library.';

  @override
  String get regenerateMix => 'Regenerate mix';

  @override
  String get dailyMixFavsOnly => 'A selection with your favorites.';

  @override
  String get dailyMixSelectionToday =>
      'A selection from your library for today.';

  @override
  String dailyMixFavsAndArtists(String artists) {
    return 'Your favorites and music by $artists.';
  }

  @override
  String dailyMixTodayWithArtists(String artists) {
    return 'A selection for today with $artists.';
  }

  @override
  String todayYourMixIs(String title) {
    return 'Today your mix is $title';
  }

  @override
  String mixSongsAndDescription(int count, String description) {
    return '$count songs · $description';
  }

  @override
  String playTrackTitle(String title) {
    return 'Play $title';
  }

  @override
  String get playMix => 'Play mix';

  @override
  String get playMixShuffle => 'Shuffle mix';

  @override
  String get mixPreferences => 'Mix preferences';

  @override
  String mixResetDislikedPrompt(int count) {
    return 'You marked $count songs as \"Not interested\". Include them at normal frequency again?';
  }

  @override
  String get resetAction => 'Reset';

  @override
  String get saveAsPlaylist => 'Save as playlist';

  @override
  String get holdSongForRecommendations =>
      'Long-press a song to fine-tune your recommendations.';

  @override
  String get notInterested => 'Not interested';

  @override
  String get notInterestedSubtitle => 'Show this song less and refresh the mix';

  @override
  String get collageStyle => 'Collage style';

  @override
  String get collageMosaic => 'Mosaic';

  @override
  String get collageOrbit => 'Orbit';

  @override
  String get collageCutouts => 'Cutouts';

  @override
  String get collageFan => 'Fan';

  @override
  String get monthJanShort => 'Jan';

  @override
  String get monthFebShort => 'Feb';

  @override
  String get monthMarShort => 'Mar';

  @override
  String get monthAprShort => 'Apr';

  @override
  String get monthMayShort => 'May';

  @override
  String get monthJunShort => 'Jun';

  @override
  String get monthJulShort => 'Jul';

  @override
  String get monthAugShort => 'Aug';

  @override
  String get monthSepShort => 'Sep';

  @override
  String get monthOctShort => 'Oct';

  @override
  String get monthNovShort => 'Nov';

  @override
  String get monthDecShort => 'Dec';

  @override
  String get joinAnd => ' and ';

  @override
  String get syncedLyrics => 'Synced lyrics';

  @override
  String get lyricPreviewLine1 => 'The city sounds';

  @override
  String get lyricPreviewLine2 => 'And I follow the beat';

  @override
  String get lyricStyleOriginal => 'Original RP';

  @override
  String get lyricStyleKaraoke => 'Karaoke';

  @override
  String get lyricStyleSoftFocus => 'Soft focus';

  @override
  String get lyricStylePulse => 'Pulse';

  @override
  String get unlockLyrics => 'Unlock lyrics';

  @override
  String get lockLyrics => 'Lock lyrics';

  @override
  String get followSong => 'Follow song';

  @override
  String get openStage => 'Open stage';

  @override
  String get importLrcOrTxt => 'Import LRC or TXT';

  @override
  String get exitStage => 'Exit stage';

  @override
  String get tapBackdropToHideControls => 'Tap backdrop to hide controls';

  @override
  String get lyricsReadFailed => 'Could not read saved lyrics.';

  @override
  String get lyricsFileTooLargeOrUnreadable =>
      'File exceeds 256 KB or could not be read.';

  @override
  String get lyricsFileTooLarge => 'File exceeds 256 KB.';

  @override
  String get lyricsFileEmpty => 'The file is empty.';

  @override
  String get lyricsImportFailed => 'Could not import lyrics.';

  @override
  String get importLyricsPrompt => 'Import lyrics in LRC or TXT format.';

  @override
  String get searchingLyrics => 'Searching lyrics…';

  @override
  String get noLyricsAvailable => 'No lyrics available.';

  @override
  String get importLyrics => 'Import lyrics';

  @override
  String get lyricsNoSyncTimes => 'This copy does not include sync timestamps.';

  @override
  String get mixVolume => 'Volume';

  @override
  String get mixEqualizer => 'Equalizer';

  @override
  String get mixEffects => 'Effects';

  @override
  String get mixPosition => 'Position';

  @override
  String get mixCustom => 'Custom';

  @override
  String get mixFade => 'Fade';

  @override
  String get mixPresetWave => 'Wave';

  @override
  String get mixPresetCut => 'Cut';

  @override
  String get mixPresetRhythmicCut => 'Rhythmic cut';

  @override
  String get mixVolUniform => 'Uniform';

  @override
  String get mixVolSmooth => 'Smooth';

  @override
  String get mixVolLateIn => 'Late entry';

  @override
  String get mixVolQuickOut => 'Quick exit';

  @override
  String get mixEqFlat => 'Flat';

  @override
  String get mixEqReduceBass => 'Reduce bass';

  @override
  String get mixEqBoostMids => 'Boost mids';

  @override
  String get mixEqSoftenTreble => 'Soften treble';

  @override
  String get mixFxNone => 'No effect';

  @override
  String get mixFxSoftLowPass => 'Soft low-pass';

  @override
  String get mixFxStrongLowPass => 'Strong low-pass';

  @override
  String get mixFxSoftHighPass => 'Soft high-pass';

  @override
  String get mixFxStrongHighPass => 'Strong high-pass';

  @override
  String get mixPreviewInterrupted => 'Preview playback was interrupted.';

  @override
  String get mixTransitionPlayFailed => 'Could not play this transition.';

  @override
  String get mixReadingAudio => 'Reading audio…';

  @override
  String get mixWaveUnavailable => 'Waveform unavailable';

  @override
  String get mixEntry => 'Incoming';

  @override
  String get mixExit => 'Outgoing';

  @override
  String mixStep(String lane, int step) {
    return '$lane · Step $step';
  }

  @override
  String get mixSilence => 'Silence';

  @override
  String get mixCrossfadeStart => 'Crossfade start';

  @override
  String get mixStopPreview => 'Stop preview';

  @override
  String get mixLoopPreview => 'Loop preview';

  @override
  String get mixSave => 'Save mix';

  @override
  String get mixPrevTransition => 'Previous transition';

  @override
  String get mixNextTransition => 'Next transition';

  @override
  String mixTransitionCounter(int current, int total) {
    return 'Transition $current of $total';
  }

  @override
  String get mixNeedsDurations =>
      'Both track durations are needed to edit this transition.';

  @override
  String mixBarsCount(int count) {
    return '$count bars';
  }

  @override
  String mixDurationSeconds(int seconds) {
    return 'Duration · $seconds s';
  }

  @override
  String get mixFullTransition => 'Full transition';

  @override
  String get mixVolPresetsBoth => 'Volume presets · both tracks';

  @override
  String get mixVolBySteps => 'Step volume';

  @override
  String get mixLinear => 'Linear';

  @override
  String get mixEqualPower => 'Equal power';

  @override
  String get mixInCurve => 'Incoming curve';

  @override
  String get mixOutCurve => 'Outgoing curve';

  @override
  String get mixEqPresets => 'Equalizer presets';

  @override
  String get mixMids => 'Mids';

  @override
  String get mixEffectsPresets => 'Effects presets';

  @override
  String get mixNoFilter => 'No filter';

  @override
  String mixLowPassPercent(int percent) {
    return 'Low-pass · $percent%';
  }

  @override
  String mixHighPassPercent(int percent) {
    return 'High-pass · $percent%';
  }

  @override
  String get mixUseAuto => 'Use automatic';

  @override
  String get mixMajor => 'major';

  @override
  String get mixMinor => 'minor';

  @override
  String get noteC => 'C';

  @override
  String get noteCSharp => 'C♯';

  @override
  String get noteD => 'D';

  @override
  String get noteEFlat => 'E♭';

  @override
  String get noteE => 'E';

  @override
  String get noteF => 'F';

  @override
  String get noteFSharp => 'F♯';

  @override
  String get noteG => 'G';

  @override
  String get noteAFlat => 'A♭';

  @override
  String get noteA => 'A';

  @override
  String get noteBFlat => 'B♭';

  @override
  String get noteB => 'B';

  @override
  String get searchInSettings => 'Search in settings';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get noSettingsFound => 'No settings found';

  @override
  String get preferencesSection => 'Preferences';

  @override
  String get appearance => 'Appearance';

  @override
  String get appearanceSubtitle => 'Themes, dark mode, and playlist view';

  @override
  String get playback => 'Playback';

  @override
  String get playbackSubtitle => 'Repeat, crossfade, and normalization';

  @override
  String get library => 'Library';

  @override
  String get librarySettingsSubtitle => 'Music folder and permissions';

  @override
  String get language => 'Language';

  @override
  String get languageSystem => 'System language';

  @override
  String get statsBackup => 'Stats backup';

  @override
  String get statsBackupSubtitle => 'Save or restore your listening history';

  @override
  String get supportProjectSection => 'Support the project';

  @override
  String get starOnGitHub => 'Star on GitHub';

  @override
  String get starOnGitHubSubtitle =>
      'Enjoying RP Music? You can support the project with a star.';

  @override
  String get systemSection => 'System';

  @override
  String get backgroundPlayback => 'Background playback';

  @override
  String get systemControlsSubtitle => 'System controls';

  @override
  String get homeScreen => 'Home screen';

  @override
  String get playbackWidgetSubtitle => 'Playback widget';

  @override
  String get informationSection => 'Information';

  @override
  String get aboutRpMusic => 'About RP Music';

  @override
  String get appVersionSubtitle => 'App version';

  @override
  String get versionAndUpdatesSubtitle => 'Version and updates';

  @override
  String get customizationSection => 'Customization';

  @override
  String get themes => 'Themes';

  @override
  String get liquidGlassBackground => 'Liquid Glass background';

  @override
  String get blurredCover => 'Blurred cover art';

  @override
  String get coverColorsOption => 'Cover art colors';

  @override
  String get playlistViewSetting => 'Playlist view';

  @override
  String get playlistViewList => 'List';

  @override
  String get playlistViewCards => 'Cards';

  @override
  String get darkTheme => 'Dark theme';

  @override
  String get amoledBlack => 'AMOLED black';

  @override
  String get amoledBlackSubtitle =>
      'Use a pure black background with dark theme.';

  @override
  String get appColor => 'App color';

  @override
  String get accentOriginal => 'Original';

  @override
  String get accentSlateBlue => 'Slate blue';

  @override
  String get accentSageGreen => 'Sage green';

  @override
  String get accentMauve => 'Mauve';

  @override
  String get accentClayRose => 'Clay rose';

  @override
  String get accentSand => 'Sand';

  @override
  String get coverColorsSetting => 'Cover art colors';

  @override
  String get coverColorsSubtitle =>
      'Adapt the app accent color to the playing song.';

  @override
  String get fluidAnimations => 'Fluid animations';

  @override
  String get fluidAnimationsSubtitle =>
      'Smooth navigation and song transitions in the player.';

  @override
  String get mixCollageSection => 'Mix collage';

  @override
  String get rotateCollageDaily => 'Change style every day';

  @override
  String get artistImagesSection => 'Artist images';

  @override
  String get artistPhotos => 'Artist photos';

  @override
  String get artistPhotosSubtitle =>
      'When enabled, artist name and a track are queried on Deezer; Wikimedia serves as fallback by name. Photos are stored on this device.';

  @override
  String get interfaceSize => 'Interface size';

  @override
  String get resetSizeTooltip => 'Reset size';

  @override
  String get appIcon => 'App icon';

  @override
  String currentIcon(String name) {
    return 'Current icon: $name';
  }

  @override
  String get appIconChangeFailed => 'Could not change the app icon.';

  @override
  String get appIconAuto => 'Automatic';

  @override
  String get appIconOriginal => 'Original';

  @override
  String get appIconChristmas => 'Christmas';

  @override
  String get appIconMonochrome => 'Monochrome';

  @override
  String get queueSection => 'Queue';

  @override
  String get repeat => 'Repeat';

  @override
  String get repeatSettingOff => 'Off';

  @override
  String get repeatSettingAll => 'Whole queue';

  @override
  String get repeatSettingOne => 'One song';

  @override
  String get transitionsSection => 'Transitions';

  @override
  String get gaplessPlayback => 'Gapless playback';

  @override
  String get gaplessSubtitle => 'Applies to transitions without crossfade.';

  @override
  String get localMixer => 'Local mixer';

  @override
  String get localMixerSubtitle =>
      'Beat-matches the incoming track to the previous one when rhythms are compatible.';

  @override
  String get crossfadeSongs => 'Crossfade between songs';

  @override
  String get crossfadeSubtitle => 'Blends tracks when advancing automatically.';

  @override
  String get manualCrossfade => 'Crossfade on manual skip';

  @override
  String get manualCrossfadeSubtitle =>
      'Applies when skipping or picking another song while music is playing.';

  @override
  String durationSecondsLabel(int seconds) {
    return 'Duration: $seconds s';
  }

  @override
  String secondsShortValue(int seconds) {
    return '$seconds s';
  }

  @override
  String get volumeSection => 'Volume';

  @override
  String get replayGainTitle => 'Volume normalization (ReplayGain)';

  @override
  String get replayGainOff => 'Off';

  @override
  String get replayGainTrack => 'Per track';

  @override
  String get replayGainAlbum => 'Per album';

  @override
  String get systemTraySection => 'System tray';

  @override
  String get closeToTrayTitle => 'Keep playing when closing window';

  @override
  String get closeToTraySubtitle =>
      'To exit RP Music completely, choose Quit in the tray.';

  @override
  String get notificationsSection => 'Notifications';

  @override
  String get playbackControls => 'Playback controls';

  @override
  String get permissionGranted => 'Permission granted';

  @override
  String get permissionDisabled => 'Permission disabled';

  @override
  String get permissionUnchecked => 'Permission status unchecked';

  @override
  String get requestPermission => 'Request permission';

  @override
  String get openNotificationSettings => 'Open notification settings';

  @override
  String get batteryAndDiagnostics => 'Battery and diagnostics';

  @override
  String get batteryRestrictions => 'Battery restrictions';

  @override
  String get batteryRestrictionsSubtitle =>
      'Check whether Android limits the app in the background.';

  @override
  String get mediaDiagnostics => 'Media diagnostics';

  @override
  String get mediaDiagnosticsSubtitle => 'Inspect audio and service status.';

  @override
  String get playbackWidgetSection => 'Playback widget';

  @override
  String get homeScreenControls => 'Home screen controls';

  @override
  String get homeScreenControlsSubtitle =>
      'Cover art, pause, and track switching without opening RP Music.';

  @override
  String get addWidget => 'Add widget';

  @override
  String get addWidgetManualHint =>
      'Long-press the home screen → Widgets → RP Music.';

  @override
  String get allowDeleteTitle => 'Allow deleting files?';

  @override
  String get allowDeleteDesc =>
      'Android will ask you to select the same music folder to grant write permission. You can still listen if you cancel.';

  @override
  String get storageSection => 'Storage';

  @override
  String get librarySource => 'Library source';

  @override
  String get wholeDevice => 'Whole device';

  @override
  String get musicFolder => 'Music folder';

  @override
  String get includesSubfolders => 'Includes subfolders.';

  @override
  String get androidIndexedAudio =>
      'Audio indexed by Android. Requires read permission.';

  @override
  String get scanDrivesAudio => 'Scans available drives for audio files.';

  @override
  String get notSelected => 'Not selected';

  @override
  String get scanFiltersSection => 'Scan filters';

  @override
  String get minimumDuration => 'Minimum duration';

  @override
  String get noMinimum => 'No minimum';

  @override
  String secondsCount(int seconds) {
    return '$seconds seconds';
  }

  @override
  String get oneMinute => '1 minute';

  @override
  String get twoMinutes => '2 minutes';

  @override
  String get excludeFolder => 'Exclude folder';

  @override
  String get excludeFolderSubtitle => 'Subfolders are also excluded.';

  @override
  String get removeExclusion => 'Remove exclusion';

  @override
  String get filePermissionsSection => 'File permissions';

  @override
  String get allowDeletingFiles => 'Allow deleting files';

  @override
  String get chooseMusicFolderFirst => 'Choose a music folder first.';

  @override
  String get folderWriteGranted => 'Permission granted for this folder.';

  @override
  String get permissionCheckFailed => 'Could not check permission.';

  @override
  String get checkingPermission => 'Checking permission…';

  @override
  String get permissionNotGranted => 'Permission not granted.';

  @override
  String get aboutGithubLinkFailed => 'Could not open the GitHub link.';

  @override
  String aboutVersionBeta(String version) {
    return 'Version $version · Beta';
  }

  @override
  String get aboutDevelopment => 'Development';

  @override
  String get aboutCreatorDeveloper => 'Creator and developer';

  @override
  String get aboutAndroidTester => 'Android tester';

  @override
  String get aboutLinks => 'Links';

  @override
  String get aboutSourceCode => 'Source code';

  @override
  String get aboutReportIssue => 'Report an issue';

  @override
  String get aboutLicenses => 'Licenses';

  @override
  String get aboutLicenseAndNotices => 'License and notices';

  @override
  String get aboutLicenseSubtitle => 'GPL-3.0-or-later and third-party notices';

  @override
  String get aboutDocuments => 'Documents';

  @override
  String get aboutRpMusicLicense => 'RP Music license';

  @override
  String get aboutThirdPartyNotices => 'Third-party notices';

  @override
  String get aboutAndroidComponents => 'Android components';

  @override
  String get aboutWindowsAudio => 'Windows audio';

  @override
  String get aboutLibrariesAndResources => 'Libraries and resources';

  @override
  String get aboutLicensesByComponent => 'Licenses by component';

  @override
  String get themeBuiltInSection => 'Included in RP Music';

  @override
  String get themeDownloadedSection => 'Downloaded';

  @override
  String get themeImport => 'Import theme';

  @override
  String get themeRemoveTooltip => 'Remove theme';

  @override
  String get themeCatalogSection => 'Catalog';

  @override
  String get themeAvailable => 'Available themes';

  @override
  String get themeRefreshCatalog => 'Refresh catalog';

  @override
  String get themeCatalogError => 'Could not open the catalog';

  @override
  String get themeUpdateAvailable => 'Update available';

  @override
  String get themeInstalled => 'Installed';

  @override
  String get themeUpdateAction => 'Update theme';

  @override
  String get themeDownloadAction => 'Download';

  @override
  String get themeLoadError => 'Could not read, download, or save the theme.';

  @override
  String get updateCurrent => 'Current';

  @override
  String get updateNew => 'New';

  @override
  String updateCurrentVersionLabel(String version) {
    return 'Current version: $version';
  }

  @override
  String updateNewVersionLabel(String version) {
    return 'New version: $version';
  }

  @override
  String get updateWhatsNew => 'What\'s new';

  @override
  String updateDownloadingPercent(int percent) {
    return 'Downloading $percent%';
  }

  @override
  String get updateManualAndroidHint =>
      'Download from the official page and open the APK in Files. Do not uninstall the app.';

  @override
  String get updateExportAndroidHint =>
      'You can cancel the download. Afterwards you can save the APK and open it from Files.';

  @override
  String get updateAutoAndroidHint =>
      'Download happens here. Android will ask you to confirm installation.';

  @override
  String get updateWindowsHint =>
      'The ZIP downloads here. Afterwards extract it and close the previous version from the tray.';

  @override
  String get updateLater => 'Later';

  @override
  String get updateCancelDownload => 'Cancel download';

  @override
  String get updateDownloadFromWeb => 'Download from web';

  @override
  String get updateAction => 'Update';

  @override
  String get updateSaveApk => 'Save APK';

  @override
  String get updateInstallAction => 'Install update';

  @override
  String get updateShowZip => 'Show downloaded ZIP';

  @override
  String get updateAvailableTitle => 'Update available';

  @override
  String get updatesSection => 'Updates';

  @override
  String get updateCheckOnStart => 'Check on app launch';

  @override
  String get updateCheckOnStartSubtitle =>
      'When opening RP Music from cold start.';

  @override
  String get updateIncludePreviews => 'Include preview versions';

  @override
  String get updateChecking => 'Checking…';

  @override
  String get updateCheckNow => 'Check for updates';

  @override
  String get updateViewAction => 'View update';

  @override
  String get diagnosticsConsulting => 'Checking…';

  @override
  String get diagnosticsUnavailable => 'Unavailable';

  @override
  String get diagnosticsActive => 'active';

  @override
  String get diagnosticsPaused => 'paused';

  @override
  String get diagnosticsNoneRecorded => 'none recorded';

  @override
  String diagnosticsHeader(String version) {
    return 'RP Music $version · media diagnostics';
  }

  @override
  String diagnosticsPlaybackState(String state) {
    return 'Playback: $state';
  }

  @override
  String diagnosticsAudioLine(String state, int seconds, int queue, int index) {
    return 'Audio: $state; position: ${seconds}s; queue: $queue; index: $index';
  }

  @override
  String diagnosticsLastSystemError(String error) {
    return 'Last service error: $error';
  }

  @override
  String diagnosticsLastPlaybackError(String error) {
    return 'Last audio error: $error';
  }

  @override
  String get diagnosticsRecentEvents => 'Recent events (current session):';

  @override
  String get diagnosticsOperationFailed => 'Could not complete the operation.';

  @override
  String get diagnosticsCopyText => 'Copy text';

  @override
  String get diagnosticsTextCopied => 'Text copied.';

  @override
  String get diagnosticsExportLog => 'Export log';

  @override
  String get diagnosticsExportCancelled => 'Export cancelled.';

  @override
  String get diagnosticsLogExported => 'Log exported.';

  @override
  String get diagnosticsImportLog => 'Import log';

  @override
  String get diagnosticsImportCancelled => 'Import cancelled.';

  @override
  String get diagnosticsLogTooLarge => 'The log exceeds 256 KB.';

  @override
  String get diagnosticsLogImported =>
      'Log imported for reading. It is not executed or sent to any server.';

  @override
  String get mediaToolsCreateEdit => 'Create an edit';

  @override
  String get mediaToolsQueryFailed => 'Could not query add-ons.';

  @override
  String get mediaToolsWindowsPending =>
      'The Windows editor is pending. RP Music keeps normal playback.';

  @override
  String get mediaToolsInstallHint =>
      'Install the RP Edits add-on to create videos. Installed separately and does not modify your music.';

  @override
  String get mediaToolsEditCopy => 'Edit a copy of this song';

  @override
  String get mediaToolsOpenFailed =>
      'Could not open the editor. Check its installation and try again.';

  @override
  String get themeModeTitle => 'Theme mode';

  @override
  String get themeModeSystem => 'Follow system';

  @override
  String get themeModeLight => 'Light theme';

  @override
  String get hapticFeedback => 'Haptic feedback';

  @override
  String get hapticFeedbackSubtitle =>
      'Gentle vibration when dragging the navigation bar or tapping main controls.';

  @override
  String get enabledLabel => 'Enabled';

  @override
  String get disabledLabel => 'Disabled';

  @override
  String get skipSilenceTitle => 'Skip silence';

  @override
  String get skipSilenceSubtitle =>
      'Skips long silent sections during playback.';

  @override
  String get audioFocusSection => 'Headphones and interruptions';

  @override
  String get pauseOnDisconnectTitle => 'Pause when headphones disconnect';

  @override
  String get pauseOnDisconnectSubtitle =>
      'Automatically pauses playback if wired headphones or Bluetooth disconnect.';

  @override
  String get audioInterruptionsTitle => 'On audio interruptions';

  @override
  String get audioInterruptionPause => 'Pause and resume';

  @override
  String get audioInterruptionDuck => 'Lower volume';

  @override
  String get audioInterruptionIgnore => 'Ignore';

  @override
  String get lyricFontSizeTitle => 'Lyric font size';

  @override
  String get lyricFontSizeCompact => 'Compact';

  @override
  String get lyricFontSizeNormal => 'Normal';

  @override
  String get lyricFontSizeLarge => 'Large';

  @override
  String get keepScreenOnLyricsTitle => 'Keep screen on';

  @override
  String get keepScreenOnLyricsSubtitle =>
      'Prevents the screen from turning off while viewing lyrics.';

  @override
  String get cacheAndMaintenanceSection => 'Cache and maintenance';

  @override
  String get storageCacheTitle => 'Stored cache';

  @override
  String get storageCacheCalculating => 'Calculating size…';

  @override
  String storageCacheBreakdown(
    String thumbnails,
    String portraits,
    String lyrics,
  ) {
    return 'Thumbnails: $thumbnails · Portraits: $portraits · Lyrics: $lyrics';
  }

  @override
  String get clearCacheAction => 'Clear visual cache';

  @override
  String get clearCacheConfirmTitle => 'Clear visual cache?';

  @override
  String get clearCacheConfirmBody =>
      'Removes cached cover thumbnails and artist portraits to free up space. Your playlists, favorites, lyrics, and stats are kept.';

  @override
  String get cacheClearedMessage => 'Visual cache cleared.';

  @override
  String get rescanMetadataTitle => 'Rescan metadata';

  @override
  String get rescanMetadataSubtitle =>
      'Re-reads title, artist, album, and artwork from your library.';

  @override
  String get rescanMetadataDone => 'Metadata updated.';

  @override
  String get backupSectionSubtitle => 'Stats, local playlists, and favorites';

  @override
  String get playlistsBackupSection => 'Playlists and favorites';

  @override
  String get exportPlaylistsTitle => 'Export playlists and favorites';

  @override
  String get exportPlaylistsSubtitle =>
      'Saves your manual playlists and favorites to a JSON file.';

  @override
  String get restorePlaylistsTitle => 'Restore playlists and favorites';

  @override
  String get restorePlaylistsSubtitle =>
      'Imports and merges a previous JSON backup.';

  @override
  String get restorePlaylistsConfirm =>
      'Favorites will be added and manual playlists from the file will be updated. Your other local playlists are kept.';

  @override
  String get playlistsBackupSaved => 'Playlists backup saved.';

  @override
  String playlistsBackupRestored(int playlists, int favorites) {
    return 'Restored $playlists playlists and $favorites favorites.';
  }
}
