// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'RP Music';

  @override
  String get navLibrary => 'Mediathek';

  @override
  String get navDailyMix => 'Tages-Mix';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get save => 'Speichern';

  @override
  String get apply => 'Anwenden';

  @override
  String get delete => 'Löschen';

  @override
  String get close => 'Schließen';

  @override
  String get back => 'Zurück';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get understood => 'Verstanden';

  @override
  String get undo => 'Rückgängig';

  @override
  String get play => 'Abspielen';

  @override
  String get pause => 'Pause';

  @override
  String get previous => 'Zurück';

  @override
  String get next => 'Weiter';

  @override
  String get shuffle => 'Zufall';

  @override
  String get repeatOff => 'Wiederholung aus';

  @override
  String get repeatOne => 'Titel wiederholen';

  @override
  String get repeatAll => 'Alle wiederholen';

  @override
  String get favorite => 'Favorit';

  @override
  String get localAudio => 'Lokales Audio';

  @override
  String get audioFormatFallback => 'Audio';

  @override
  String get chooseSongPrompt => 'Wähle einen Titel';

  @override
  String get yourLocalLibrary => 'Deine lokale Mediathek';

  @override
  String get unknownArtist => 'Unbekannter Künstler';

  @override
  String get noSong => 'Kein Titel';

  @override
  String get libraryViewTitle => 'Mediathek-Ansicht';

  @override
  String get libraryCategorySongs => 'Titel';

  @override
  String get libraryCategoryAlbums => 'Alben';

  @override
  String get libraryCategoryArtists => 'Künstler';

  @override
  String get libraryCategoryFolders => 'Ordner';

  @override
  String get libraryCategoryFavorites => 'Favoriten';

  @override
  String get libraryCategoryPlaylists => 'Playlists';

  @override
  String libraryTrackCountStatus(int count) {
    return 'Mediathek · $count Titel';
  }

  @override
  String libraryTrackCountScanningStatus(int count, int processed, int total) {
    return 'Mediathek · $count Titel · Metadaten $processed/$total';
  }

  @override
  String get search => 'Suchen';

  @override
  String get searchSongs => 'Titel suchen';

  @override
  String get closeSearch => 'Suche schließen';

  @override
  String get searchInYourMusic => 'In deiner Musik suchen';

  @override
  String get recentSearches => 'Letzte Suchen';

  @override
  String get clearHistory => 'Verlauf löschen';

  @override
  String get searchPrompt =>
      'Suche nach Titeln, Künstlern, Alben oder Playlists';

  @override
  String get seeLess => 'Weniger anzeigen';

  @override
  String seeAllCount(int count) {
    return 'Alle anzeigen ($count)';
  }

  @override
  String get noResults => 'Keine Ergebnisse';

  @override
  String get noResultsDot => 'Keine Ergebnisse.';

  @override
  String get songOptionsTooltip => 'Titeloptionen';

  @override
  String goToAlbumItem(String album) {
    return 'Zum Album · $album';
  }

  @override
  String goToArtistItem(String artist) {
    return 'Zum Künstler · $artist';
  }

  @override
  String get moreOptions => 'Weitere Optionen';

  @override
  String get newPlaylist => 'Neue Playlist';

  @override
  String get libraryOptionsTooltip => 'Mediathek-Optionen';

  @override
  String get chooseFolder => 'Ordner wählen';

  @override
  String get folderShort => 'Ordner';

  @override
  String get openingYourLibrary => 'Mediathek wird geöffnet…';

  @override
  String get favoritesEmpty => 'Deine Lieblingstitel erscheinen hier.';

  @override
  String get emptyTracksFallback =>
      'Keine Titel gefunden. Aktualisiere den Ordner oder ändere deine Suche.';

  @override
  String get pullToRefreshLibrary => 'Mediathek aktualisieren';

  @override
  String get filtering => 'Sortierung';

  @override
  String get playNext => 'Als Nächstes abspielen';

  @override
  String get addToEndOfQueue => 'Ans Ende der Warteschlange';

  @override
  String get refresh => 'Aktualisieren';

  @override
  String get orderTooltip => 'Sortieren';

  @override
  String get sortSongs => 'Titel sortieren';

  @override
  String get sortPlaylists => 'Playlists sortieren';

  @override
  String get descending => 'Absteigend';

  @override
  String get ascending => 'Aufsteigend';

  @override
  String get sortByTitle => 'Titel';

  @override
  String get sortByArtist => 'Künstler';

  @override
  String get sortByAlbum => 'Album';

  @override
  String get sortByDuration => 'Dauer';

  @override
  String get sortByModified => 'Änderungsdatum';

  @override
  String get sortBySize => 'Größe';

  @override
  String get sortByFilename => 'Dateiname';

  @override
  String get sortByName => 'Name';

  @override
  String get sortBySongCount => 'Titelanzahl';

  @override
  String get rootFolder => 'Stammordner';

  @override
  String songsCount(int count) {
    return '$count Titel';
  }

  @override
  String songsCountWithArtist(int count, String artist) {
    return '$count Titel · $artist';
  }

  @override
  String tracksCount(int count) {
    return '$count Titel';
  }

  @override
  String get playAlbum => 'Album abspielen';

  @override
  String get addAlbumToPlaylist => 'Album zur Playlist hinzufügen';

  @override
  String get createNewPlaylist => 'Neue Playlist erstellen';

  @override
  String get albumAddedToPlaylist => 'Album zur Playlist hinzugefügt';

  @override
  String get addedNext => 'Als Nächstes hinzugefügt';

  @override
  String get addedToQueue => 'Zur Warteschlange hinzugefügt';

  @override
  String get removedFromPlaylist => 'Aus Playlist entfernt';

  @override
  String get removeFromThisPlaylist => 'Aus dieser Playlist entfernen';

  @override
  String get addToFavorites => 'Zu Favoriten hinzufügen';

  @override
  String get removeFromFavorites => 'Aus Favoriten entfernen';

  @override
  String get addToPlaylist => 'Zur Playlist hinzufügen';

  @override
  String get songDetails => 'Titeldetails';

  @override
  String get deleteFromDevice => 'Vom Gerät löschen';

  @override
  String get createPlaylistLabel => 'Playlist erstellen';

  @override
  String get chooseNewPlaylistName =>
      'Wähle einen neuen Namen für die Playlist.';

  @override
  String get addAction => 'Hinzufügen';

  @override
  String get playlistOptionsTooltip => 'Playlist-Optionen';

  @override
  String get changeCover => 'Cover ändern';

  @override
  String get deletePlaylist => 'Playlist löschen';

  @override
  String playlistMissingCount(int count) {
    return '$count Titel in diesem Ordner nicht verfügbar';
  }

  @override
  String get playlistMissingSubtitle =>
      'Sie bleiben erhalten, falls du zum vorherigen Ordner zurückwechselst.';

  @override
  String get removeAction => 'Entfernen';

  @override
  String get savedAutomaticPlaylist => 'Gespeicherte automatische Playlist';

  @override
  String get localPlaylistLabel => 'LOKALE PLAYLIST';

  @override
  String playlistDescription(int count, int minutes) {
    return '$count Titel · $minutes Min.';
  }

  @override
  String playlistDescriptionMissing(int count, int minutes, int missing) {
    return '$count Titel · $minutes Min. · $missing nicht verfügbar';
  }

  @override
  String get mixActive => 'Mix aktiv';

  @override
  String get enableMix => 'Mix aktivieren';

  @override
  String get playlistEmptyOutsideFolder =>
      'Die Titel dieser Playlist liegen außerhalb des aktuellen Ordners.';

  @override
  String get playlistEmptyAddFromLibrary =>
      'Füge Titel über das Mediathek-Menü hinzu.';

  @override
  String get createPlaylistEmpty =>
      'Erstelle eine Playlist, um deine Musik zu sammeln.';

  @override
  String playlistAvailableCount(int count) {
    return '$count verfügbar';
  }

  @override
  String playlistAvailableCountMissing(int count, int missing) {
    return '$count verfügbar · $missing nicht verfügbar';
  }

  @override
  String deletePlaylistConfirm(String name) {
    return '„$name“ löschen? Die Titel bleiben auf deinem Gerät und in deiner Mediathek.';
  }

  @override
  String get mixSavedSnack => 'Mix gespeichert unter Mediathek → Playlists';

  @override
  String get viewPlaylist => 'Playlist ansehen';

  @override
  String get deleteFromDeviceTitle => 'Vom Gerät löschen?';

  @override
  String deleteFromDeviceConfirm(String title) {
    return 'Die Datei „$title“ wird gelöscht und aus Favoriten und Playlists entfernt. Dies kann nicht rückgängig gemacht werden.';
  }

  @override
  String get deleteFileButton => 'Datei löschen';

  @override
  String get newPlaylistTitle => 'Neue Playlist';

  @override
  String get nameLabel => 'Name';

  @override
  String get createAction => 'Erstellen';

  @override
  String get chooseOwnImage => 'Eigenes Bild wählen';

  @override
  String get useAutomaticMosaic => 'Automatisches Mosaik verwenden';

  @override
  String get imageMaxSizeError => 'Wähle ein Bild bis maximal 8 MB.';

  @override
  String get imageTooManyPixelsError => 'Das Bild hat zu viele Pixel.';

  @override
  String get imageSaveError => 'Bild konnte nicht gespeichert werden.';

  @override
  String get backToAlbums => 'Zurück zu den Alben';

  @override
  String get albumOptionsTooltip => 'Albumoptionen';

  @override
  String get localAlbumLabel => 'LOKALES ALBUM';

  @override
  String get variousArtists => 'Verschiedene Künstler';

  @override
  String albumDescriptionKnown(int count, String duration) {
    return '$count Titel · $duration bekannt';
  }

  @override
  String albumTrackCount(int count) {
    return '$count Titel';
  }

  @override
  String get currentQueueTab => 'Aktuelle Warteschlange';

  @override
  String get albumTracksTab => 'Albumtitel';

  @override
  String get albumNoMatchingTracks => 'Keine passenden Titel in diesem Album.';

  @override
  String get albumQueueEmpty =>
      'Die Warteschlange ist leer. Spiele das Album ab, um zu starten.';

  @override
  String get noIndexedMusicBadge => '● Keine indexierte Musik · 0 Titel';

  @override
  String get emptyLibraryTitle => 'Deine Mediathek ist still';

  @override
  String get emptyLibrarySubtitle =>
      'RP Music spielt lokale Audiodateien auf deinem Gerät ohne Internetverbindung oder Konto ab.';

  @override
  String get openingFolder => 'Ordner wird geöffnet…';

  @override
  String get scanDevice => 'Gerät durchsuchen';

  @override
  String get subfoldersIncludedNote =>
      'Unterordner werden ebenfalls einbezogen.';

  @override
  String get suggestedQuickPaths => 'EMPFOHLENE PFADE';

  @override
  String get commonFolder => 'Standardordner';

  @override
  String get sdCard => 'SD-Karte';

  @override
  String get chooseIfAvailable => 'Wählen, falls verfügbar';

  @override
  String get welcomeTitle1 => 'Deine Musik, deine Regeln';

  @override
  String get welcomeDesc1 =>
      'Höre deine Dateien in RP Music ohne Konto und offline.';

  @override
  String get welcomeTitle2 => 'Wähle den Musikspeicherort';

  @override
  String get welcomeDesc2 =>
      'Wähle einen Musikordner oder durchsuche das Gerät nach kompatiblen Audiodateien.';

  @override
  String get welcomeTitle3 => 'Steuerung immer griffbereit';

  @override
  String get welcomeDesc3 =>
      'Aktiviere Wiedergabebenachrichtigungen für Steuerungen unter Android. Du kannst das später in den Einstellungen ändern.';

  @override
  String get welcomeTitle4 => 'Starte die Wiedergabe';

  @override
  String get welcomeDesc4 =>
      'Tippe auf einen Titel in der Mediathek und öffne den Player über die untere Leiste für Warteschlange, Liedtexte oder Klang.';

  @override
  String get changeFolder => 'Ordner ändern';

  @override
  String libraryReadyCount(int count) {
    return 'Mediathek bereit · $count Titel';
  }

  @override
  String get notificationsEnabled => 'Benachrichtigungen aktiviert';

  @override
  String get allowNotifications => 'Benachrichtigungen erlauben';

  @override
  String stepOfTotal(int step, int total) {
    return 'Schritt $step von $total';
  }

  @override
  String get openLibrary => 'Mediathek öffnen';

  @override
  String get chooseLater => 'Später wählen';

  @override
  String get continueAction => 'Weiter';

  @override
  String get openPlayerTooltip => 'Player öffnen';

  @override
  String get nowPlayingTitle => 'Aktuelle Wiedergabe';

  @override
  String get minimizePlayerLabel => 'Player minimieren';

  @override
  String get showNavigationTooltip => 'Navigation anzeigen';

  @override
  String get audioOutput => 'Audioausgabe';

  @override
  String get changeAudioOutputTooltip => 'Audioausgabe ändern';

  @override
  String get soundSettings => 'Toneinstellungen';

  @override
  String get bluetoothDevices => 'Bluetooth-Geräte';

  @override
  String get audioOutputChangeFailed =>
      'Audioausgabe konnte nicht geändert werden.';

  @override
  String get windowsSoundSettingsHint =>
      'Öffne System > Sound, um das Ausgabegerät zu ändern.';

  @override
  String get lyrics => 'Liedtext';

  @override
  String get queue => 'Warteschlange';

  @override
  String get volume => 'Lautstärke';

  @override
  String get mute => 'Stummschalten';

  @override
  String get unmute => 'Ton einschalten';

  @override
  String volumePercentSemantic(int percent) {
    return 'Lautstärke $percent Prozent';
  }

  @override
  String get playerOptionsTooltip => 'Player-Optionen';

  @override
  String get goToAlbum => 'Zum Album';

  @override
  String get equalizer => 'Equalizer';

  @override
  String get shareSong => 'Titel teilen';

  @override
  String get shareSongFailed => 'Titel konnte nicht geteilt werden.';

  @override
  String get sleepTimer => 'Sleep-Timer';

  @override
  String sleepTimerRemaining(int minutes) {
    return 'Noch $minutes Min.';
  }

  @override
  String minutesShort(int minutes) {
    return '$minutes Min.';
  }

  @override
  String get cancelTimer => 'Timer abbrechen';

  @override
  String get timerCancelled => 'Timer abgebrochen';

  @override
  String timerPausedInMinutes(int minutes) {
    return 'Musik pausiert in $minutes Min.';
  }

  @override
  String get detailTitle => 'Titel';

  @override
  String get detailArtists => 'Künstler';

  @override
  String get detailAlbum => 'Album';

  @override
  String get detailSource => 'Quelle';

  @override
  String get detailFormat => 'Format';

  @override
  String get detailDuration => 'Dauer';

  @override
  String get detailTrack => 'Titelnummer';

  @override
  String get detailDisc => 'Disc';

  @override
  String get detailSize => 'Größe';

  @override
  String get detailLocation => 'Speicherort';

  @override
  String get closeQueue => 'Warteschlange schließen';

  @override
  String get recentlyPlayed => 'Zuletzt gespielt';

  @override
  String get editMix => 'Mix bearbeiten';

  @override
  String get shuffleEnabled => 'Zufallswiedergabe an';

  @override
  String get unlockOrder => 'Reihenfolge entsperren';

  @override
  String get lockOrder => 'Reihenfolge sperren';

  @override
  String get disableQueueRepeat => 'Wiederholung deaktivieren';

  @override
  String get repeatQueueForever => 'Warteschlange endlos wiederholen';

  @override
  String get shuffleQueue => 'Warteschlange mischen';

  @override
  String get clearPending => 'Nächste leeren';

  @override
  String playingNowArtist(String artist) {
    return 'Läuft gerade · $artist';
  }

  @override
  String get upNext => 'Als Nächstes';

  @override
  String get noPendingSongs => 'Keine ausstehenden Titel';

  @override
  String get moveNext => 'Als Nächstes abspielen';

  @override
  String get moveUp => 'Nach oben';

  @override
  String get moveDown => 'Nach unten';

  @override
  String get removeFromQueue => 'Aus Warteschlange entfernen';

  @override
  String get songRemovedFromQueue => 'Titel entfernt';

  @override
  String get dragToReorder => 'Ziehen zum Sortieren';

  @override
  String get removedFromFavorites => 'Aus Favoriten entfernt';

  @override
  String get eqBasic => 'Basis';

  @override
  String get eqAdvanced => 'Erweitert';

  @override
  String get eqUnavailable => 'Equalizer ist auf diesem Gerät nicht verfügbar.';

  @override
  String get eqOpenSongForBands =>
      'Spiele einen Titel ab, um die Bänder zu laden.';

  @override
  String get eqDeviceNoGain =>
      'Das Gerät erlaubt keine Anpassung der Bandverstärkung.';

  @override
  String get eqPresets => 'Voreinstellungen';

  @override
  String get eqPresetFlat => 'Linear';

  @override
  String get eqPresetBass => 'Bässe';

  @override
  String get eqPresetVocals => 'Stimmen';

  @override
  String get eqPresetTreble => 'Höhen';

  @override
  String get eqBassLevel => 'Basspegel';

  @override
  String get eqTrebleLevel => 'Höhenpegel';

  @override
  String get eqAndroidBandsNote =>
      'Die Kurve passt sich den Android-Equalizer-Bändern an. Parametrische Filter und Zusatzeffekte sind nicht verfügbar.';

  @override
  String get eqPreamp => 'Vorverstärkung';

  @override
  String get eqStereoBalance => 'Stereobalance';

  @override
  String get eqBalanceCenter => 'Mitte';

  @override
  String eqBalanceLeft(int percent) {
    return '$percent% links';
  }

  @override
  String eqBalanceRight(int percent) {
    return '$percent% rechts';
  }

  @override
  String get eqPeakLimiter => 'Spitzenbegrenzer';

  @override
  String get eqNoDynamics =>
      'Dieser Build unterstützt keine Vorverstärkung, Balance oder Begrenzung.';

  @override
  String get eqParametricFilters => 'Parametrische Filter';

  @override
  String get eqRemoveFilter => 'Filter entfernen';

  @override
  String get eqAddFilter => 'Filter hinzufügen';

  @override
  String get eqSavedProfiles => 'Gespeicherte Profile';

  @override
  String eqProfileOptions(String name) {
    return 'Optionen für $name';
  }

  @override
  String get eqExport => 'Exportieren';

  @override
  String get eqSaveProfile => 'Profil speichern';

  @override
  String get eqImportProfile => 'Profil importieren';

  @override
  String get eqProfileName => 'Profilname';

  @override
  String get eqProfileTooLarge => 'Die Profildatei ist zu groß.';

  @override
  String get eqOperationFailed =>
      'Equalizer-Vorgang konnte nicht abgeschlossen werden.';

  @override
  String eqFilterValueRange(double min, double max) {
    return 'Gib einen Wert zwischen $min und $max ein.';
  }

  @override
  String get eqParametricFilter => 'Parametrischer Filter';

  @override
  String get eqFrequencyHz => 'Frequenz (Hz)';

  @override
  String get eqGainDb => 'Verstärkung (dB)';

  @override
  String get eqQFactor => 'Q-Faktor · Bandbreite';

  @override
  String get profile => 'Profil';

  @override
  String get profileCardSubtitle => 'Profil, Statistiken und RP Rewind';

  @override
  String get editProfile => 'Profil bearbeiten';

  @override
  String get yourProfile => 'Dein Profil';

  @override
  String get addPhoto => 'Foto hinzufügen';

  @override
  String get changePhoto => 'Foto ändern';

  @override
  String get removePhoto => 'Foto entfernen';

  @override
  String get usernameLabel => 'Benutzername';

  @override
  String get profileLocalNotice =>
      'Dein Profil wird auf diesem Gerät gespeichert.';

  @override
  String get saveProfile => 'Profil speichern';

  @override
  String get profileInvalidImage => 'Wähle ein gültiges Bild bis 12 MB.';

  @override
  String get profileSaveFailed => 'Profil konnte nicht gespeichert werden.';

  @override
  String get noListensYet => 'Noch keine Wiedergaben erfasst.';

  @override
  String get statsWelcome => 'Willkommen bei deinen Statistiken';

  @override
  String statsWelcomeUser(String name) {
    return 'Willkommen bei deinen Statistiken, $name';
  }

  @override
  String get playbackTimeSection => 'Wiedergabezeit';

  @override
  String get today => 'Heute';

  @override
  String get thisWeek => 'Diese Woche';

  @override
  String get thisMonth => 'Dieser Monat';

  @override
  String get yourActivitySection => 'Deine Aktivität';

  @override
  String get period => 'Zeitraum';

  @override
  String get last7Days => 'Letzte 7 Tage';

  @override
  String get last30Days => 'Letzte 30 Tage';

  @override
  String get allHistory => 'Gesamter Verlauf';

  @override
  String listensCount(int count) {
    return '$count Wiedergaben';
  }

  @override
  String differentSongsCount(int count) {
    return '$count verschiedene Titel';
  }

  @override
  String get currentStreak => 'Aktuelle Serie';

  @override
  String get longestStreak => 'Längste Serie';

  @override
  String get streakOneDay => '1 Tag';

  @override
  String streakManyDays(int days) {
    return '$days Tage';
  }

  @override
  String get monthlyActivity => 'Monatliche Aktivität';

  @override
  String get dailyActivity => 'Tägliche Aktivität';

  @override
  String get noActivityYet => 'Noch keine Aktivität erfasst.';

  @override
  String listensForBucket(String label) {
    return 'Wiedergaben am $label';
  }

  @override
  String get top5Songs => 'Top 5 Titel';

  @override
  String get oldListensHistoryNote =>
      'Ältere Wiedergaben ohne Tagesdetails erscheinen im Gesamtverlauf.';

  @override
  String get noListensRecorded => 'Noch keine Wiedergaben erfasst';

  @override
  String get songCountThresholdNote =>
      'Ein Titel zählt nach mehr als 30 Sekunden Wiedergabe.';

  @override
  String get top5Artists => 'Top 5 Künstler';

  @override
  String get noArtistsInPeriod => 'Noch keine Künstler in diesem Zeitraum.';

  @override
  String get listeningHabits => 'Hörgewohnheiten';

  @override
  String get noListeningTimeYet => 'Noch keine Hörzeit erfasst';

  @override
  String get favoriteDay => 'Lieblingstag';

  @override
  String get mostIntenseDay => 'Dein aktivster Tag';

  @override
  String get averagePerListeningDay => 'Durchschnitt pro Hörtag';

  @override
  String get weekdayMonShort => 'Mo';

  @override
  String get weekdayTueShort => 'Di';

  @override
  String get weekdayWedShort => 'Mi';

  @override
  String get weekdayThuShort => 'Do';

  @override
  String get weekdayFriShort => 'Fr';

  @override
  String get weekdaySatShort => 'Sa';

  @override
  String get weekdaySunShort => 'So';

  @override
  String get weekdayMon => 'Montag';

  @override
  String get weekdayTue => 'Dienstag';

  @override
  String get weekdayWed => 'Mittwoch';

  @override
  String get weekdayThu => 'Donnerstag';

  @override
  String get weekdayFri => 'Freitag';

  @override
  String get weekdaySat => 'Samstag';

  @override
  String get weekdaySun => 'Sonntag';

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours Std. $minutes Min.';
  }

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '$minutes Min. $seconds Sek.';
  }

  @override
  String durationSeconds(int seconds) {
    return '$seconds Sek.';
  }

  @override
  String get listeningHistorySection => 'Hörverlauf';

  @override
  String get saveBackup => 'Sicherung speichern';

  @override
  String get saveBackupSubtitle =>
      'Wähle den Speicherort für die JSON-Datei. Du kannst sie auch auf Drive hochladen.';

  @override
  String get restoreBackup => 'Sicherung wiederherstellen';

  @override
  String get restoreBackupSubtitle => 'Wähle eine RP Music-Statistikdatei aus.';

  @override
  String get backupIncompatible =>
      'Die Sicherung ist inkompatibel, beschädigt oder größer als 32 MB.';

  @override
  String get operationFailedTryAgain =>
      'Vorgang fehlgeschlagen. Bitte erneut versuchen.';

  @override
  String get backupExceeds32Mb => 'Die Sicherung überschreitet 32 MB.';

  @override
  String get backupSaved => 'Statistik-Sicherung gespeichert.';

  @override
  String get restoreStatsTitle => 'Statistiken wiederherstellen?';

  @override
  String get restoreStatsConfirm =>
      'Die Sicherung ersetzt den Hörverlauf auf diesem Gerät.';

  @override
  String get restoreAction => 'Wiederherstellen';

  @override
  String get statsRestored => 'Statistiken wiederhergestellt.';

  @override
  String get rewindTitle => 'RP Rewind';

  @override
  String get rewindArrivesDec31 => 'Dein Rewind erscheint am 31. Dezember';

  @override
  String get rewindNotAvailableYet => 'Noch kein Rewind verfügbar';

  @override
  String get rewindLocalNote =>
      'Dein Rückblick wird aus den auf diesem Gerät gespeicherten Wiedergaben erstellt.';

  @override
  String yourRewindYear(int year) {
    return 'Dein RP Rewind $year';
  }

  @override
  String rewindYearTitle(int year) {
    return 'RP Rewind $year';
  }

  @override
  String get rewindExportFailed => 'Rewind konnte nicht exportiert werden.';

  @override
  String rewindSongsAndArtists(int songs, int artists) {
    return '$songs Titel · $artists Künstler';
  }

  @override
  String rewindBestStreak(int days) {
    return 'Beste Serie · $days Tage';
  }

  @override
  String rewindMostActiveDay(String date) {
    return 'Aktivster Tag · $date';
  }

  @override
  String rewindMostActiveMonth(int month, int year) {
    return 'Aktivster Monat · $month/$year';
  }

  @override
  String rewindTopGenre(String genre) {
    return 'Meistgehörtes Genre · $genre';
  }

  @override
  String rewindMinutesShort(int minutes) {
    return '$minutes Min.';
  }

  @override
  String rewindArtistOfYearLabel(String artist) {
    return 'Künstler des Jahres · $artist';
  }

  @override
  String rewindSinceDate(String date, String name) {
    return 'Seit $date · $name';
  }

  @override
  String get rewindMyMusicalYear => 'Mein Musikjahr';

  @override
  String get rewindYourMusicalYear => 'Dein Musikjahr';

  @override
  String rewindListensSince(String date) {
    return 'Wiedergaben seit $date';
  }

  @override
  String get rewindListeningTime => 'Hörzeit';

  @override
  String rewindMinutesLong(int minutes) {
    return '$minutes Minuten';
  }

  @override
  String get rewindYourSongOfYear => 'Dein Titel des Jahres';

  @override
  String get rewindYourArtistOfYear => 'Dein Künstler des Jahres';

  @override
  String get rewindHowYouListened => 'So hast du gehört';

  @override
  String get rewindFormatStory => 'Story';

  @override
  String get rewindFormatSquare => 'Quadrat';

  @override
  String get rewindFormatPortrait => 'Hochformat';

  @override
  String get rewindCoverColor => 'Coverfarbe';

  @override
  String get rewindSavePng => 'PNG speichern';

  @override
  String get shareAction => 'Teilen';

  @override
  String get appearLessInMix => 'Erscheint seltener in deinem Mix';

  @override
  String get dailyMixAddSongs =>
      'Füge Titel zu deiner Mediathek hinzu, um deinen Tages-Mix zu hören.';

  @override
  String get dailyMixUnavailable =>
      'Die Titel des heutigen Mixes sind nicht mehr in deiner Mediathek verfügbar.';

  @override
  String get regenerateMix => 'Mix neu erstellen';

  @override
  String get dailyMixFavsOnly => 'Eine Auswahl mit deinen Favoriten.';

  @override
  String get dailyMixSelectionToday =>
      'Eine Auswahl aus deiner Mediathek für heute.';

  @override
  String dailyMixFavsAndArtists(String artists) {
    return 'Deine Favoriten und Musik von $artists.';
  }

  @override
  String dailyMixTodayWithArtists(String artists) {
    return 'Eine Auswahl für heute mit $artists.';
  }

  @override
  String todayYourMixIs(String title) {
    return 'Dein heutiger Mix ist $title';
  }

  @override
  String mixSongsAndDescription(int count, String description) {
    return '$count Titel · $description';
  }

  @override
  String playTrackTitle(String title) {
    return '$title abspielen';
  }

  @override
  String get playMix => 'Mix abspielen';

  @override
  String get playMixShuffle => 'Mix zufällig abspielen';

  @override
  String get mixPreferences => 'Mix-Einstellungen';

  @override
  String mixResetDislikedPrompt(int count) {
    return 'Du hast $count Titel mit „Kein Interesse“ markiert. Wieder normal einbeziehen?';
  }

  @override
  String get resetAction => 'Zurücksetzen';

  @override
  String get saveAsPlaylist => 'Als Playlist speichern';

  @override
  String get holdSongForRecommendations =>
      'Halte einen Titel gedrückt, um Empfehlungen anzupassen.';

  @override
  String get notInterested => 'Kein Interesse';

  @override
  String get notInterestedSubtitle =>
      'Diesen Titel seltener zeigen und Mix erneuern';

  @override
  String get collageStyle => 'Collage-Stil';

  @override
  String get collageMosaic => 'Mosaik';

  @override
  String get collageOrbit => 'Orbit';

  @override
  String get collageCutouts => 'Ausschnitte';

  @override
  String get collageFan => 'Fächer';

  @override
  String get monthJanShort => 'Jan';

  @override
  String get monthFebShort => 'Feb';

  @override
  String get monthMarShort => 'Mär';

  @override
  String get monthAprShort => 'Apr';

  @override
  String get monthMayShort => 'Mai';

  @override
  String get monthJunShort => 'Jun';

  @override
  String get monthJulShort => 'Jul';

  @override
  String get monthAugShort => 'Aug';

  @override
  String get monthSepShort => 'Sep';

  @override
  String get monthOctShort => 'Okt';

  @override
  String get monthNovShort => 'Nov';

  @override
  String get monthDecShort => 'Dez';

  @override
  String get joinAnd => ' und ';

  @override
  String get syncedLyrics => 'Synchronisierte Liedtexte';

  @override
  String get lyricPreviewLine1 => 'Die Stadt erklingt';

  @override
  String get lyricPreviewLine2 => 'Und ich folge dem Takt';

  @override
  String get lyricStyleOriginal => 'Original RP';

  @override
  String get lyricStyleKaraoke => 'Karaoke';

  @override
  String get lyricStyleSoftFocus => 'Sanfter Fokus';

  @override
  String get lyricStylePulse => 'Puls';

  @override
  String get unlockLyrics => 'Liedtext entsperren';

  @override
  String get lockLyrics => 'Liedtext sperren';

  @override
  String get followSong => 'Titel folgen';

  @override
  String get openStage => 'Bühne öffnen';

  @override
  String get importLrcOrTxt => 'LRC oder TXT importieren';

  @override
  String get exitStage => 'Bühne verlassen';

  @override
  String get tapBackdropToHideControls =>
      'Tippe auf den Hintergrund, um Steuerelemente auszublenden';

  @override
  String get lyricsReadFailed =>
      'Gespeicherter Liedtext konnte nicht gelesen werden.';

  @override
  String get lyricsFileTooLargeOrUnreadable =>
      'Datei ist größer als 256 KB oder unlesbar.';

  @override
  String get lyricsFileTooLarge => 'Datei überschreitet 256 KB.';

  @override
  String get lyricsFileEmpty => 'Die Datei ist leer.';

  @override
  String get lyricsImportFailed => 'Liedtext konnte nicht importiert werden.';

  @override
  String get importLyricsPrompt =>
      'Importiere einen Liedtext im LRC- oder TXT-Format.';

  @override
  String get searchingLyrics => 'Suche Liedtext…';

  @override
  String get noLyricsAvailable => 'Kein Liedtext verfügbar.';

  @override
  String get importLyrics => 'Liedtext importieren';

  @override
  String get lyricsNoSyncTimes => 'Diese Kopie enthält keine Zeitstempel.';

  @override
  String get mixVolume => 'Lautstärke';

  @override
  String get mixEqualizer => 'Equalizer';

  @override
  String get mixEffects => 'Effekte';

  @override
  String get mixPosition => 'Position';

  @override
  String get mixCustom => 'Benutzerdefiniert';

  @override
  String get mixFade => 'Überblendung';

  @override
  String get mixPresetWave => 'Welle';

  @override
  String get mixPresetCut => 'Schnitt';

  @override
  String get mixPresetRhythmicCut => 'Rhythmischer Schnitt';

  @override
  String get mixVolUniform => 'Gleichmäßig';

  @override
  String get mixVolSmooth => 'Sanft';

  @override
  String get mixVolLateIn => 'Später Einstieg';

  @override
  String get mixVolQuickOut => 'Schneller Ausstieg';

  @override
  String get mixEqFlat => 'Linear';

  @override
  String get mixEqReduceBass => 'Bässe senken';

  @override
  String get mixEqBoostMids => 'Mitten betonen';

  @override
  String get mixEqSoftenTreble => 'Höhen abmildern';

  @override
  String get mixFxNone => 'Kein Effekt';

  @override
  String get mixFxSoftLowPass => 'Sanfter Tiefpass';

  @override
  String get mixFxStrongLowPass => 'Starker Tiefpass';

  @override
  String get mixFxSoftHighPass => 'Sanfter Hochpass';

  @override
  String get mixFxStrongHighPass => 'Starker Hochpass';

  @override
  String get mixPreviewInterrupted => 'Vorschau wurde unterbrochen.';

  @override
  String get mixTransitionPlayFailed =>
      'Übergang konnte nicht abgespielt werden.';

  @override
  String get mixReadingAudio => 'Audio wird gelesen…';

  @override
  String get mixWaveUnavailable => 'Wellenform nicht verfügbar';

  @override
  String get mixEntry => 'Eingang';

  @override
  String get mixExit => 'Ausgang';

  @override
  String mixStep(String lane, int step) {
    return '$lane · Schritt $step';
  }

  @override
  String get mixSilence => 'Stille';

  @override
  String get mixCrossfadeStart => 'Überblendungsstart';

  @override
  String get mixStopPreview => 'Vorschau stoppen';

  @override
  String get mixLoopPreview => 'In Schleife hören';

  @override
  String get mixSave => 'Mix speichern';

  @override
  String get mixPrevTransition => 'Vorheriger Übergang';

  @override
  String get mixNextTransition => 'Nächster Übergang';

  @override
  String mixTransitionCounter(int current, int total) {
    return 'Übergang $current von $total';
  }

  @override
  String get mixNeedsDurations =>
      'Die Dauer beider Titel ist zum Bearbeiten erforderlich.';

  @override
  String mixBarsCount(int count) {
    return '$count Takte';
  }

  @override
  String mixDurationSeconds(int seconds) {
    return 'Dauer · $seconds s';
  }

  @override
  String get mixFullTransition => 'Gesamter Übergang';

  @override
  String get mixVolPresetsBoth => 'Lautstärke-Presets · beide Titel';

  @override
  String get mixVolBySteps => 'Stufenlautstärke';

  @override
  String get mixLinear => 'Linear';

  @override
  String get mixEqualPower => 'Konstante Leistung';

  @override
  String get mixInCurve => 'Eingangskurve';

  @override
  String get mixOutCurve => 'Ausgangskurve';

  @override
  String get mixEqPresets => 'Equalizer-Presets';

  @override
  String get mixMids => 'Mitten';

  @override
  String get mixEffectsPresets => 'Effekt-Presets';

  @override
  String get mixNoFilter => 'Kein Filter';

  @override
  String mixLowPassPercent(int percent) {
    return 'Tiefpass · $percent%';
  }

  @override
  String mixHighPassPercent(int percent) {
    return 'Hochpass · $percent%';
  }

  @override
  String get mixUseAuto => 'Automatisch';

  @override
  String get mixMajor => 'Dur';

  @override
  String get mixMinor => 'Moll';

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
  String get noteB => 'H';

  @override
  String get searchInSettings => 'In Einstellungen suchen';

  @override
  String get clearSearch => 'Suche löschen';

  @override
  String get noSettingsFound => 'Keine Einstellungen gefunden';

  @override
  String get preferencesSection => 'Einstellungen';

  @override
  String get appearance => 'Darstellung';

  @override
  String get appearanceSubtitle => 'Themen, Dunkelmodus und Playlist-Ansicht';

  @override
  String get playback => 'Wiedergabe';

  @override
  String get playbackSubtitle =>
      'Wiederholung, Überblendung und Normalisierung';

  @override
  String get library => 'Mediathek';

  @override
  String get librarySettingsSubtitle => 'Musikordner und Berechtigungen';

  @override
  String get language => 'Sprache';

  @override
  String get languageSystem => 'Systemsprache';

  @override
  String get statsBackup => 'Statistik-Sicherung';

  @override
  String get statsBackupSubtitle =>
      'Hörverlauf speichern oder wiederherstellen';

  @override
  String get supportProjectSection => 'Projekt unterstützen';

  @override
  String get starOnGitHub => 'Auf GitHub mit Stern markieren';

  @override
  String get starOnGitHubSubtitle =>
      'Gefällt dir RP Music? Unterstütze das Projekt mit einem Stern.';

  @override
  String get systemSection => 'System';

  @override
  String get backgroundPlayback => 'Hintergrundwiedergabe';

  @override
  String get systemControlsSubtitle => 'Systemsteuerung';

  @override
  String get homeScreen => 'Startbildschirm';

  @override
  String get playbackWidgetSubtitle => 'Wiedergabe-Widget';

  @override
  String get informationSection => 'Informationen';

  @override
  String get aboutRpMusic => 'Über RP Music';

  @override
  String get appVersionSubtitle => 'App-Version';

  @override
  String get versionAndUpdatesSubtitle => 'Version und Updates';

  @override
  String get customizationSection => 'Anpassung';

  @override
  String get themes => 'Themen';

  @override
  String get liquidGlassBackground => 'Liquid Glass-Hintergrund';

  @override
  String get blurredCover => 'Verschwommenes Cover';

  @override
  String get coverColorsOption => 'Cover-Farben';

  @override
  String get playlistViewSetting => 'Playlist-Ansicht';

  @override
  String get playlistViewList => 'Liste';

  @override
  String get playlistViewCards => 'Karten';

  @override
  String get darkTheme => 'Dunkles Design';

  @override
  String get amoledBlack => 'AMOLED-Schwarz';

  @override
  String get amoledBlackSubtitle =>
      'Reines Schwarz im dunklen Design verwenden.';

  @override
  String get appColor => 'App-Farbe';

  @override
  String get accentOriginal => 'Original';

  @override
  String get accentSlateBlue => 'Schieferblau';

  @override
  String get accentSageGreen => 'Salbeigrün';

  @override
  String get accentMauve => 'Malve';

  @override
  String get accentClayRose => 'Tonrosa';

  @override
  String get accentSand => 'Sand';

  @override
  String get coverColorsSetting => 'Cover-Farben';

  @override
  String get coverColorsSubtitle =>
      'Passt die App-Farbe an den laufenden Titel an.';

  @override
  String get fluidAnimations => 'Flüssige Animationen';

  @override
  String get fluidAnimationsSubtitle =>
      'Macht Navigation und Titelwechsel im Player geschmeidiger.';

  @override
  String get mixCollageSection => 'Mix-Collage';

  @override
  String get rotateCollageDaily => 'Stil täglich wechseln';

  @override
  String get artistImagesSection => 'Künstlerbilder';

  @override
  String get artistPhotos => 'Künstlerfotos';

  @override
  String get artistPhotosSubtitle =>
      'Wenn aktiviert, werden Name und ein Titel bei Deezer abgefragt; Wikimedia dient als Fallback. Fotos werden lokal gespeichert.';

  @override
  String get interfaceSize => 'Oberflächengröße';

  @override
  String get resetSizeTooltip => 'Größe zurücksetzen';

  @override
  String get appIcon => 'App-Symbol';

  @override
  String currentIcon(String name) {
    return 'Aktuelles Symbol: $name';
  }

  @override
  String get appIconChangeFailed => 'App-Symbol konnte nicht geändert werden.';

  @override
  String get appIconAuto => 'Automatisch';

  @override
  String get appIconOriginal => 'Original';

  @override
  String get appIconChristmas => 'Weihnachten';

  @override
  String get appIconMonochrome => 'Monochrom';

  @override
  String get queueSection => 'Warteschlange';

  @override
  String get repeat => 'Wiederholung';

  @override
  String get repeatSettingOff => 'Aus';

  @override
  String get repeatSettingAll => 'Gesamte Warteschlange';

  @override
  String get repeatSettingOne => 'Ein Titel';

  @override
  String get transitionsSection => 'Übergänge';

  @override
  String get gaplessPlayback => 'Lückenlose Wiedergabe';

  @override
  String get gaplessSubtitle => 'Gilt für Übergänge ohne Überblendung.';

  @override
  String get localMixer => 'Lokaler Mixer';

  @override
  String get localMixerSubtitle =>
      'Passt den Einstieg an den Takt des vorherigen Titels an, sofern kompatibel.';

  @override
  String get crossfadeSongs => 'Überblendung zwischen Titeln';

  @override
  String get crossfadeSubtitle =>
      'Blendet Titel bei automatischem Wechsel ineinander über.';

  @override
  String get manualCrossfade => 'Überblendung bei manuellem Wechsel';

  @override
  String get manualCrossfadeSubtitle =>
      'Gilt beim Überspringen oder Auswählen eines anderen Titels während der Wiedergabe.';

  @override
  String durationSecondsLabel(int seconds) {
    return 'Dauer: $seconds s';
  }

  @override
  String secondsShortValue(int seconds) {
    return '$seconds s';
  }

  @override
  String get volumeSection => 'Lautstärke';

  @override
  String get replayGainTitle => 'Lautstärkenormalisierung (ReplayGain)';

  @override
  String get replayGainOff => 'Aus';

  @override
  String get replayGainTrack => 'Pro Titel';

  @override
  String get replayGainAlbum => 'Pro Album';

  @override
  String get systemTraySection => 'Infobereich';

  @override
  String get closeToTrayTitle => 'Beim Schließen weiter abspielen';

  @override
  String get closeToTraySubtitle =>
      'Um RP Music vollständig zu beenden, wähle Beenden im Infobereich.';

  @override
  String get notificationsSection => 'Benachrichtigungen';

  @override
  String get playbackControls => 'Wiedergabesteuerung';

  @override
  String get permissionGranted => 'Berechtigung erteilt';

  @override
  String get permissionDisabled => 'Berechtigung deaktiviert';

  @override
  String get permissionUnchecked => 'Berechtigungsstatus nicht geprüft';

  @override
  String get requestPermission => 'Berechtigung anfordern';

  @override
  String get openNotificationSettings =>
      'Benachrichtigungseinstellungen öffnen';

  @override
  String get batteryAndDiagnostics => 'Akku & Diagnose';

  @override
  String get batteryRestrictions => 'Akku-Einschränkungen';

  @override
  String get batteryRestrictionsSubtitle =>
      'Prüfe, ob Android die App im Hintergrund einschränkt.';

  @override
  String get mediaDiagnostics => 'Mediendiagnose';

  @override
  String get mediaDiagnosticsSubtitle => 'Audio- und Dienststatus prüfen.';

  @override
  String get playbackWidgetSection => 'Wiedergabe-Widget';

  @override
  String get homeScreenControls => 'Steuerung auf dem Startbildschirm';

  @override
  String get homeScreenControlsSubtitle =>
      'Cover, Pause und Titelwechsel ohne RP Music zu öffnen.';

  @override
  String get addWidget => 'Widget hinzufügen';

  @override
  String get addWidgetManualHint =>
      'Startbildschirm gedrückt halten → Widgets → RP Music.';

  @override
  String get allowDeleteTitle => 'Löschen von Dateien erlauben?';

  @override
  String get allowDeleteDesc =>
      'Android bittet dich, denselben Musikordner für Schreibrechte auszuwählen. Bei Abbruch kannst du weiter Musik hören.';

  @override
  String get storageSection => 'Speicher';

  @override
  String get librarySource => 'Quelle der Mediathek';

  @override
  String get wholeDevice => 'Gesamtes Gerät';

  @override
  String get musicFolder => 'Musikordner';

  @override
  String get includesSubfolders => 'Einschließlich Unterordner.';

  @override
  String get androidIndexedAudio =>
      'Von Android indiziertes Audio. Leseberechtigung erforderlich.';

  @override
  String get scanDrivesAudio =>
      'Sucht auf verfügbaren Laufwerken nach Audiodateien.';

  @override
  String get notSelected => 'Nicht ausgewählt';

  @override
  String get scanFiltersSection => 'Suchfilter';

  @override
  String get minimumDuration => 'Mindestdauer';

  @override
  String get noMinimum => 'Kein Minimum';

  @override
  String secondsCount(int seconds) {
    return '$seconds Sekunden';
  }

  @override
  String get oneMinute => '1 Minute';

  @override
  String get twoMinutes => '2 Minuten';

  @override
  String get excludeFolder => 'Ordner ausschließen';

  @override
  String get excludeFolderSubtitle =>
      'Unterordner werden ebenfalls ausgeschlossen.';

  @override
  String get removeExclusion => 'Ausschluss entfernen';

  @override
  String get filePermissionsSection => 'Dateiberechtigungen';

  @override
  String get allowDeletingFiles => 'Dateilöschung erlauben';

  @override
  String get chooseMusicFolderFirst => 'Wähle zuerst einen Musikordner.';

  @override
  String get folderWriteGranted => 'Berechtigung für diesen Ordner erteilt.';

  @override
  String get permissionCheckFailed =>
      'Berechtigung konnte nicht geprüft werden.';

  @override
  String get checkingPermission => 'Berechtigung wird geprüft…';

  @override
  String get permissionNotGranted => 'Berechtigung nicht erteilt.';

  @override
  String get aboutGithubLinkFailed =>
      'GitHub-Link konnte nicht geöffnet werden.';

  @override
  String aboutVersionBeta(String version) {
    return 'Version $version · Beta';
  }

  @override
  String get aboutDevelopment => 'Entwicklung';

  @override
  String get aboutCreatorDeveloper => 'Ersteller und Entwickler';

  @override
  String get aboutAndroidTester => 'Android-Tester';

  @override
  String get aboutLinks => 'Links';

  @override
  String get aboutSourceCode => 'Quellcode';

  @override
  String get aboutReportIssue => 'Problem melden';

  @override
  String get aboutLicenses => 'Lizenzen';

  @override
  String get aboutLicenseAndNotices => 'Lizenz und Hinweise';

  @override
  String get aboutLicenseSubtitle => 'GPL-3.0-or-later und Hinweise Dritter';

  @override
  String get aboutDocuments => 'Dokumente';

  @override
  String get aboutRpMusicLicense => 'RP Music-Lizenz';

  @override
  String get aboutThirdPartyNotices => 'Hinweise Dritter';

  @override
  String get aboutAndroidComponents => 'Android-Komponenten';

  @override
  String get aboutWindowsAudio => 'Windows-Audio';

  @override
  String get aboutLibrariesAndResources => 'Bibliotheken und Ressourcen';

  @override
  String get aboutLicensesByComponent => 'Lizenzen nach Komponente';

  @override
  String get themeBuiltInSection => 'In RP Music enthalten';

  @override
  String get themeDownloadedSection => 'Heruntergeladen';

  @override
  String get themeImport => 'Thema importieren';

  @override
  String get themeRemoveTooltip => 'Thema entfernen';

  @override
  String get themeCatalogSection => 'Katalog';

  @override
  String get themeAvailable => 'Verfügbare Themen';

  @override
  String get themeRefreshCatalog => 'Katalog aktualisieren';

  @override
  String get themeCatalogError => 'Katalog konnte nicht geöffnet werden';

  @override
  String get themeUpdateAvailable => 'Update verfügbar';

  @override
  String get themeInstalled => 'Installiert';

  @override
  String get themeUpdateAction => 'Aktualisieren';

  @override
  String get themeDownloadAction => 'Herunterladen';

  @override
  String get themeLoadError =>
      'Thema konnte nicht gelesen, geladen oder gespeichert werden.';

  @override
  String get updateCurrent => 'Aktuell';

  @override
  String get updateNew => 'Neu';

  @override
  String updateCurrentVersionLabel(String version) {
    return 'Aktuelle Version: $version';
  }

  @override
  String updateNewVersionLabel(String version) {
    return 'Neue Version: $version';
  }

  @override
  String get updateWhatsNew => 'Neuigkeiten';

  @override
  String updateDownloadingPercent(int percent) {
    return 'Wird heruntergeladen $percent%';
  }

  @override
  String get updateManualAndroidHint =>
      'Lade die APK von der offiziellen Seite herunter und öffne sie in Dateien. App nicht deinstallieren.';

  @override
  String get updateExportAndroidHint =>
      'Du kannst den Download abbrechen. Danach kannst du die APK speichern und über Dateien öffnen.';

  @override
  String get updateAutoAndroidHint =>
      'Der Download erfolgt hier. Android bittet um Bestätigung der Installation.';

  @override
  String get updateWindowsHint =>
      'Das ZIP wird hier geladen. Entpacke es danach und schließe die vorherige Version über den Infobereich.';

  @override
  String get updateLater => 'Später';

  @override
  String get updateCancelDownload => 'Download abbrechen';

  @override
  String get updateDownloadFromWeb => 'Im Web herunterladen';

  @override
  String get updateAction => 'Aktualisieren';

  @override
  String get updateSaveApk => 'APK speichern';

  @override
  String get updateInstallAction => 'Update installieren';

  @override
  String get updateShowZip => 'Heruntergeladenes ZIP anzeigen';

  @override
  String get updateAvailableTitle => 'Update verfügbar';

  @override
  String get updatesSection => 'Updates';

  @override
  String get updateCheckOnStart => 'Beim App-Start prüfen';

  @override
  String get updateCheckOnStartSubtitle => 'Beim Kaltstart von RP Music.';

  @override
  String get updateIncludePreviews => 'Testversionen einbeziehen';

  @override
  String get updateChecking => 'Wird geprüft…';

  @override
  String get updateCheckNow => 'Nach Updates suchen';

  @override
  String get updateViewAction => 'Update anzeigen';

  @override
  String get diagnosticsConsulting => 'Wird geprüft…';

  @override
  String get diagnosticsUnavailable => 'Nicht verfügbar';

  @override
  String get diagnosticsActive => 'aktiv';

  @override
  String get diagnosticsPaused => 'pausiert';

  @override
  String get diagnosticsNoneRecorded => 'keiner erfasst';

  @override
  String diagnosticsHeader(String version) {
    return 'RP Music $version · Mediendiagnose';
  }

  @override
  String diagnosticsPlaybackState(String state) {
    return 'Wiedergabe: $state';
  }

  @override
  String diagnosticsAudioLine(String state, int seconds, int queue, int index) {
    return 'Audio: $state; Position: ${seconds}s; Warteschlange: $queue; Index: $index';
  }

  @override
  String diagnosticsLastSystemError(String error) {
    return 'Letzter Dienstfehler: $error';
  }

  @override
  String diagnosticsLastPlaybackError(String error) {
    return 'Letzter Audiofehler: $error';
  }

  @override
  String get diagnosticsRecentEvents => 'Letzte Ereignisse (aktuelle Sitzung):';

  @override
  String get diagnosticsOperationFailed =>
      'Vorgang konnte nicht abgeschlossen werden.';

  @override
  String get diagnosticsCopyText => 'Text kopieren';

  @override
  String get diagnosticsTextCopied => 'Text kopiert.';

  @override
  String get diagnosticsExportLog => 'Protokoll exportieren';

  @override
  String get diagnosticsExportCancelled => 'Export abgebrochen.';

  @override
  String get diagnosticsLogExported => 'Protokoll exportiert.';

  @override
  String get diagnosticsImportLog => 'Protokoll importieren';

  @override
  String get diagnosticsImportCancelled => 'Import abgebrochen.';

  @override
  String get diagnosticsLogTooLarge => 'Das Protokoll überschreitet 256 KB.';

  @override
  String get diagnosticsLogImported =>
      'Protokoll zum Lesen importiert. Es wird weder ausgeführt noch an einen Server gesendet.';

  @override
  String get mediaToolsCreateEdit => 'Edit erstellen';

  @override
  String get mediaToolsQueryFailed =>
      'Erweiterungen konnten nicht abgefragt werden.';

  @override
  String get mediaToolsWindowsPending =>
      'Der Windows-Editor steht noch aus. RP Music behält die normale Wiedergabe bei.';

  @override
  String get mediaToolsInstallHint =>
      'Installiere die Erweiterung RP Edits, um Videos zu erstellen. Sie wird separat installiert und verändert deine Musik nicht.';

  @override
  String get mediaToolsEditCopy => 'Kopie dieses Titels bearbeiten';

  @override
  String get mediaToolsOpenFailed =>
      'Editor konnte nicht geöffnet werden. Prüfe die Installation und versuche es erneut.';

  @override
  String get themeModeTitle => 'Designmodus';

  @override
  String get themeModeSystem => 'System folgen';

  @override
  String get themeModeLight => 'Helles Design';

  @override
  String get hapticFeedback => 'Haptisches Feedback';

  @override
  String get hapticFeedbackSubtitle =>
      'Sanfte Vibration beim Ziehen der Navigationsleiste oder Tippen auf Hauptsteuerelemente.';

  @override
  String get enabledLabel => 'Aktiviert';

  @override
  String get disabledLabel => 'Deaktiviert';

  @override
  String get skipSilenceTitle => 'Stille überspringen';

  @override
  String get skipSilenceSubtitle =>
      'Überspringt längere stille Abschnitte während der Wiedergabe.';

  @override
  String get audioFocusSection => 'Kopfhörer und Unterbrechungen';

  @override
  String get pauseOnDisconnectTitle => 'Bei Trennung pausieren';

  @override
  String get pauseOnDisconnectSubtitle =>
      'Pausiert die Wiedergabe automatisch, wenn Kopfhörer oder Bluetooth getrennt werden.';

  @override
  String get audioInterruptionsTitle => 'Bei Audio-Unterbrechungen';

  @override
  String get audioInterruptionPause => 'Pausieren und fortsetzen';

  @override
  String get audioInterruptionDuck => 'Lautstärke senken';

  @override
  String get audioInterruptionIgnore => 'Ignorieren';

  @override
  String get lyricFontSizeTitle => 'Textgröße der Liedtexte';

  @override
  String get lyricFontSizeCompact => 'Kompakt';

  @override
  String get lyricFontSizeNormal => 'Normal';

  @override
  String get lyricFontSizeLarge => 'Groß';

  @override
  String get keepScreenOnLyricsTitle => 'Bildschirm aktiv lassen';

  @override
  String get keepScreenOnLyricsSubtitle =>
      'Verhindert das Ausschalten des Bildschirms während der Liedtextanzeige.';

  @override
  String get cacheAndMaintenanceSection => 'Cache und Wartung';

  @override
  String get storageCacheTitle => 'Gespeicherter Cache';

  @override
  String get storageCacheCalculating => 'Größe wird berechnet…';

  @override
  String storageCacheBreakdown(
    String thumbnails,
    String portraits,
    String lyrics,
  ) {
    return 'Vorschaubilder: $thumbnails · Porträts: $portraits · Texte: $lyrics';
  }

  @override
  String get clearCacheAction => 'Bild-Cache leeren';

  @override
  String get clearCacheConfirmTitle => 'Bild-Cache leeren?';

  @override
  String get clearCacheConfirmBody =>
      'Entfernt zwischengespeicherte Cover-Vorschaubilder und Künstlerporträts, um Speicherplatz freizugeben. Playlists, Favoriten, Liedtexte und Statistiken bleiben erhalten.';

  @override
  String get cacheClearedMessage => 'Bild-Cache geleert.';

  @override
  String get rescanMetadataTitle => 'Metadaten neu einlesen';

  @override
  String get rescanMetadataSubtitle =>
      'Liest Titel, Künstler, Album und Cover deiner Bibliothek erneut ein.';

  @override
  String get rescanMetadataDone => 'Metadaten aktualisiert.';

  @override
  String get backupSectionSubtitle =>
      'Statistiken, lokale Playlists und Favoriten';

  @override
  String get playlistsBackupSection => 'Playlists und Favoriten';

  @override
  String get exportPlaylistsTitle => 'Playlists und Favoriten exportieren';

  @override
  String get exportPlaylistsSubtitle =>
      'Speichert deine manuellen Playlists und Favoriten in einer JSON-Datei.';

  @override
  String get restorePlaylistsTitle =>
      'Playlists und Favoriten wiederherstellen';

  @override
  String get restorePlaylistsSubtitle =>
      'Importiert eine frühere JSON-Sicherung und führt sie zusammen.';

  @override
  String get restorePlaylistsConfirm =>
      'Favoriten werden hinzugefügt und manuelle Playlists aus der Datei aktualisiert. Deine übrigen lokalen Playlists bleiben erhalten.';

  @override
  String get playlistsBackupSaved => 'Playlist-Sicherung gespeichert.';

  @override
  String playlistsBackupRestored(int playlists, int favorites) {
    return '$playlists Playlists und $favorites Favoriten wiederhergestellt.';
  }
}
