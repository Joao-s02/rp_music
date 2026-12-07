// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appName => 'RP Music';

  @override
  String get navLibrary => 'Libreria';

  @override
  String get navDailyMix => 'Mix del giorno';

  @override
  String get navSettings => 'Impostazioni';

  @override
  String get cancel => 'Annulla';

  @override
  String get save => 'Salva';

  @override
  String get apply => 'Applica';

  @override
  String get delete => 'Elimina';

  @override
  String get close => 'Chiudi';

  @override
  String get back => 'Indietro';

  @override
  String get retry => 'Riprova';

  @override
  String get understood => 'Ho capito';

  @override
  String get undo => 'Annulla';

  @override
  String get play => 'Riproduci';

  @override
  String get pause => 'Pausa';

  @override
  String get previous => 'Precedente';

  @override
  String get next => 'Successiva';

  @override
  String get shuffle => 'Casuale';

  @override
  String get repeatOff => 'Ripetizione disattivata';

  @override
  String get repeatOne => 'Ripeti brano';

  @override
  String get repeatAll => 'Ripeti tutto';

  @override
  String get favorite => 'Preferito';

  @override
  String get localAudio => 'Audio locale';

  @override
  String get audioFormatFallback => 'Audio';

  @override
  String get chooseSongPrompt => 'Scegli un brano';

  @override
  String get yourLocalLibrary => 'La tua libreria locale';

  @override
  String get unknownArtist => 'Artista sconosciuto';

  @override
  String get noSong => 'Nessun brano';

  @override
  String get libraryViewTitle => 'Vista libreria';

  @override
  String get libraryCategorySongs => 'Brani';

  @override
  String get libraryCategoryAlbums => 'Album';

  @override
  String get libraryCategoryArtists => 'Artisti';

  @override
  String get libraryCategoryFolders => 'Cartelle';

  @override
  String get libraryCategoryFavorites => 'Preferiti';

  @override
  String get libraryCategoryPlaylists => 'Playlist';

  @override
  String libraryTrackCountStatus(int count) {
    return 'Libreria · $count brani';
  }

  @override
  String libraryTrackCountScanningStatus(int count, int processed, int total) {
    return 'Libreria · $count brani · Metadati $processed/$total';
  }

  @override
  String get search => 'Cerca';

  @override
  String get searchSongs => 'Cerca brani';

  @override
  String get closeSearch => 'Chiudi ricerca';

  @override
  String get searchInYourMusic => 'Cerca nella tua musica';

  @override
  String get recentSearches => 'Ricerche recenti';

  @override
  String get clearHistory => 'Cancella cronologia';

  @override
  String get searchPrompt => 'Cerca brani, artisti, album o playlist';

  @override
  String get seeLess => 'Mostra meno';

  @override
  String seeAllCount(int count) {
    return 'Vedi tutto ($count)';
  }

  @override
  String get noResults => 'Nessun risultato';

  @override
  String get noResultsDot => 'Nessun risultato.';

  @override
  String get songOptionsTooltip => 'Opzioni brano';

  @override
  String goToAlbumItem(String album) {
    return 'Vai all\'album · $album';
  }

  @override
  String goToArtistItem(String artist) {
    return 'Vai all\'artista · $artist';
  }

  @override
  String get moreOptions => 'Altre opzioni';

  @override
  String get newPlaylist => 'Nuova playlist';

  @override
  String get libraryOptionsTooltip => 'Opzioni libreria';

  @override
  String get chooseFolder => 'Scegli cartella';

  @override
  String get folderShort => 'Cartella';

  @override
  String get openingYourLibrary => 'Apertura della libreria…';

  @override
  String get favoritesEmpty => 'I tuoi brani preferiti appariranno qui.';

  @override
  String get emptyTracksFallback =>
      'Nessun brano. Aggiorna la cartella o cambia ricerca.';

  @override
  String get pullToRefreshLibrary => 'Aggiorna libreria';

  @override
  String get filtering => 'Ordinamento';

  @override
  String get playNext => 'Riproduci successivo';

  @override
  String get addToEndOfQueue => 'Aggiungi in fondo alla coda';

  @override
  String get refresh => 'Aggiorna';

  @override
  String get orderTooltip => 'Ordina';

  @override
  String get sortSongs => 'Ordina brani';

  @override
  String get sortPlaylists => 'Ordina playlist';

  @override
  String get descending => 'Decrescente';

  @override
  String get ascending => 'Crescente';

  @override
  String get sortByTitle => 'Titolo';

  @override
  String get sortByArtist => 'Artista';

  @override
  String get sortByAlbum => 'Album';

  @override
  String get sortByDuration => 'Durata';

  @override
  String get sortByModified => 'Data di modifica';

  @override
  String get sortBySize => 'Dimensione';

  @override
  String get sortByFilename => 'Nome file';

  @override
  String get sortByName => 'Nome';

  @override
  String get sortBySongCount => 'Numero di brani';

  @override
  String get rootFolder => 'Cartella principale';

  @override
  String songsCount(int count) {
    return '$count brani';
  }

  @override
  String songsCountWithArtist(int count, String artist) {
    return '$count brani · $artist';
  }

  @override
  String tracksCount(int count) {
    return '$count tracce';
  }

  @override
  String get playAlbum => 'Riproduci album';

  @override
  String get addAlbumToPlaylist => 'Aggiungi album a una playlist';

  @override
  String get createNewPlaylist => 'Crea nuova playlist';

  @override
  String get albumAddedToPlaylist => 'Album aggiunto alla playlist';

  @override
  String get addedNext => 'Aggiunto come successivo';

  @override
  String get addedToQueue => 'Aggiunto alla coda';

  @override
  String get removedFromPlaylist => 'Rimosso dalla playlist';

  @override
  String get removeFromThisPlaylist => 'Rimuovi da questa playlist';

  @override
  String get addToFavorites => 'Aggiungi ai preferiti';

  @override
  String get removeFromFavorites => 'Rimuovi dai preferiti';

  @override
  String get addToPlaylist => 'Aggiungi a una playlist';

  @override
  String get songDetails => 'Dettagli brano';

  @override
  String get deleteFromDevice => 'Elimina dal dispositivo';

  @override
  String get createPlaylistLabel => 'Crea playlist';

  @override
  String get chooseNewPlaylistName => 'Scegli un nuovo nome per la playlist.';

  @override
  String get addAction => 'Aggiungi';

  @override
  String get playlistOptionsTooltip => 'Opzioni playlist';

  @override
  String get changeCover => 'Cambia copertina';

  @override
  String get deletePlaylist => 'Elimina playlist';

  @override
  String playlistMissingCount(int count) {
    return '$count brani non disponibili in questa cartella';
  }

  @override
  String get playlistMissingSubtitle =>
      'Vengono conservati nel caso tornassi alla cartella precedente.';

  @override
  String get removeAction => 'Rimuovi';

  @override
  String get savedAutomaticPlaylist => 'Playlist automatica salvata';

  @override
  String get localPlaylistLabel => 'PLAYLIST LOCALE';

  @override
  String playlistDescription(int count, int minutes) {
    return '$count brani · $minutes min';
  }

  @override
  String playlistDescriptionMissing(int count, int minutes, int missing) {
    return '$count brani · $minutes min · $missing non disponibili';
  }

  @override
  String get mixActive => 'Mix attivo';

  @override
  String get enableMix => 'Attiva mix';

  @override
  String get playlistEmptyOutsideFolder =>
      'I brani di questa playlist sono fuori dalla cartella attuale.';

  @override
  String get playlistEmptyAddFromLibrary =>
      'Aggiungi brani dal menu della libreria.';

  @override
  String get createPlaylistEmpty =>
      'Crea una playlist per raccogliere la tua musica.';

  @override
  String playlistAvailableCount(int count) {
    return '$count disponibili';
  }

  @override
  String playlistAvailableCountMissing(int count, int missing) {
    return '$count disponibili · $missing non disponibili';
  }

  @override
  String deletePlaylistConfirm(String name) {
    return 'Eliminare «$name»? I brani resteranno sul dispositivo e nella libreria.';
  }

  @override
  String get mixSavedSnack => 'Mix salvato in Libreria → Playlist';

  @override
  String get viewPlaylist => 'Vedi playlist';

  @override
  String get deleteFromDeviceTitle => 'Eliminare dal dispositivo?';

  @override
  String deleteFromDeviceConfirm(String title) {
    return 'Il file di «$title» verrà eliminato e rimosso da preferiti e playlist. Questa azione è irreversibile.';
  }

  @override
  String get deleteFileButton => 'Elimina file';

  @override
  String get newPlaylistTitle => 'Nuova playlist';

  @override
  String get nameLabel => 'Nome';

  @override
  String get createAction => 'Crea';

  @override
  String get chooseOwnImage => 'Scegli un\'immagine';

  @override
  String get useAutomaticMosaic => 'Usa mosaico automatico';

  @override
  String get imageMaxSizeError => 'Scegli un\'immagine fino a 8 MB.';

  @override
  String get imageTooManyPixelsError => 'L\'immagine ha troppi pixel.';

  @override
  String get imageSaveError => 'Impossibile salvare l\'immagine.';

  @override
  String get backToAlbums => 'Torna agli album';

  @override
  String get albumOptionsTooltip => 'Opzioni album';

  @override
  String get localAlbumLabel => 'ALBUM LOCALE';

  @override
  String get variousArtists => 'Artisti vari';

  @override
  String albumDescriptionKnown(int count, String duration) {
    return '$count brani · $duration noti';
  }

  @override
  String albumTrackCount(int count) {
    return '$count brani';
  }

  @override
  String get currentQueueTab => 'Coda attuale';

  @override
  String get albumTracksTab => 'Brani dell\'album';

  @override
  String get albumNoMatchingTracks =>
      'Nessun brano corrispondente in questo album.';

  @override
  String get albumQueueEmpty =>
      'La coda è vuota. Riproduci l\'album per iniziare.';

  @override
  String get noIndexedMusicBadge => '● Nessuna musica indicizzata · 0 brani';

  @override
  String get emptyLibraryTitle => 'La tua libreria è silenziosa';

  @override
  String get emptyLibrarySubtitle =>
      'RP Music riproduce i file audio locali salvati sul tuo dispositivo senza connessione né account.';

  @override
  String get openingFolder => 'Apertura cartella…';

  @override
  String get scanDevice => 'Scansiona dispositivo';

  @override
  String get subfoldersIncludedNote =>
      'Verranno incluse anche le sottocartelle.';

  @override
  String get suggestedQuickPaths => 'PERCORSI RAPIDI CONSIGLIATI';

  @override
  String get commonFolder => 'Cartella comune';

  @override
  String get sdCard => 'Scheda SD';

  @override
  String get chooseIfAvailable => 'Scegli se disponibile';

  @override
  String get welcomeTitle1 => 'La tua musica, a modo tuo';

  @override
  String get welcomeDesc1 =>
      'Ascolta i tuoi file in RP Music senza account né connessione.';

  @override
  String get welcomeTitle2 => 'Scegli dove cercare la musica';

  @override
  String get welcomeDesc2 =>
      'Seleziona una cartella musicale o cerca i file audio compatibili sul dispositivo.';

  @override
  String get welcomeTitle3 => 'Controlli a portata di mano';

  @override
  String get welcomeDesc3 =>
      'Attiva le notifiche di riproduzione per accedere ai controlli da Android. Puoi decidere più tardi nelle Impostazioni.';

  @override
  String get welcomeTitle4 => 'Premi play';

  @override
  String get welcomeDesc4 =>
      'Tocca un brano in Libreria e apri il lettore dalla barra in basso per vedere la coda, seguire il testo o regolare l\'audio.';

  @override
  String get changeFolder => 'Cambia cartella';

  @override
  String libraryReadyCount(int count) {
    return 'Libreria pronta · $count brani';
  }

  @override
  String get notificationsEnabled => 'Notifiche attivate';

  @override
  String get allowNotifications => 'Consenti notifiche';

  @override
  String stepOfTotal(int step, int total) {
    return 'Passaggio $step di $total';
  }

  @override
  String get openLibrary => 'Apri libreria';

  @override
  String get chooseLater => 'Scegli più tardi';

  @override
  String get continueAction => 'Continua';

  @override
  String get openPlayerTooltip => 'Apri lettore';

  @override
  String get nowPlayingTitle => 'In riproduzione';

  @override
  String get minimizePlayerLabel => 'Riduci lettore';

  @override
  String get showNavigationTooltip => 'Mostra navigazione';

  @override
  String get audioOutput => 'Uscita audio';

  @override
  String get changeAudioOutputTooltip => 'Cambia uscita audio';

  @override
  String get soundSettings => 'Impostazioni audio';

  @override
  String get bluetoothDevices => 'Dispositivi Bluetooth';

  @override
  String get audioOutputChangeFailed => 'Impossibile cambiare l\'uscita audio.';

  @override
  String get windowsSoundSettingsHint =>
      'Apri Sistema > Audio per cambiare l\'uscita.';

  @override
  String get lyrics => 'Testi';

  @override
  String get queue => 'Coda';

  @override
  String get volume => 'Volume';

  @override
  String get mute => 'Disattiva audio';

  @override
  String get unmute => 'Riattiva audio';

  @override
  String volumePercentSemantic(int percent) {
    return 'Volume $percent percento';
  }

  @override
  String get playerOptionsTooltip => 'Opzioni lettore';

  @override
  String get goToAlbum => 'Vai all\'album';

  @override
  String get equalizer => 'Equalizzatore';

  @override
  String get shareSong => 'Condividi brano';

  @override
  String get shareSongFailed => 'Impossibile condividere il brano.';

  @override
  String get sleepTimer => 'Timer di spegnimento';

  @override
  String sleepTimerRemaining(int minutes) {
    return '$minutes min rimanenti';
  }

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get cancelTimer => 'Annulla timer';

  @override
  String get timerCancelled => 'Timer annullato';

  @override
  String timerPausedInMinutes(int minutes) {
    return 'La musica andrà in pausa tra $minutes min';
  }

  @override
  String get detailTitle => 'Titolo';

  @override
  String get detailArtists => 'Artisti';

  @override
  String get detailAlbum => 'Album';

  @override
  String get detailSource => 'Origine';

  @override
  String get detailFormat => 'Formato';

  @override
  String get detailDuration => 'Durata';

  @override
  String get detailTrack => 'Traccia';

  @override
  String get detailDisc => 'Disco';

  @override
  String get detailSize => 'Dimensione';

  @override
  String get detailLocation => 'Posizione';

  @override
  String get closeQueue => 'Chiudi coda';

  @override
  String get recentlyPlayed => 'Ascoltati di recente';

  @override
  String get editMix => 'Modifica mix';

  @override
  String get shuffleEnabled => 'Casuale attivato';

  @override
  String get unlockOrder => 'Sblocca ordine';

  @override
  String get lockOrder => 'Blocca ordine';

  @override
  String get disableQueueRepeat => 'Disattiva ripetizione coda';

  @override
  String get repeatQueueForever => 'Ripeti coda all\'infinito';

  @override
  String get shuffleQueue => 'Mescola coda';

  @override
  String get clearPending => 'Svuota in coda';

  @override
  String playingNowArtist(String artist) {
    return 'In riproduzione · $artist';
  }

  @override
  String get upNext => 'Successivi';

  @override
  String get noPendingSongs => 'Nessun brano in coda';

  @override
  String get moveNext => 'Riproduci subito dopo';

  @override
  String get moveUp => 'Sposta su';

  @override
  String get moveDown => 'Sposta giù';

  @override
  String get removeFromQueue => 'Rimuovi dalla coda';

  @override
  String get songRemovedFromQueue => 'Brano rimosso';

  @override
  String get dragToReorder => 'Trascina per riordinare';

  @override
  String get removedFromFavorites => 'Rimosso dai preferiti';

  @override
  String get eqBasic => 'Base';

  @override
  String get eqAdvanced => 'Avanzato';

  @override
  String get eqUnavailable =>
      'L\'equalizzatore non è disponibile su questo dispositivo.';

  @override
  String get eqOpenSongForBands => 'Avvia un brano per caricare le bande.';

  @override
  String get eqDeviceNoGain =>
      'Il dispositivo non consente di regolare il guadagno delle bande.';

  @override
  String get eqPresets => 'Preset';

  @override
  String get eqPresetFlat => 'Piatto';

  @override
  String get eqPresetBass => 'Bassi';

  @override
  String get eqPresetVocals => 'Voci';

  @override
  String get eqPresetTreble => 'Alti';

  @override
  String get eqBassLevel => 'Livello bassi';

  @override
  String get eqTrebleLevel => 'Livello alti';

  @override
  String get eqAndroidBandsNote =>
      'La curva si adatta alle bande dell\'equalizzatore Android. Filtri parametrici ed effetti aggiuntivi non sono disponibili.';

  @override
  String get eqPreamp => 'Preamplificazione';

  @override
  String get eqStereoBalance => 'Bilanciamento stereo';

  @override
  String get eqBalanceCenter => 'Centro';

  @override
  String eqBalanceLeft(int percent) {
    return '$percent% sin.';
  }

  @override
  String eqBalanceRight(int percent) {
    return '$percent% des.';
  }

  @override
  String get eqPeakLimiter => 'Limitatore picchi';

  @override
  String get eqNoDynamics =>
      'Questa build non supporta preamplificazione, bilanciamento o limitatore.';

  @override
  String get eqParametricFilters => 'Filtri parametrici';

  @override
  String get eqRemoveFilter => 'Rimuovi filtro';

  @override
  String get eqAddFilter => 'Aggiungi filtro';

  @override
  String get eqSavedProfiles => 'Profili salvati';

  @override
  String eqProfileOptions(String name) {
    return 'Opzioni di $name';
  }

  @override
  String get eqExport => 'Esporta';

  @override
  String get eqSaveProfile => 'Salva profilo';

  @override
  String get eqImportProfile => 'Importa profilo';

  @override
  String get eqProfileName => 'Nome profilo';

  @override
  String get eqProfileTooLarge => 'Il file del profilo è troppo grande.';

  @override
  String get eqOperationFailed =>
      'Impossibile completare l\'operazione dell\'equalizzatore.';

  @override
  String eqFilterValueRange(double min, double max) {
    return 'Inserisci un valore tra $min e $max.';
  }

  @override
  String get eqParametricFilter => 'Filtro parametrico';

  @override
  String get eqFrequencyHz => 'Frequenza (Hz)';

  @override
  String get eqGainDb => 'Guadagno (dB)';

  @override
  String get eqQFactor => 'Fattore Q · larghezza di banda';

  @override
  String get profile => 'Profilo';

  @override
  String get profileCardSubtitle => 'Il tuo profilo, statistiche e RP Rewind';

  @override
  String get editProfile => 'Modifica profilo';

  @override
  String get yourProfile => 'Il tuo profilo';

  @override
  String get addPhoto => 'Aggiungi foto';

  @override
  String get changePhoto => 'Cambia foto';

  @override
  String get removePhoto => 'Rimuovi foto';

  @override
  String get usernameLabel => 'Nome utente';

  @override
  String get profileLocalNotice =>
      'Il tuo profilo è salvato su questo dispositivo.';

  @override
  String get saveProfile => 'Salva profilo';

  @override
  String get profileInvalidImage => 'Scegli un\'immagine valida fino a 12 MB.';

  @override
  String get profileSaveFailed => 'Impossibile salvare il profilo.';

  @override
  String get noListensYet => 'Nessun ascolto registrato finora.';

  @override
  String get statsWelcome => 'Benvenuto nelle tue statistiche';

  @override
  String statsWelcomeUser(String name) {
    return 'Benvenuto nelle tue statistiche, $name';
  }

  @override
  String get playbackTimeSection => 'Tempo di riproduzione';

  @override
  String get today => 'Oggi';

  @override
  String get thisWeek => 'Questa settimana';

  @override
  String get thisMonth => 'Questo mese';

  @override
  String get yourActivitySection => 'La tua attività';

  @override
  String get period => 'Periodo';

  @override
  String get last7Days => 'Ultimi 7 giorni';

  @override
  String get last30Days => 'Ultimi 30 giorni';

  @override
  String get allHistory => 'Tutta la cronologia';

  @override
  String listensCount(int count) {
    return '$count ascolti';
  }

  @override
  String differentSongsCount(int count) {
    return '$count brani diversi';
  }

  @override
  String get currentStreak => 'Serie attuale';

  @override
  String get longestStreak => 'Serie più lunga';

  @override
  String get streakOneDay => '1 giorno';

  @override
  String streakManyDays(int days) {
    return '$days giorni';
  }

  @override
  String get monthlyActivity => 'Attività mensile';

  @override
  String get dailyActivity => 'Attività giornaliera';

  @override
  String get noActivityYet => 'Nessuna attività registrata finora.';

  @override
  String listensForBucket(String label) {
    return 'Ascolti del $label';
  }

  @override
  String get top5Songs => 'Top 5 brani';

  @override
  String get oldListensHistoryNote =>
      'Gli ascolti meno recenti senza dettaglio giornaliero appaiono nella classifica di Tutta la cronologia.';

  @override
  String get noListensRecorded => 'Nessun ascolto registrato';

  @override
  String get songCountThresholdNote =>
      'Un brano conta dopo oltre 30 secondi di ascolto.';

  @override
  String get top5Artists => 'Top 5 artisti';

  @override
  String get noArtistsInPeriod => 'Nessun artista in questo periodo.';

  @override
  String get listeningHabits => 'Abitudini di ascolto';

  @override
  String get noListeningTimeYet => 'Nessun tempo di ascolto registrato';

  @override
  String get favoriteDay => 'Giorno preferito';

  @override
  String get mostIntenseDay => 'Il tuo giorno più attivo';

  @override
  String get averagePerListeningDay => 'Media per giorno di ascolto';

  @override
  String get weekdayMonShort => 'lun';

  @override
  String get weekdayTueShort => 'mar';

  @override
  String get weekdayWedShort => 'mer';

  @override
  String get weekdayThuShort => 'gio';

  @override
  String get weekdayFriShort => 'ven';

  @override
  String get weekdaySatShort => 'sab';

  @override
  String get weekdaySunShort => 'dom';

  @override
  String get weekdayMon => 'Lunedì';

  @override
  String get weekdayTue => 'Martedì';

  @override
  String get weekdayWed => 'Mercoledì';

  @override
  String get weekdayThu => 'Giovedì';

  @override
  String get weekdayFri => 'Venerdì';

  @override
  String get weekdaySat => 'Sabato';

  @override
  String get weekdaySun => 'Domenica';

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
  String get listeningHistorySection => 'Cronologia ascolti';

  @override
  String get saveBackup => 'Salva backup';

  @override
  String get saveBackupSubtitle =>
      'Scegli dove salvare il file JSON. Puoi anche caricarlo su Drive.';

  @override
  String get restoreBackup => 'Ripristina backup';

  @override
  String get restoreBackupSubtitle =>
      'Seleziona un file delle statistiche di RP Music.';

  @override
  String get backupIncompatible =>
      'Il backup è incompatibile, danneggiato o supera i 32 MB.';

  @override
  String get operationFailedTryAgain =>
      'Impossibile completare l\'operazione. Riprova.';

  @override
  String get backupExceeds32Mb => 'Il backup supera i 32 MB.';

  @override
  String get backupSaved => 'Backup delle statistiche salvato.';

  @override
  String get restoreStatsTitle => 'Ripristinare le statistiche?';

  @override
  String get restoreStatsConfirm =>
      'Il backup sostituirà la cronologia di ascolto su questo dispositivo.';

  @override
  String get restoreAction => 'Ripristina';

  @override
  String get statsRestored => 'Statistiche ripristinate.';

  @override
  String get rewindTitle => 'RP Rewind';

  @override
  String get rewindArrivesDec31 => 'Il tuo Rewind arriva il 31 dicembre';

  @override
  String get rewindNotAvailableYet => 'Nessun Rewind ancora disponibile';

  @override
  String get rewindLocalNote =>
      'Il tuo riepilogo è preparato con gli ascolti salvati su questo dispositivo.';

  @override
  String yourRewindYear(int year) {
    return 'Il tuo RP Rewind $year';
  }

  @override
  String rewindYearTitle(int year) {
    return 'RP Rewind $year';
  }

  @override
  String get rewindExportFailed => 'Impossibile esportare il Rewind.';

  @override
  String rewindSongsAndArtists(int songs, int artists) {
    return '$songs brani · $artists artisti';
  }

  @override
  String rewindBestStreak(int days) {
    return 'Miglior serie · $days giorni';
  }

  @override
  String rewindMostActiveDay(String date) {
    return 'Giorno più attivo · $date';
  }

  @override
  String rewindMostActiveMonth(int month, int year) {
    return 'Mese più attivo · $month/$year';
  }

  @override
  String rewindTopGenre(String genre) {
    return 'Genere più ascoltato · $genre';
  }

  @override
  String rewindMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String rewindArtistOfYearLabel(String artist) {
    return 'Artista dell\'anno · $artist';
  }

  @override
  String rewindSinceDate(String date, String name) {
    return 'Dal $date · $name';
  }

  @override
  String get rewindMyMusicalYear => 'Il mio anno musicale';

  @override
  String get rewindYourMusicalYear => 'Il tuo anno musicale';

  @override
  String rewindListensSince(String date) {
    return 'Ascolti dal $date';
  }

  @override
  String get rewindListeningTime => 'Tempo di ascolto';

  @override
  String rewindMinutesLong(int minutes) {
    return '$minutes minuti';
  }

  @override
  String get rewindYourSongOfYear => 'Il tuo brano dell\'anno';

  @override
  String get rewindYourArtistOfYear => 'Il tuo artista dell\'anno';

  @override
  String get rewindHowYouListened => 'Come hai ascoltato';

  @override
  String get rewindFormatStory => 'Storia';

  @override
  String get rewindFormatSquare => 'Quadrato';

  @override
  String get rewindFormatPortrait => 'Verticale';

  @override
  String get rewindCoverColor => 'Colore copertina';

  @override
  String get rewindSavePng => 'Salva PNG';

  @override
  String get shareAction => 'Condividi';

  @override
  String get appearLessInMix => 'Apparirà meno nel tuo mix';

  @override
  String get dailyMixAddSongs =>
      'Aggiungi brani alla libreria per ascoltare il tuo mix del giorno.';

  @override
  String get dailyMixUnavailable =>
      'I brani del mix di oggi non sono più disponibili nella libreria.';

  @override
  String get regenerateMix => 'Rigenera mix';

  @override
  String get dailyMixFavsOnly => 'Una selezione con i tuoi preferiti.';

  @override
  String get dailyMixSelectionToday =>
      'Una selezione dalla tua libreria per oggi.';

  @override
  String dailyMixFavsAndArtists(String artists) {
    return 'I tuoi preferiti e la musica di $artists.';
  }

  @override
  String dailyMixTodayWithArtists(String artists) {
    return 'Una selezione per oggi con $artists.';
  }

  @override
  String todayYourMixIs(String title) {
    return 'Il tuo mix di oggi è $title';
  }

  @override
  String mixSongsAndDescription(int count, String description) {
    return '$count brani · $description';
  }

  @override
  String playTrackTitle(String title) {
    return 'Riproduci $title';
  }

  @override
  String get playMix => 'Riproduci mix';

  @override
  String get playMixShuffle => 'Riproduci mix casuale';

  @override
  String get mixPreferences => 'Preferenze mix';

  @override
  String mixResetDislikedPrompt(int count) {
    return 'Hai contrassegnato $count brani come «Non mi interessa». Vuoi includerli di nuovo con frequenza normale?';
  }

  @override
  String get resetAction => 'Ripristina';

  @override
  String get saveAsPlaylist => 'Salva come playlist';

  @override
  String get holdSongForRecommendations =>
      'Tieni premuto un brano per regolare i tuoi consigli.';

  @override
  String get notInterested => 'Non mi interessa';

  @override
  String get notInterestedSubtitle =>
      'Mostra meno questo brano e aggiorna il mix';

  @override
  String get collageStyle => 'Stile collage';

  @override
  String get collageMosaic => 'Mosaico';

  @override
  String get collageOrbit => 'Orbita';

  @override
  String get collageCutouts => 'Ritagli';

  @override
  String get collageFan => 'Ventaglio';

  @override
  String get monthJanShort => 'gen';

  @override
  String get monthFebShort => 'feb';

  @override
  String get monthMarShort => 'mar';

  @override
  String get monthAprShort => 'apr';

  @override
  String get monthMayShort => 'mag';

  @override
  String get monthJunShort => 'giu';

  @override
  String get monthJulShort => 'lug';

  @override
  String get monthAugShort => 'ago';

  @override
  String get monthSepShort => 'set';

  @override
  String get monthOctShort => 'ott';

  @override
  String get monthNovShort => 'nov';

  @override
  String get monthDecShort => 'dic';

  @override
  String get joinAnd => ' e ';

  @override
  String get syncedLyrics => 'Testi sincronizzati';

  @override
  String get lyricPreviewLine1 => 'La città risuona';

  @override
  String get lyricPreviewLine2 => 'E io seguo il ritmo';

  @override
  String get lyricStyleOriginal => 'Original RP';

  @override
  String get lyricStyleKaraoke => 'Karaoke';

  @override
  String get lyricStyleSoftFocus => 'Messa a fuoco morbida';

  @override
  String get lyricStylePulse => 'Impulso';

  @override
  String get unlockLyrics => 'Sblocca testo';

  @override
  String get lockLyrics => 'Blocca testo';

  @override
  String get followSong => 'Segui brano';

  @override
  String get openStage => 'Apri scena';

  @override
  String get importLrcOrTxt => 'Importa LRC o TXT';

  @override
  String get exitStage => 'Esci dalla scena';

  @override
  String get tapBackdropToHideControls =>
      'Tocca lo sfondo per nascondere i controlli';

  @override
  String get lyricsReadFailed => 'Impossibile leggere il testo salvato.';

  @override
  String get lyricsFileTooLargeOrUnreadable =>
      'Il file supera 256 KB o è illeggibile.';

  @override
  String get lyricsFileTooLarge => 'Il file supera 256 KB.';

  @override
  String get lyricsFileEmpty => 'Il file è vuoto.';

  @override
  String get lyricsImportFailed => 'Impossibile importare il testo.';

  @override
  String get importLyricsPrompt => 'Importa un testo in formato LRC o TXT.';

  @override
  String get searchingLyrics => 'Ricerca testo…';

  @override
  String get noLyricsAvailable => 'Nessun testo disponibile.';

  @override
  String get importLyrics => 'Importa testo';

  @override
  String get lyricsNoSyncTimes =>
      'Questa copia non include tempi di sincronizzazione.';

  @override
  String get mixVolume => 'Volume';

  @override
  String get mixEqualizer => 'Equalizzatore';

  @override
  String get mixEffects => 'Effetti';

  @override
  String get mixPosition => 'Posizione';

  @override
  String get mixCustom => 'Personalizzato';

  @override
  String get mixFade => 'Dissolvenza';

  @override
  String get mixPresetWave => 'Onda';

  @override
  String get mixPresetCut => 'Taglio';

  @override
  String get mixPresetRhythmicCut => 'Taglio ritmico';

  @override
  String get mixVolUniform => 'Uniforme';

  @override
  String get mixVolSmooth => 'Morbido';

  @override
  String get mixVolLateIn => 'Ingresso tardivo';

  @override
  String get mixVolQuickOut => 'Uscita rapida';

  @override
  String get mixEqFlat => 'Piatto';

  @override
  String get mixEqReduceBass => 'Riduci bassi';

  @override
  String get mixEqBoostMids => 'Esalta medi';

  @override
  String get mixEqSoftenTreble => 'Attenua alti';

  @override
  String get mixFxNone => 'Nessun effetto';

  @override
  String get mixFxSoftLowPass => 'Passa-basso leggero';

  @override
  String get mixFxStrongLowPass => 'Passa-basso intenso';

  @override
  String get mixFxSoftHighPass => 'Passa-alto leggero';

  @override
  String get mixFxStrongHighPass => 'Passa-alto intenso';

  @override
  String get mixPreviewInterrupted => 'Anteprima interrotta.';

  @override
  String get mixTransitionPlayFailed =>
      'Impossibile riprodurre questa transizione.';

  @override
  String get mixReadingAudio => 'Lettura audio…';

  @override
  String get mixWaveUnavailable => 'Forma d\'onda non disponibile';

  @override
  String get mixEntry => 'Ingresso';

  @override
  String get mixExit => 'Uscita';

  @override
  String mixStep(String lane, int step) {
    return '$lane · Passo $step';
  }

  @override
  String get mixSilence => 'Silenzio';

  @override
  String get mixCrossfadeStart => 'Inizio dissolvenza';

  @override
  String get mixStopPreview => 'Ferma anteprima';

  @override
  String get mixLoopPreview => 'Ascolta in loop';

  @override
  String get mixSave => 'Salva mix';

  @override
  String get mixPrevTransition => 'Transizione precedente';

  @override
  String get mixNextTransition => 'Transizione successiva';

  @override
  String mixTransitionCounter(int current, int total) {
    return 'Transizione $current di $total';
  }

  @override
  String get mixNeedsDurations =>
      'È necessaria la durata di entrambi i brani per modificare questa transizione.';

  @override
  String mixBarsCount(int count) {
    return '$count batt.';
  }

  @override
  String mixDurationSeconds(int seconds) {
    return 'Durata · $seconds s';
  }

  @override
  String get mixFullTransition => 'Transizione completa';

  @override
  String get mixVolPresetsBoth => 'Preset volume · entrambi i brani';

  @override
  String get mixVolBySteps => 'Volume a passi';

  @override
  String get mixLinear => 'Lineare';

  @override
  String get mixEqualPower => 'Potenza costante';

  @override
  String get mixInCurve => 'Curva in ingresso';

  @override
  String get mixOutCurve => 'Curva in uscita';

  @override
  String get mixEqPresets => 'Preset equalizzatore';

  @override
  String get mixMids => 'Medi';

  @override
  String get mixEffectsPresets => 'Preset effetti';

  @override
  String get mixNoFilter => 'Nessun filtro';

  @override
  String mixLowPassPercent(int percent) {
    return 'Passa-basso · $percent%';
  }

  @override
  String mixHighPassPercent(int percent) {
    return 'Passa-alto · $percent%';
  }

  @override
  String get mixUseAuto => 'Usa automatico';

  @override
  String get mixMajor => 'maggiore';

  @override
  String get mixMinor => 'minore';

  @override
  String get noteC => 'Do';

  @override
  String get noteCSharp => 'Do♯';

  @override
  String get noteD => 'Re';

  @override
  String get noteEFlat => 'Mi♭';

  @override
  String get noteE => 'Mi';

  @override
  String get noteF => 'Fa';

  @override
  String get noteFSharp => 'Fa♯';

  @override
  String get noteG => 'Sol';

  @override
  String get noteAFlat => 'La♭';

  @override
  String get noteA => 'La';

  @override
  String get noteBFlat => 'Si♭';

  @override
  String get noteB => 'Si';

  @override
  String get searchInSettings => 'Cerca nelle impostazioni';

  @override
  String get clearSearch => 'Cancella ricerca';

  @override
  String get noSettingsFound => 'Nessuna impostazione trovata';

  @override
  String get preferencesSection => 'Preferenze';

  @override
  String get appearance => 'Aspetto';

  @override
  String get appearanceSubtitle => 'Temi, tema scuro e vista playlist';

  @override
  String get playback => 'Riproduzione';

  @override
  String get playbackSubtitle => 'Ripetizione, dissolvenza e normalizzazione';

  @override
  String get library => 'Libreria';

  @override
  String get librarySettingsSubtitle => 'Cartella musicale e permessi';

  @override
  String get language => 'Lingua';

  @override
  String get languageSystem => 'Lingua di sistema';

  @override
  String get statsBackup => 'Backup statistiche';

  @override
  String get statsBackupSubtitle =>
      'Salva o ripristina la cronologia di ascolto';

  @override
  String get supportProjectSection => 'Supporta il progetto';

  @override
  String get starOnGitHub => 'Metti una stella su GitHub';

  @override
  String get starOnGitHubSubtitle =>
      'Ti piace RP Music? Puoi supportare il progetto con una stella.';

  @override
  String get systemSection => 'Sistema';

  @override
  String get backgroundPlayback => 'Riproduzione in background';

  @override
  String get systemControlsSubtitle => 'Controlli di sistema';

  @override
  String get homeScreen => 'Schermata Home';

  @override
  String get playbackWidgetSubtitle => 'Widget di riproduzione';

  @override
  String get informationSection => 'Informazioni';

  @override
  String get aboutRpMusic => 'Informazioni su RP Music';

  @override
  String get appVersionSubtitle => 'Versione app';

  @override
  String get versionAndUpdatesSubtitle => 'Versione e aggiornamenti';

  @override
  String get customizationSection => 'Personalizzazione';

  @override
  String get themes => 'Temi';

  @override
  String get liquidGlassBackground => 'Sfondo Liquid Glass';

  @override
  String get blurredCover => 'Copertina sfocata';

  @override
  String get coverColorsOption => 'Colori della copertina';

  @override
  String get playlistViewSetting => 'Vista playlist';

  @override
  String get playlistViewList => 'Elenco';

  @override
  String get playlistViewCards => 'Schede';

  @override
  String get darkTheme => 'Tema scuro';

  @override
  String get amoledBlack => 'Nero AMOLED';

  @override
  String get amoledBlackSubtitle =>
      'Usa uno sfondo nero puro con il tema scuro.';

  @override
  String get appColor => 'Colore dell\'app';

  @override
  String get accentOriginal => 'Originale';

  @override
  String get accentSlateBlue => 'Blu ardesia';

  @override
  String get accentSageGreen => 'Verde salvia';

  @override
  String get accentMauve => 'Malva';

  @override
  String get accentClayRose => 'Rosa argilla';

  @override
  String get accentSand => 'Sabbia';

  @override
  String get coverColorsSetting => 'Colori della copertina';

  @override
  String get coverColorsSubtitle =>
      'Adatta il colore dell\'app al brano in riproduzione.';

  @override
  String get fluidAnimations => 'Animazioni fluide';

  @override
  String get fluidAnimationsSubtitle =>
      'Rende più fluidi navigazione e cambi di brano nel lettore.';

  @override
  String get mixCollageSection => 'Collage del mix';

  @override
  String get rotateCollageDaily => 'Cambia stile ogni giorno';

  @override
  String get artistImagesSection => 'Immagini artisti';

  @override
  String get artistPhotos => 'Foto artisti';

  @override
  String get artistPhotosSubtitle =>
      'Se attivato, nome e brano vengono cercati su Deezer; Wikimedia funge da riserva per nome. Le foto sono salvate sul dispositivo.';

  @override
  String get interfaceSize => 'Dimensione interfaccia';

  @override
  String get resetSizeTooltip => 'Ripristina dimensione';

  @override
  String get appIcon => 'Icona dell\'app';

  @override
  String currentIcon(String name) {
    return 'Icona attuale: $name';
  }

  @override
  String get appIconChangeFailed => 'Impossibile cambiare icona.';

  @override
  String get appIconAuto => 'Automatica';

  @override
  String get appIconOriginal => 'Originale';

  @override
  String get appIconChristmas => 'Natale';

  @override
  String get appIconMonochrome => 'Monocromatica';

  @override
  String get queueSection => 'Coda';

  @override
  String get repeat => 'Ripetizione';

  @override
  String get repeatSettingOff => 'Disattivata';

  @override
  String get repeatSettingAll => 'Tutta la coda';

  @override
  String get repeatSettingOne => 'Un brano';

  @override
  String get transitionsSection => 'Transizioni';

  @override
  String get gaplessPlayback => 'Riproduzione senza pause';

  @override
  String get gaplessSubtitle =>
      'Si applica alle transizioni senza dissolvenza.';

  @override
  String get localMixer => 'Mixer locale';

  @override
  String get localMixerSubtitle =>
      'Allinea l\'ingresso al ritmo del brano precedente quando i tempi sono compatibili.';

  @override
  String get crossfadeSongs => 'Dissolvenza tra i brani';

  @override
  String get crossfadeSubtitle =>
      'Fonde i brani quando avanzano automaticamente.';

  @override
  String get manualCrossfade => 'Dissolvenza al cambio manuale';

  @override
  String get manualCrossfadeSubtitle =>
      'Si applica quando salti o scegli un altro brano durante la riproduzione.';

  @override
  String durationSecondsLabel(int seconds) {
    return 'Durata: $seconds s';
  }

  @override
  String secondsShortValue(int seconds) {
    return '$seconds s';
  }

  @override
  String get volumeSection => 'Volume';

  @override
  String get replayGainTitle => 'Normalizzazione volume (ReplayGain)';

  @override
  String get replayGainOff => 'Disattivata';

  @override
  String get replayGainTrack => 'Per brano';

  @override
  String get replayGainAlbum => 'Per album';

  @override
  String get systemTraySection => 'Barra di sistema';

  @override
  String get closeToTrayTitle => 'Continua a riprodurre alla chiusura';

  @override
  String get closeToTraySubtitle =>
      'Per chiudere completamente RP Music, scegli Esci nella barra di sistema.';

  @override
  String get notificationsSection => 'Notifiche';

  @override
  String get playbackControls => 'Controlli di riproduzione';

  @override
  String get permissionGranted => 'Permesso concesso';

  @override
  String get permissionDisabled => 'Permesso disattivato';

  @override
  String get permissionUnchecked => 'Stato del permesso non verificato';

  @override
  String get requestPermission => 'Richiedi permesso';

  @override
  String get openNotificationSettings => 'Apri impostazioni notifiche';

  @override
  String get batteryAndDiagnostics => 'Batteria e diagnostica';

  @override
  String get batteryRestrictions => 'Restrizioni batteria';

  @override
  String get batteryRestrictionsSubtitle =>
      'Controlla se Android limita l\'app in background.';

  @override
  String get mediaDiagnostics => 'Diagnostica multimediale';

  @override
  String get mediaDiagnosticsSubtitle =>
      'Controlla lo stato dell\'audio e del servizio.';

  @override
  String get playbackWidgetSection => 'Widget di riproduzione';

  @override
  String get homeScreenControls => 'Controlli sulla schermata Home';

  @override
  String get homeScreenControlsSubtitle =>
      'Copertina, pausa e cambio brano senza aprire RP Music.';

  @override
  String get addWidget => 'Aggiungi widget';

  @override
  String get addWidgetManualHint =>
      'Tieni premuto sulla Home → Widget → RP Music.';

  @override
  String get allowDeleteTitle => 'Consentire l\'eliminazione dei file?';

  @override
  String get allowDeleteDesc =>
      'Android ti chiederà di selezionare la stessa cartella musicale per concedere l\'accesso in scrittura. Puoi comunque ascoltare se annulli.';

  @override
  String get storageSection => 'Archiviazione';

  @override
  String get librarySource => 'Origine libreria';

  @override
  String get wholeDevice => 'Tutto il dispositivo';

  @override
  String get musicFolder => 'Cartella musicale';

  @override
  String get includesSubfolders => 'Include le sottocartelle.';

  @override
  String get androidIndexedAudio =>
      'Audio indicizzato da Android. Richiede permesso di lettura.';

  @override
  String get scanDrivesAudio => 'Cerca file audio nelle unità disponibili.';

  @override
  String get notSelected => 'Non selezionata';

  @override
  String get scanFiltersSection => 'Filtri di scansione';

  @override
  String get minimumDuration => 'Durata minima';

  @override
  String get noMinimum => 'Nessun minimo';

  @override
  String secondsCount(int seconds) {
    return '$seconds secondi';
  }

  @override
  String get oneMinute => '1 minuto';

  @override
  String get twoMinutes => '2 minuti';

  @override
  String get excludeFolder => 'Escludi cartella';

  @override
  String get excludeFolderSubtitle => 'Anche le sottocartelle vengono escluse.';

  @override
  String get removeExclusion => 'Rimuovi esclusione';

  @override
  String get filePermissionsSection => 'Permessi file';

  @override
  String get allowDeletingFiles => 'Consenti eliminazione file';

  @override
  String get chooseMusicFolderFirst => 'Scegli prima una cartella musicale.';

  @override
  String get folderWriteGranted => 'Permesso concesso per questa cartella.';

  @override
  String get permissionCheckFailed => 'Impossibile verificare il permesso.';

  @override
  String get checkingPermission => 'Verifica permesso…';

  @override
  String get permissionNotGranted => 'Permesso non concesso.';

  @override
  String get aboutGithubLinkFailed => 'Impossibile aprire il link GitHub.';

  @override
  String aboutVersionBeta(String version) {
    return 'Versione $version · Beta';
  }

  @override
  String get aboutDevelopment => 'Sviluppo';

  @override
  String get aboutCreatorDeveloper => 'Creatore e sviluppatore';

  @override
  String get aboutAndroidTester => 'Tester Android';

  @override
  String get aboutLinks => 'Collegamenti';

  @override
  String get aboutSourceCode => 'Codice sorgente';

  @override
  String get aboutReportIssue => 'Segnala un problema';

  @override
  String get aboutLicenses => 'Licenze';

  @override
  String get aboutLicenseAndNotices => 'Licenza e avvisi';

  @override
  String get aboutLicenseSubtitle => 'GPL-3.0-or-later e avvisi di terze parti';

  @override
  String get aboutDocuments => 'Documenti';

  @override
  String get aboutRpMusicLicense => 'Licenza RP Music';

  @override
  String get aboutThirdPartyNotices => 'Avvisi di terze parti';

  @override
  String get aboutAndroidComponents => 'Componenti Android';

  @override
  String get aboutWindowsAudio => 'Audio Windows';

  @override
  String get aboutLibrariesAndResources => 'Librerie e risorse';

  @override
  String get aboutLicensesByComponent => 'Licenze per componente';

  @override
  String get themeBuiltInSection => 'Inclusi in RP Music';

  @override
  String get themeDownloadedSection => 'Scaricati';

  @override
  String get themeImport => 'Importa tema';

  @override
  String get themeRemoveTooltip => 'Rimuovi tema';

  @override
  String get themeCatalogSection => 'Catalogo';

  @override
  String get themeAvailable => 'Temi disponibili';

  @override
  String get themeRefreshCatalog => 'Aggiorna catalogo';

  @override
  String get themeCatalogError => 'Impossibile aprire il catalogo';

  @override
  String get themeUpdateAvailable => 'Aggiornamento disponibile';

  @override
  String get themeInstalled => 'Installato';

  @override
  String get themeUpdateAction => 'Aggiorna tema';

  @override
  String get themeDownloadAction => 'Scarica';

  @override
  String get themeLoadError =>
      'Impossibile leggere, scaricare o salvare il tema.';

  @override
  String get updateCurrent => 'Attuale';

  @override
  String get updateNew => 'Nuova';

  @override
  String updateCurrentVersionLabel(String version) {
    return 'Versione attuale: $version';
  }

  @override
  String updateNewVersionLabel(String version) {
    return 'Nuova versione: $version';
  }

  @override
  String get updateWhatsNew => 'Novità';

  @override
  String updateDownloadingPercent(int percent) {
    return 'Download $percent%';
  }

  @override
  String get updateManualAndroidHint =>
      'Scarica dalla pagina ufficiale e apri l\'APK in File. Non disinstallare l\'app.';

  @override
  String get updateExportAndroidHint =>
      'Puoi annullare il download. Poi potrai salvare l\'APK e aprirlo da File.';

  @override
  String get updateAutoAndroidHint =>
      'Il download avviene qui. Android chiederà conferma per l\'installazione.';

  @override
  String get updateWindowsHint =>
      'Lo ZIP viene scaricato qui. Poi estrailo e chiudi la versione precedente dalla barra di sistema.';

  @override
  String get updateLater => 'Più tardi';

  @override
  String get updateCancelDownload => 'Annulla download';

  @override
  String get updateDownloadFromWeb => 'Scarica dal web';

  @override
  String get updateAction => 'Aggiorna';

  @override
  String get updateSaveApk => 'Salva APK';

  @override
  String get updateInstallAction => 'Installa aggiornamento';

  @override
  String get updateShowZip => 'Mostra ZIP scaricato';

  @override
  String get updateAvailableTitle => 'Aggiornamento disponibile';

  @override
  String get updatesSection => 'Aggiornamenti';

  @override
  String get updateCheckOnStart => 'Controlla all\'avvio';

  @override
  String get updateCheckOnStartSubtitle => 'All\'apertura di RP Music.';

  @override
  String get updateIncludePreviews => 'Includi versioni di prova';

  @override
  String get updateChecking => 'Verifica in corso…';

  @override
  String get updateCheckNow => 'Cerca aggiornamenti';

  @override
  String get updateViewAction => 'Vedi aggiornamento';

  @override
  String get diagnosticsConsulting => 'Verifica in corso…';

  @override
  String get diagnosticsUnavailable => 'Non disponibile';

  @override
  String get diagnosticsActive => 'attiva';

  @override
  String get diagnosticsPaused => 'in pausa';

  @override
  String get diagnosticsNoneRecorded => 'nessuno registrato';

  @override
  String diagnosticsHeader(String version) {
    return 'RP Music $version · diagnostica multimediale';
  }

  @override
  String diagnosticsPlaybackState(String state) {
    return 'Riproduzione: $state';
  }

  @override
  String diagnosticsAudioLine(String state, int seconds, int queue, int index) {
    return 'Audio: $state; posizione: ${seconds}s; coda: $queue; indice: $index';
  }

  @override
  String diagnosticsLastSystemError(String error) {
    return 'Ultimo errore del servizio: $error';
  }

  @override
  String diagnosticsLastPlaybackError(String error) {
    return 'Ultimo errore audio: $error';
  }

  @override
  String get diagnosticsRecentEvents => 'Eventi recenti (sessione attuale):';

  @override
  String get diagnosticsOperationFailed =>
      'Impossibile completare l\'operazione.';

  @override
  String get diagnosticsCopyText => 'Copia testo';

  @override
  String get diagnosticsTextCopied => 'Testo copiato.';

  @override
  String get diagnosticsExportLog => 'Esporta log';

  @override
  String get diagnosticsExportCancelled => 'Esportazione annullata.';

  @override
  String get diagnosticsLogExported => 'Log esportato.';

  @override
  String get diagnosticsImportLog => 'Importa log';

  @override
  String get diagnosticsImportCancelled => 'Importazione annullata.';

  @override
  String get diagnosticsLogTooLarge => 'Il log supera 256 KB.';

  @override
  String get diagnosticsLogImported =>
      'Log importato per la lettura. Non viene eseguito né inviato a nessun server.';

  @override
  String get mediaToolsCreateEdit => 'Crea un edit';

  @override
  String get mediaToolsQueryFailed =>
      'Impossibile verificare i componenti aggiuntivi.';

  @override
  String get mediaToolsWindowsPending =>
      'L\'editor per Windows è in sospeso. RP Music mantiene la normale riproduzione.';

  @override
  String get mediaToolsInstallHint =>
      'Installa l\'estensione RP Edits per creare video. Si installa separatamente e non modifica la tua musica.';

  @override
  String get mediaToolsEditCopy => 'Modifica una copia di questo brano';

  @override
  String get mediaToolsOpenFailed =>
      'Impossibile aprire l\'editor. Controlla l\'installazione e riprova.';

  @override
  String get themeModeTitle => 'Modalità tema';

  @override
  String get themeModeSystem => 'Segui il sistema';

  @override
  String get themeModeLight => 'Tema chiaro';

  @override
  String get hapticFeedback => 'Feedback aptico';

  @override
  String get hapticFeedbackSubtitle =>
      'Leggera vibrazione quando trascini la barra di navigazione o tocchi i controlli principali.';

  @override
  String get enabledLabel => 'Attivo';

  @override
  String get disabledLabel => 'Disattivato';

  @override
  String get skipSilenceTitle => 'Salta silenzi';

  @override
  String get skipSilenceSubtitle =>
      'Salta i lunghi tratti di silenzio durante la riproduzione.';

  @override
  String get audioFocusSection => 'Cuffie e interruzioni';

  @override
  String get pauseOnDisconnectTitle => 'Metti in pausa alla disconnessione';

  @override
  String get pauseOnDisconnectSubtitle =>
      'Mette automaticamente in pausa la musica se scolleghi cuffie o Bluetooth.';

  @override
  String get audioInterruptionsTitle => 'Alle interruzioni audio';

  @override
  String get audioInterruptionPause => 'Pausa e riprendi';

  @override
  String get audioInterruptionDuck => 'Abbassa volume';

  @override
  String get audioInterruptionIgnore => 'Ignora';

  @override
  String get lyricFontSizeTitle => 'Dimensione testo';

  @override
  String get lyricFontSizeCompact => 'Compatto';

  @override
  String get lyricFontSizeNormal => 'Normale';

  @override
  String get lyricFontSizeLarge => 'Grande';

  @override
  String get keepScreenOnLyricsTitle => 'Mantieni schermo acceso';

  @override
  String get keepScreenOnLyricsSubtitle =>
      'Impedisce allo schermo di spegnersi mentre visualizzi i testi.';

  @override
  String get cacheAndMaintenanceSection => 'Cache e manutenzione';

  @override
  String get storageCacheTitle => 'Cache salvata';

  @override
  String get storageCacheCalculating => 'Calcolo dimensione…';

  @override
  String storageCacheBreakdown(
    String thumbnails,
    String portraits,
    String lyrics,
  ) {
    return 'Miniature: $thumbnails · Ritratti: $portraits · Testi: $lyrics';
  }

  @override
  String get clearCacheAction => 'Svuota cache visiva';

  @override
  String get clearCacheConfirmTitle => 'Svuotare la cache visiva?';

  @override
  String get clearCacheConfirmBody =>
      'Elimina le miniature delle copertine e i ritratti in cache per liberare spazio. Playlist, preferiti, testi e statistiche non vengono rimossi.';

  @override
  String get cacheClearedMessage => 'Cache visiva svuotata.';

  @override
  String get rescanMetadataTitle => 'Riscansiona metadati';

  @override
  String get rescanMetadataSubtitle =>
      'Rilegge titolo, artista, album e copertine della tua libreria.';

  @override
  String get rescanMetadataDone => 'Metadati aggiornati.';

  @override
  String get backupSectionSubtitle =>
      'Statistiche, playlist locali e preferiti';

  @override
  String get playlistsBackupSection => 'Playlist e preferiti';

  @override
  String get exportPlaylistsTitle => 'Esporta playlist e preferiti';

  @override
  String get exportPlaylistsSubtitle =>
      'Salva le tue playlist manuali e i preferiti in un file JSON.';

  @override
  String get restorePlaylistsTitle => 'Ripristina playlist e preferiti';

  @override
  String get restorePlaylistsSubtitle =>
      'Importa e unisce un backup JSON precedente.';

  @override
  String get restorePlaylistsConfirm =>
      'Verranno aggiunti i preferiti e aggiornate le playlist manuali incluse nel file. Le altre playlist locali restano invariate.';

  @override
  String get playlistsBackupSaved => 'Backup delle playlist salvato.';

  @override
  String playlistsBackupRestored(int playlists, int favorites) {
    return 'Ripristinate $playlists playlist e $favorites preferiti.';
  }
}
