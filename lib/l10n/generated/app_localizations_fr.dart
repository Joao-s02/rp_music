// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'RP Music';

  @override
  String get navLibrary => 'Bibliothèque';

  @override
  String get navDailyMix => 'Mix du jour';

  @override
  String get navSettings => 'Paramètres';

  @override
  String get cancel => 'Annuler';

  @override
  String get save => 'Enregistrer';

  @override
  String get apply => 'Appliquer';

  @override
  String get delete => 'Supprimer';

  @override
  String get close => 'Fermer';

  @override
  String get back => 'Retour';

  @override
  String get retry => 'Réessayer';

  @override
  String get understood => 'Compris';

  @override
  String get undo => 'Annuler';

  @override
  String get play => 'Lire';

  @override
  String get pause => 'Pause';

  @override
  String get previous => 'Précédent';

  @override
  String get next => 'Suivant';

  @override
  String get shuffle => 'Aléatoire';

  @override
  String get repeatOff => 'Répétition désactivée';

  @override
  String get repeatOne => 'Répéter le titre';

  @override
  String get repeatAll => 'Tout répéter';

  @override
  String get favorite => 'Favori';

  @override
  String get localAudio => 'Audio local';

  @override
  String get audioFormatFallback => 'Audio';

  @override
  String get chooseSongPrompt => 'Choisissez un titre';

  @override
  String get yourLocalLibrary => 'Votre bibliothèque locale';

  @override
  String get unknownArtist => 'Artiste inconnu';

  @override
  String get noSong => 'Aucun titre';

  @override
  String get libraryViewTitle => 'Vue de la bibliothèque';

  @override
  String get libraryCategorySongs => 'Titres';

  @override
  String get libraryCategoryAlbums => 'Albums';

  @override
  String get libraryCategoryArtists => 'Artistes';

  @override
  String get libraryCategoryFolders => 'Dossiers';

  @override
  String get libraryCategoryFavorites => 'Favoris';

  @override
  String get libraryCategoryPlaylists => 'Listes';

  @override
  String libraryTrackCountStatus(int count) {
    return 'Bibliothèque · $count pistes';
  }

  @override
  String libraryTrackCountScanningStatus(int count, int processed, int total) {
    return 'Bibliothèque · $count pistes · Métadonnées $processed/$total';
  }

  @override
  String get search => 'Rechercher';

  @override
  String get searchSongs => 'Rechercher des titres';

  @override
  String get closeSearch => 'Fermer la recherche';

  @override
  String get searchInYourMusic => 'Rechercher dans votre musique';

  @override
  String get recentSearches => 'Recherches récentes';

  @override
  String get clearHistory => 'Effacer l\'historique';

  @override
  String get searchPrompt =>
      'Recherchez des titres, artistes, albums ou listes';

  @override
  String get seeLess => 'Voir moins';

  @override
  String seeAllCount(int count) {
    return 'Tout voir ($count)';
  }

  @override
  String get noResults => 'Aucun résultat';

  @override
  String get noResultsDot => 'Aucun résultat.';

  @override
  String get songOptionsTooltip => 'Options du titre';

  @override
  String goToAlbumItem(String album) {
    return 'Aller à l\'album · $album';
  }

  @override
  String goToArtistItem(String artist) {
    return 'Aller à l\'artiste · $artist';
  }

  @override
  String get moreOptions => 'Plus d\'options';

  @override
  String get newPlaylist => 'Nouvelle liste';

  @override
  String get libraryOptionsTooltip => 'Options de la bibliothèque';

  @override
  String get chooseFolder => 'Choisir un dossier';

  @override
  String get folderShort => 'Dossier';

  @override
  String get openingYourLibrary => 'Ouverture de la bibliothèque…';

  @override
  String get favoritesEmpty => 'Vos titres favoris apparaîtront ici.';

  @override
  String get emptyTracksFallback =>
      'Aucun titre. Actualisez le dossier ou modifiez la recherche.';

  @override
  String get pullToRefreshLibrary => 'Actualiser la bibliothèque';

  @override
  String get filtering => 'Tri et filtres';

  @override
  String get playNext => 'Lire ensuite';

  @override
  String get addToEndOfQueue => 'Ajouter à la fin de la file';

  @override
  String get refresh => 'Actualiser';

  @override
  String get orderTooltip => 'Trier';

  @override
  String get sortSongs => 'Trier les titres';

  @override
  String get sortPlaylists => 'Trier les listes';

  @override
  String get descending => 'Décroissant';

  @override
  String get ascending => 'Croissant';

  @override
  String get sortByTitle => 'Titre';

  @override
  String get sortByArtist => 'Artiste';

  @override
  String get sortByAlbum => 'Album';

  @override
  String get sortByDuration => 'Durée';

  @override
  String get sortByModified => 'Date de modification';

  @override
  String get sortBySize => 'Taille';

  @override
  String get sortByFilename => 'Nom du fichier';

  @override
  String get sortByName => 'Nom';

  @override
  String get sortBySongCount => 'Nombre de titres';

  @override
  String get rootFolder => 'Dossier racine';

  @override
  String songsCount(int count) {
    return '$count titres';
  }

  @override
  String songsCountWithArtist(int count, String artist) {
    return '$count titres · $artist';
  }

  @override
  String tracksCount(int count) {
    return '$count pistes';
  }

  @override
  String get playAlbum => 'Lire l\'album';

  @override
  String get addAlbumToPlaylist => 'Ajouter l\'album à une liste';

  @override
  String get createNewPlaylist => 'Créer une nouvelle liste';

  @override
  String get albumAddedToPlaylist => 'Album ajouté à la liste';

  @override
  String get addedNext => 'Ajouté ensuite';

  @override
  String get addedToQueue => 'Ajouté à la file';

  @override
  String get removedFromPlaylist => 'Retiré de la liste';

  @override
  String get removeFromThisPlaylist => 'Retirer de cette liste';

  @override
  String get addToFavorites => 'Ajouter aux favoris';

  @override
  String get removeFromFavorites => 'Retirer des favoris';

  @override
  String get addToPlaylist => 'Ajouter à une liste';

  @override
  String get songDetails => 'Détails du titre';

  @override
  String get deleteFromDevice => 'Supprimer de l\'appareil';

  @override
  String get createPlaylistLabel => 'Créer une liste';

  @override
  String get chooseNewPlaylistName =>
      'Choisissez un nouveau nom pour la liste.';

  @override
  String get addAction => 'Ajouter';

  @override
  String get playlistOptionsTooltip => 'Options de la liste';

  @override
  String get changeCover => 'Changer la pochette';

  @override
  String get deletePlaylist => 'Supprimer la liste';

  @override
  String playlistMissingCount(int count) {
    return '$count titres indisponibles dans ce dossier';
  }

  @override
  String get playlistMissingSubtitle =>
      'Ils sont conservés si vous revenez au dossier précédent.';

  @override
  String get removeAction => 'Retirer';

  @override
  String get savedAutomaticPlaylist => 'Liste automatique enregistrée';

  @override
  String get localPlaylistLabel => 'LISTE LOCALE';

  @override
  String playlistDescription(int count, int minutes) {
    return '$count titres · $minutes min';
  }

  @override
  String playlistDescriptionMissing(int count, int minutes, int missing) {
    return '$count titres · $minutes min · $missing indisponibles';
  }

  @override
  String get mixActive => 'Mix actif';

  @override
  String get enableMix => 'Activer le mix';

  @override
  String get playlistEmptyOutsideFolder =>
      'Les titres de cette liste se trouvent hors du dossier actuel.';

  @override
  String get playlistEmptyAddFromLibrary =>
      'Ajoutez des titres depuis le menu de la bibliothèque.';

  @override
  String get createPlaylistEmpty =>
      'Créez une liste pour rassembler votre musique.';

  @override
  String playlistAvailableCount(int count) {
    return '$count disponibles';
  }

  @override
  String playlistAvailableCountMissing(int count, int missing) {
    return '$count disponibles · $missing indisponibles';
  }

  @override
  String deletePlaylistConfirm(String name) {
    return 'Supprimer « $name » ? Les titres resteront sur votre appareil et dans votre bibliothèque.';
  }

  @override
  String get mixSavedSnack => 'Mix enregistré dans Bibliothèque → Listes';

  @override
  String get viewPlaylist => 'Voir la liste';

  @override
  String get deleteFromDeviceTitle => 'Supprimer de l\'appareil ?';

  @override
  String deleteFromDeviceConfirm(String title) {
    return 'Le fichier de « $title » sera supprimé et retiré des favoris et des listes. Cette action est irréversible.';
  }

  @override
  String get deleteFileButton => 'Supprimer le fichier';

  @override
  String get newPlaylistTitle => 'Nouvelle liste';

  @override
  String get nameLabel => 'Nom';

  @override
  String get createAction => 'Créer';

  @override
  String get chooseOwnImage => 'Choisir votre image';

  @override
  String get useAutomaticMosaic => 'Utiliser la mosaïque automatique';

  @override
  String get imageMaxSizeError => 'Choisissez une image de 8 Mo maximum.';

  @override
  String get imageTooManyPixelsError => 'L\'image contient trop de pixels.';

  @override
  String get imageSaveError => 'Impossible d\'enregistrer l\'image.';

  @override
  String get backToAlbums => 'Retour aux albums';

  @override
  String get albumOptionsTooltip => 'Options de l\'album';

  @override
  String get localAlbumLabel => 'ALBUM LOCAL';

  @override
  String get variousArtists => 'Divers artistes';

  @override
  String albumDescriptionKnown(int count, String duration) {
    return '$count titres · $duration connus';
  }

  @override
  String albumTrackCount(int count) {
    return '$count titres';
  }

  @override
  String get currentQueueTab => 'File en cours';

  @override
  String get albumTracksTab => 'Pistes de l\'album';

  @override
  String get albumNoMatchingTracks =>
      'Aucun titre correspondant dans cet album.';

  @override
  String get albumQueueEmpty =>
      'La file est vide. Lancez l\'album pour commencer.';

  @override
  String get noIndexedMusicBadge => '● Aucune musique indexée · 0 piste';

  @override
  String get emptyLibraryTitle => 'Votre bibliothèque est silencieuse';

  @override
  String get emptyLibrarySubtitle =>
      'RP Music lit vos fichiers audio locaux stockés sur votre appareil sans connexion ni compte.';

  @override
  String get openingFolder => 'Ouverture du dossier…';

  @override
  String get scanDevice => 'Analyser l\'appareil';

  @override
  String get subfoldersIncludedNote =>
      'Les sous-dossiers seront également inclus.';

  @override
  String get suggestedQuickPaths => 'ACCÈS RAPIDES SUGGÉRÉS';

  @override
  String get commonFolder => 'Dossier courant';

  @override
  String get sdCard => 'Carte SD';

  @override
  String get chooseIfAvailable => 'Choisir si disponible';

  @override
  String get welcomeTitle1 => 'Votre musique, à votre façon';

  @override
  String get welcomeDesc1 =>
      'Écoutez vos fichiers dans RP Music sans compte ni connexion.';

  @override
  String get welcomeTitle2 => 'Choisissez où trouver la musique';

  @override
  String get welcomeDesc2 =>
      'Sélectionnez un dossier musical ou recherchez les fichiers audio compatibles sur l\'appareil.';

  @override
  String get welcomeTitle3 => 'Contrôles à portée';

  @override
  String get welcomeDesc3 =>
      'Activez les notifications de lecture pour accéder aux commandes depuis Android. Vous pourrez choisir plus tard dans les Paramètres.';

  @override
  String get welcomeTitle4 => 'Lancez la lecture';

  @override
  String get welcomeDesc4 =>
      'Touchez un titre dans la Bibliothèque et ouvrez le lecteur depuis la barre inférieure pour voir la file, les paroles ou régler le son.';

  @override
  String get changeFolder => 'Changer de dossier';

  @override
  String libraryReadyCount(int count) {
    return 'Bibliothèque prête · $count titres';
  }

  @override
  String get notificationsEnabled => 'Notifications activées';

  @override
  String get allowNotifications => 'Autoriser les notifications';

  @override
  String stepOfTotal(int step, int total) {
    return 'Étape $step sur $total';
  }

  @override
  String get openLibrary => 'Ouvrir la bibliothèque';

  @override
  String get chooseLater => 'Choisir plus tard';

  @override
  String get continueAction => 'Continuer';

  @override
  String get openPlayerTooltip => 'Ouvrir le lecteur';

  @override
  String get nowPlayingTitle => 'Lecture en cours';

  @override
  String get minimizePlayerLabel => 'Réduire le lecteur';

  @override
  String get showNavigationTooltip => 'Afficher la navigation';

  @override
  String get audioOutput => 'Sortie audio';

  @override
  String get changeAudioOutputTooltip => 'Changer la sortie audio';

  @override
  String get soundSettings => 'Paramètres audio';

  @override
  String get bluetoothDevices => 'Appareils Bluetooth';

  @override
  String get audioOutputChangeFailed =>
      'Impossible de changer la sortie audio.';

  @override
  String get windowsSoundSettingsHint =>
      'Ouvrez Système > Son pour changer la sortie.';

  @override
  String get lyrics => 'Paroles';

  @override
  String get queue => 'File d\'attente';

  @override
  String get volume => 'Volume';

  @override
  String get mute => 'Couper le son';

  @override
  String get unmute => 'Rétablir le son';

  @override
  String volumePercentSemantic(int percent) {
    return 'Volume à $percent pour cent';
  }

  @override
  String get playerOptionsTooltip => 'Options du lecteur';

  @override
  String get goToAlbum => 'Aller à l\'album';

  @override
  String get equalizer => 'Égaliseur';

  @override
  String get shareSong => 'Partager le titre';

  @override
  String get shareSongFailed => 'Impossible de partager le titre.';

  @override
  String get sleepTimer => 'Minuteur de veille';

  @override
  String sleepTimerRemaining(int minutes) {
    return '$minutes min restantes';
  }

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get cancelTimer => 'Annuler le minuteur';

  @override
  String get timerCancelled => 'Minuteur annulé';

  @override
  String timerPausedInMinutes(int minutes) {
    return 'La musique s\'arrêtera dans $minutes min';
  }

  @override
  String get detailTitle => 'Titre';

  @override
  String get detailArtists => 'Artistes';

  @override
  String get detailAlbum => 'Album';

  @override
  String get detailSource => 'Source';

  @override
  String get detailFormat => 'Format';

  @override
  String get detailDuration => 'Durée';

  @override
  String get detailTrack => 'Piste';

  @override
  String get detailDisc => 'Disque';

  @override
  String get detailSize => 'Taille';

  @override
  String get detailLocation => 'Emplacement';

  @override
  String get closeQueue => 'Fermer la file';

  @override
  String get recentlyPlayed => 'Écoutés récemment';

  @override
  String get editMix => 'Modifier le mix';

  @override
  String get shuffleEnabled => 'Lecture aléatoire activée';

  @override
  String get unlockOrder => 'Déverrouiller l\'ordre';

  @override
  String get lockOrder => 'Verrouiller l\'ordre';

  @override
  String get disableQueueRepeat => 'Désactiver la répétition de la file';

  @override
  String get repeatQueueForever => 'Répéter la file en boucle';

  @override
  String get shuffleQueue => 'Mélanger la file';

  @override
  String get clearPending => 'Vider les suivants';

  @override
  String playingNowArtist(String artist) {
    return 'En cours · $artist';
  }

  @override
  String get upNext => 'À suivre';

  @override
  String get noPendingSongs => 'Aucun titre en attente';

  @override
  String get moveNext => 'Lire ensuite';

  @override
  String get moveUp => 'Monter';

  @override
  String get moveDown => 'Descendre';

  @override
  String get removeFromQueue => 'Retirer de la file';

  @override
  String get songRemovedFromQueue => 'Titre retiré';

  @override
  String get dragToReorder => 'Glisser pour réorganiser';

  @override
  String get removedFromFavorites => 'Retiré des favoris';

  @override
  String get eqBasic => 'Basique';

  @override
  String get eqAdvanced => 'Avancé';

  @override
  String get eqUnavailable =>
      'L\'égaliseur n\'est pas disponible sur cet appareil.';

  @override
  String get eqOpenSongForBands => 'Lancez un titre pour charger les bandes.';

  @override
  String get eqDeviceNoGain =>
      'L\'appareil ne permet pas de régler le gain des bandes.';

  @override
  String get eqPresets => 'Préréglages';

  @override
  String get eqPresetFlat => 'Plat';

  @override
  String get eqPresetBass => 'Basses';

  @override
  String get eqPresetVocals => 'Voix';

  @override
  String get eqPresetTreble => 'Aigus';

  @override
  String get eqBassLevel => 'Niveau des basses';

  @override
  String get eqTrebleLevel => 'Niveau des aigus';

  @override
  String get eqAndroidBandsNote =>
      'La courbe s\'adapte aux bandes de l\'égaliseur Android. Les filtres paramétriques et effets supplémentaires sont indisponibles.';

  @override
  String get eqPreamp => 'Préamplification';

  @override
  String get eqStereoBalance => 'Balance stéréo';

  @override
  String get eqBalanceCenter => 'Centre';

  @override
  String eqBalanceLeft(int percent) {
    return '$percent% g.';
  }

  @override
  String eqBalanceRight(int percent) {
    return '$percent% d.';
  }

  @override
  String get eqPeakLimiter => 'Limiteur de crêtes';

  @override
  String get eqNoDynamics =>
      'Cette version ne prend pas en charge la préamplification, la balance ni le limiteur.';

  @override
  String get eqParametricFilters => 'Filtres paramétriques';

  @override
  String get eqRemoveFilter => 'Retirer le filtre';

  @override
  String get eqAddFilter => 'Ajouter un filtre';

  @override
  String get eqSavedProfiles => 'Profils enregistrés';

  @override
  String eqProfileOptions(String name) {
    return 'Options de $name';
  }

  @override
  String get eqExport => 'Exporter';

  @override
  String get eqSaveProfile => 'Enregistrer le profil';

  @override
  String get eqImportProfile => 'Importer un profil';

  @override
  String get eqProfileName => 'Nom du profil';

  @override
  String get eqProfileTooLarge => 'Le fichier du profil est trop volumineux.';

  @override
  String get eqOperationFailed =>
      'Impossible de terminer l\'opération de l\'égaliseur.';

  @override
  String eqFilterValueRange(double min, double max) {
    return 'Saisissez une valeur entre $min et $max.';
  }

  @override
  String get eqParametricFilter => 'Filtre paramétrique';

  @override
  String get eqFrequencyHz => 'Fréquence (Hz)';

  @override
  String get eqGainDb => 'Gain (dB)';

  @override
  String get eqQFactor => 'Facteur Q · largeur de bande';

  @override
  String get profile => 'Profil';

  @override
  String get profileCardSubtitle => 'Votre profil, statistiques et RP Rewind';

  @override
  String get editProfile => 'Modifier le profil';

  @override
  String get yourProfile => 'Votre profil';

  @override
  String get addPhoto => 'Ajouter une photo';

  @override
  String get changePhoto => 'Changer la photo';

  @override
  String get removePhoto => 'Supprimer la photo';

  @override
  String get usernameLabel => 'Nom d\'utilisateur';

  @override
  String get profileLocalNotice =>
      'Votre profil est enregistré sur cet appareil.';

  @override
  String get saveProfile => 'Enregistrer le profil';

  @override
  String get profileInvalidImage =>
      'Choisissez une image valide jusqu\'à 12 Mo.';

  @override
  String get profileSaveFailed => 'Impossible d\'enregistrer le profil.';

  @override
  String get noListensYet => 'Aucune écoute enregistrée pour le moment.';

  @override
  String get statsWelcome => 'Bienvenue dans vos statistiques';

  @override
  String statsWelcomeUser(String name) {
    return 'Bienvenue dans vos statistiques, $name';
  }

  @override
  String get playbackTimeSection => 'Temps d\'écoute';

  @override
  String get today => 'Aujourd\'hui';

  @override
  String get thisWeek => 'Cette semaine';

  @override
  String get thisMonth => 'Ce mois-ci';

  @override
  String get yourActivitySection => 'Votre activité';

  @override
  String get period => 'Période';

  @override
  String get last7Days => '7 derniers jours';

  @override
  String get last30Days => '30 derniers jours';

  @override
  String get allHistory => 'Tout l\'historique';

  @override
  String listensCount(int count) {
    return '$count écoutes';
  }

  @override
  String differentSongsCount(int count) {
    return '$count titres différents';
  }

  @override
  String get currentStreak => 'Série actuelle';

  @override
  String get longestStreak => 'Plus longue série';

  @override
  String get streakOneDay => '1 jour';

  @override
  String streakManyDays(int days) {
    return '$days jours';
  }

  @override
  String get monthlyActivity => 'Activité mensuelle';

  @override
  String get dailyActivity => 'Activité quotidienne';

  @override
  String get noActivityYet => 'Aucune activité enregistrée pour le moment.';

  @override
  String listensForBucket(String label) {
    return 'Écoutes pour $label';
  }

  @override
  String get top5Songs => 'Top 5 des titres';

  @override
  String get oldListensHistoryNote =>
      'Les écoutes anciennes sans détail quotidien apparaissent dans le classement de Tout l\'historique.';

  @override
  String get noListensRecorded => 'Aucune écoute enregistrée';

  @override
  String get songCountThresholdNote =>
      'Un titre est comptabilisé après plus de 30 secondes d\'écoute.';

  @override
  String get top5Artists => 'Top 5 des artistes';

  @override
  String get noArtistsInPeriod => 'Aucun artiste sur cette période.';

  @override
  String get listeningHabits => 'Habitudes d\'écoute';

  @override
  String get noListeningTimeYet => 'Aucun temps d\'écoute enregistré';

  @override
  String get favoriteDay => 'Jour favori';

  @override
  String get mostIntenseDay => 'Votre jour le plus actif';

  @override
  String get averagePerListeningDay => 'Moyenne par jour d\'écoute';

  @override
  String get weekdayMonShort => 'lun';

  @override
  String get weekdayTueShort => 'mar';

  @override
  String get weekdayWedShort => 'mer';

  @override
  String get weekdayThuShort => 'jeu';

  @override
  String get weekdayFriShort => 'ven';

  @override
  String get weekdaySatShort => 'sam';

  @override
  String get weekdaySunShort => 'dim';

  @override
  String get weekdayMon => 'Lundi';

  @override
  String get weekdayTue => 'Mardi';

  @override
  String get weekdayWed => 'Mercredi';

  @override
  String get weekdayThu => 'Jeudi';

  @override
  String get weekdayFri => 'Vendredi';

  @override
  String get weekdaySat => 'Samedi';

  @override
  String get weekdaySun => 'Dimanche';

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
  String get listeningHistorySection => 'Historique d\'écoute';

  @override
  String get saveBackup => 'Enregistrer une sauvegarde';

  @override
  String get saveBackupSubtitle =>
      'Choisissez où enregistrer le fichier JSON. Vous pouvez aussi l\'envoyer sur Drive.';

  @override
  String get restoreBackup => 'Restaurer une sauvegarde';

  @override
  String get restoreBackupSubtitle =>
      'Sélectionnez un fichier de statistiques RP Music.';

  @override
  String get backupIncompatible =>
      'La sauvegarde est incompatible, endommagée ou dépasse 32 Mo.';

  @override
  String get operationFailedTryAgain =>
      'Impossible de terminer l\'opération. Réessayez.';

  @override
  String get backupExceeds32Mb => 'La sauvegarde dépasse 32 Mo.';

  @override
  String get backupSaved => 'Sauvegarde des statistiques enregistrée.';

  @override
  String get restoreStatsTitle => 'Restaurer les statistiques ?';

  @override
  String get restoreStatsConfirm =>
      'La sauvegarde remplacera l\'historique d\'écoute de cet appareil.';

  @override
  String get restoreAction => 'Restaurer';

  @override
  String get statsRestored => 'Statistiques restaurées.';

  @override
  String get rewindTitle => 'RP Rewind';

  @override
  String get rewindArrivesDec31 => 'Votre Rewind arrive le 31 décembre';

  @override
  String get rewindNotAvailableYet => 'Aucun Rewind disponible pour le moment';

  @override
  String get rewindLocalNote =>
      'Votre récapitulatif est préparé à partir des écoutes enregistrées sur cet appareil.';

  @override
  String yourRewindYear(int year) {
    return 'Votre RP Rewind $year';
  }

  @override
  String rewindYearTitle(int year) {
    return 'RP Rewind $year';
  }

  @override
  String get rewindExportFailed => 'Impossible d\'exporter le Rewind.';

  @override
  String rewindSongsAndArtists(int songs, int artists) {
    return '$songs titres · $artists artistes';
  }

  @override
  String rewindBestStreak(int days) {
    return 'Meilleure série · $days jours';
  }

  @override
  String rewindMostActiveDay(String date) {
    return 'Jour le plus actif · $date';
  }

  @override
  String rewindMostActiveMonth(int month, int year) {
    return 'Mois le plus actif · $month/$year';
  }

  @override
  String rewindTopGenre(String genre) {
    return 'Genre le plus écouté · $genre';
  }

  @override
  String rewindMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String rewindArtistOfYearLabel(String artist) {
    return 'Artiste de l\'année · $artist';
  }

  @override
  String rewindSinceDate(String date, String name) {
    return 'Depuis le $date · $name';
  }

  @override
  String get rewindMyMusicalYear => 'Mon année musicale';

  @override
  String get rewindYourMusicalYear => 'Votre année musicale';

  @override
  String rewindListensSince(String date) {
    return 'Écoutes depuis le $date';
  }

  @override
  String get rewindListeningTime => 'Temps d\'écoute';

  @override
  String rewindMinutesLong(int minutes) {
    return '$minutes minutes';
  }

  @override
  String get rewindYourSongOfYear => 'Votre titre de l\'année';

  @override
  String get rewindYourArtistOfYear => 'Votre artiste de l\'année';

  @override
  String get rewindHowYouListened => 'Votre écoute';

  @override
  String get rewindFormatStory => 'Story';

  @override
  String get rewindFormatSquare => 'Carré';

  @override
  String get rewindFormatPortrait => 'Portrait';

  @override
  String get rewindCoverColor => 'Couleur de pochette';

  @override
  String get rewindSavePng => 'Enregistrer PNG';

  @override
  String get shareAction => 'Partager';

  @override
  String get appearLessInMix => 'Apparaîtra moins dans votre mix';

  @override
  String get dailyMixAddSongs =>
      'Ajoutez des titres à votre bibliothèque pour écouter votre mix du jour.';

  @override
  String get dailyMixUnavailable =>
      'Les titres du mix du jour ne sont plus disponibles dans votre bibliothèque.';

  @override
  String get regenerateMix => 'Régénérer le mix';

  @override
  String get dailyMixFavsOnly => 'Une sélection avec vos favoris.';

  @override
  String get dailyMixSelectionToday =>
      'Une sélection de votre bibliothèque pour aujourd\'hui.';

  @override
  String dailyMixFavsAndArtists(String artists) {
    return 'Vos favoris et la musique de $artists.';
  }

  @override
  String dailyMixTodayWithArtists(String artists) {
    return 'Une sélection pour aujourd\'hui avec $artists.';
  }

  @override
  String todayYourMixIs(String title) {
    return 'Votre mix du jour : $title';
  }

  @override
  String mixSongsAndDescription(int count, String description) {
    return '$count titres · $description';
  }

  @override
  String playTrackTitle(String title) {
    return 'Lire $title';
  }

  @override
  String get playMix => 'Lire le mix';

  @override
  String get playMixShuffle => 'Lire le mix en aléatoire';

  @override
  String get mixPreferences => 'Préférences du mix';

  @override
  String mixResetDislikedPrompt(int count) {
    return 'Vous avez marqué $count titres avec « Pas intéressé ». Les réinclure à fréquence normale ?';
  }

  @override
  String get resetAction => 'Réinitialiser';

  @override
  String get saveAsPlaylist => 'Enregistrer en liste';

  @override
  String get holdSongForRecommendations =>
      'Appuyez longuement sur un titre pour affiner vos recommandations.';

  @override
  String get notInterested => 'Pas intéressé';

  @override
  String get notInterestedSubtitle =>
      'Afficher moins ce titre et renouveler le mix';

  @override
  String get collageStyle => 'Style du collage';

  @override
  String get collageMosaic => 'Mosaïque';

  @override
  String get collageOrbit => 'Orbite';

  @override
  String get collageCutouts => 'Découpes';

  @override
  String get collageFan => 'Éventail';

  @override
  String get monthJanShort => 'janv.';

  @override
  String get monthFebShort => 'févr.';

  @override
  String get monthMarShort => 'mars';

  @override
  String get monthAprShort => 'avr.';

  @override
  String get monthMayShort => 'mai';

  @override
  String get monthJunShort => 'juin';

  @override
  String get monthJulShort => 'juil.';

  @override
  String get monthAugShort => 'août';

  @override
  String get monthSepShort => 'sept.';

  @override
  String get monthOctShort => 'oct.';

  @override
  String get monthNovShort => 'nov.';

  @override
  String get monthDecShort => 'déc.';

  @override
  String get joinAnd => ' et ';

  @override
  String get syncedLyrics => 'Paroles synchronisées';

  @override
  String get lyricPreviewLine1 => 'La ville résonne';

  @override
  String get lyricPreviewLine2 => 'Et je suis le rythme';

  @override
  String get lyricStyleOriginal => 'Original RP';

  @override
  String get lyricStyleKaraoke => 'Karaoké';

  @override
  String get lyricStyleSoftFocus => 'Focus doux';

  @override
  String get lyricStylePulse => 'Pulsation';

  @override
  String get unlockLyrics => 'Déverrouiller les paroles';

  @override
  String get lockLyrics => 'Verrouiller les paroles';

  @override
  String get followSong => 'Suivre le titre';

  @override
  String get openStage => 'Plein écran';

  @override
  String get importLrcOrTxt => 'Importer LRC ou TXT';

  @override
  String get exitStage => 'Quitter la scène';

  @override
  String get tapBackdropToHideControls =>
      'Touchez le fond pour masquer les contrôles';

  @override
  String get lyricsReadFailed => 'Impossible de lire les paroles enregistrées.';

  @override
  String get lyricsFileTooLargeOrUnreadable =>
      'Le fichier dépasse 256 Ko ou est illisible.';

  @override
  String get lyricsFileTooLarge => 'Le fichier dépasse 256 Ko.';

  @override
  String get lyricsFileEmpty => 'Le fichier est vide.';

  @override
  String get lyricsImportFailed => 'Impossible d\'importer les paroles.';

  @override
  String get importLyricsPrompt => 'Importez des paroles au format LRC ou TXT.';

  @override
  String get searchingLyrics => 'Recherche des paroles…';

  @override
  String get noLyricsAvailable => 'Aucune parole disponible.';

  @override
  String get importLyrics => 'Importer des paroles';

  @override
  String get lyricsNoSyncTimes =>
      'Cette copie n\'inclut pas de synchronisation.';

  @override
  String get mixVolume => 'Volume';

  @override
  String get mixEqualizer => 'Égaliseur';

  @override
  String get mixEffects => 'Effets';

  @override
  String get mixPosition => 'Position';

  @override
  String get mixCustom => 'Personnalisé';

  @override
  String get mixFade => 'Fondu';

  @override
  String get mixPresetWave => 'Onde';

  @override
  String get mixPresetCut => 'Coupe';

  @override
  String get mixPresetRhythmicCut => 'Coupe rythmique';

  @override
  String get mixVolUniform => 'Uniforme';

  @override
  String get mixVolSmooth => 'Doux';

  @override
  String get mixVolLateIn => 'Entrée tardive';

  @override
  String get mixVolQuickOut => 'Sortie rapide';

  @override
  String get mixEqFlat => 'Plat';

  @override
  String get mixEqReduceBass => 'Réduire les basses';

  @override
  String get mixEqBoostMids => 'Accentuer les médiums';

  @override
  String get mixEqSoftenTreble => 'Adoucir les aigus';

  @override
  String get mixFxNone => 'Aucun effet';

  @override
  String get mixFxSoftLowPass => 'Passe-bas doux';

  @override
  String get mixFxStrongLowPass => 'Passe-bas fort';

  @override
  String get mixFxSoftHighPass => 'Passe-haut doux';

  @override
  String get mixFxStrongHighPass => 'Passe-haut fort';

  @override
  String get mixPreviewInterrupted => 'L\'aperçu a été interrompu.';

  @override
  String get mixTransitionPlayFailed => 'Impossible de lire cette transition.';

  @override
  String get mixReadingAudio => 'Lecture de l\'audio…';

  @override
  String get mixWaveUnavailable => 'Forme d\'onde indisponible';

  @override
  String get mixEntry => 'Entrée';

  @override
  String get mixExit => 'Sortie';

  @override
  String mixStep(String lane, int step) {
    return '$lane · Pas $step';
  }

  @override
  String get mixSilence => 'Silence';

  @override
  String get mixCrossfadeStart => 'Début du fondu';

  @override
  String get mixStopPreview => 'Arrêter l\'aperçu';

  @override
  String get mixLoopPreview => 'Écouter en boucle';

  @override
  String get mixSave => 'Enregistrer le mix';

  @override
  String get mixPrevTransition => 'Transition précédente';

  @override
  String get mixNextTransition => 'Transition suivante';

  @override
  String mixTransitionCounter(int current, int total) {
    return 'Transition $current sur $total';
  }

  @override
  String get mixNeedsDurations =>
      'La durée des deux titres est requise pour modifier cette transition.';

  @override
  String mixBarsCount(int count) {
    return '$count mes.';
  }

  @override
  String mixDurationSeconds(int seconds) {
    return 'Durée · $seconds s';
  }

  @override
  String get mixFullTransition => 'Transition complète';

  @override
  String get mixVolPresetsBoth => 'Préréglages de volume · deux pistes';

  @override
  String get mixVolBySteps => 'Volume par pas';

  @override
  String get mixLinear => 'Linéaire';

  @override
  String get mixEqualPower => 'Puissance constante';

  @override
  String get mixInCurve => 'Courbe d\'entrée';

  @override
  String get mixOutCurve => 'Courbe de sortie';

  @override
  String get mixEqPresets => 'Préréglages d\'égaliseur';

  @override
  String get mixMids => 'Médiums';

  @override
  String get mixEffectsPresets => 'Préréglages d\'effets';

  @override
  String get mixNoFilter => 'Sans filtre';

  @override
  String mixLowPassPercent(int percent) {
    return 'Passe-bas · $percent%';
  }

  @override
  String mixHighPassPercent(int percent) {
    return 'Passe-haut · $percent%';
  }

  @override
  String get mixUseAuto => 'Mode automatique';

  @override
  String get mixMajor => 'majeur';

  @override
  String get mixMinor => 'mineur';

  @override
  String get noteC => 'Do';

  @override
  String get noteCSharp => 'Do♯';

  @override
  String get noteD => 'Ré';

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
  String get searchInSettings => 'Rechercher dans les paramètres';

  @override
  String get clearSearch => 'Effacer la recherche';

  @override
  String get noSettingsFound => 'Aucun paramètre trouvé';

  @override
  String get preferencesSection => 'Préférences';

  @override
  String get appearance => 'Apparence';

  @override
  String get appearanceSubtitle => 'Thèmes, mode sombre et vue des listes';

  @override
  String get playback => 'Lecture';

  @override
  String get playbackSubtitle => 'Répétition, fondu et normalisation';

  @override
  String get library => 'Bibliothèque';

  @override
  String get librarySettingsSubtitle => 'Dossier musical et autorisations';

  @override
  String get language => 'Langue';

  @override
  String get languageSystem => 'Langue du système';

  @override
  String get statsBackup => 'Sauvegarde des statistiques';

  @override
  String get statsBackupSubtitle =>
      'Enregistrer ou restaurer votre historique d\'écoute';

  @override
  String get supportProjectSection => 'Soutenir le projet';

  @override
  String get starOnGitHub => 'Mettre une étoile sur GitHub';

  @override
  String get starOnGitHubSubtitle =>
      'Vous aimez RP Music ? Soutenez le projet avec une étoile.';

  @override
  String get systemSection => 'Système';

  @override
  String get backgroundPlayback => 'Lecture en arrière-plan';

  @override
  String get systemControlsSubtitle => 'Contrôles système';

  @override
  String get homeScreen => 'Écran d\'accueil';

  @override
  String get playbackWidgetSubtitle => 'Widget de lecture';

  @override
  String get informationSection => 'Informations';

  @override
  String get aboutRpMusic => 'À propos de RP Music';

  @override
  String get appVersionSubtitle => 'Version de l\'application';

  @override
  String get versionAndUpdatesSubtitle => 'Version et mises à jour';

  @override
  String get customizationSection => 'Personnalisation';

  @override
  String get themes => 'Thèmes';

  @override
  String get liquidGlassBackground => 'Arrière-plan Liquid Glass';

  @override
  String get blurredCover => 'Pochette floutée';

  @override
  String get coverColorsOption => 'Couleurs de la pochette';

  @override
  String get playlistViewSetting => 'Affichage des listes';

  @override
  String get playlistViewList => 'Liste';

  @override
  String get playlistViewCards => 'Cartes';

  @override
  String get darkTheme => 'Thème sombre';

  @override
  String get amoledBlack => 'Noir AMOLED';

  @override
  String get amoledBlackSubtitle =>
      'Utiliser un fond noir pur avec le thème sombre.';

  @override
  String get appColor => 'Couleur de l\'application';

  @override
  String get accentOriginal => 'Original';

  @override
  String get accentSlateBlue => 'Bleu ardoise';

  @override
  String get accentSageGreen => 'Vert sauge';

  @override
  String get accentMauve => 'Mauve';

  @override
  String get accentClayRose => 'Rose argile';

  @override
  String get accentSand => 'Sable';

  @override
  String get coverColorsSetting => 'Couleurs de la pochette';

  @override
  String get coverColorsSubtitle =>
      'Adapte la couleur de l\'app au titre en cours.';

  @override
  String get fluidAnimations => 'Animations fluides';

  @override
  String get fluidAnimationsSubtitle =>
      'Adoucit la navigation et les changements de titre dans le lecteur.';

  @override
  String get mixCollageSection => 'Collage du mix';

  @override
  String get rotateCollageDaily => 'Changer le style chaque jour';

  @override
  String get artistImagesSection => 'Images d\'artistes';

  @override
  String get artistPhotos => 'Photos d\'artistes';

  @override
  String get artistPhotosSubtitle =>
      'Une fois activé, le nom et un titre sont consultés sur Deezer ; Wikimedia sert de secours par nom. Les photos sont stockées sur cet appareil.';

  @override
  String get interfaceSize => 'Taille de l\'interface';

  @override
  String get resetSizeTooltip => 'Réinitialiser la taille';

  @override
  String get appIcon => 'Icône de l\'application';

  @override
  String currentIcon(String name) {
    return 'Icône actuelle : $name';
  }

  @override
  String get appIconChangeFailed => 'Impossible de changer l\'icône.';

  @override
  String get appIconAuto => 'Automatique';

  @override
  String get appIconOriginal => 'Original';

  @override
  String get appIconChristmas => 'Noël';

  @override
  String get appIconMonochrome => 'Monochrome';

  @override
  String get queueSection => 'File d\'attente';

  @override
  String get repeat => 'Répétition';

  @override
  String get repeatSettingOff => 'Désactivée';

  @override
  String get repeatSettingAll => 'Toute la file';

  @override
  String get repeatSettingOne => 'Un titre';

  @override
  String get transitionsSection => 'Transitions';

  @override
  String get gaplessPlayback => 'Lecture sans blancs';

  @override
  String get gaplessSubtitle => 'S\'applique aux transitions sans fondu.';

  @override
  String get localMixer => 'Mixeur local';

  @override
  String get localMixerSubtitle =>
      'Aligne l\'entrée sur le tempo du titre précédent lorsque leurs rythmes sont compatibles.';

  @override
  String get crossfadeSongs => 'Fondu enchaîné';

  @override
  String get crossfadeSubtitle =>
      'Enchaîne les pistes en fondu lors du passage automatique.';

  @override
  String get manualCrossfade => 'Fondu au changement manuel';

  @override
  String get manualCrossfadeSubtitle =>
      'S\'applique lors d\'un saut ou du choix d\'un autre titre pendant la lecture.';

  @override
  String durationSecondsLabel(int seconds) {
    return 'Durée : $seconds s';
  }

  @override
  String secondsShortValue(int seconds) {
    return '$seconds s';
  }

  @override
  String get volumeSection => 'Volume';

  @override
  String get replayGainTitle => 'Normalisation du volume (ReplayGain)';

  @override
  String get replayGainOff => 'Désactivée';

  @override
  String get replayGainTrack => 'Par piste';

  @override
  String get replayGainAlbum => 'Par album';

  @override
  String get systemTraySection => 'Zone de notification';

  @override
  String get closeToTrayTitle => 'Continuer la lecture à la fermeture';

  @override
  String get closeToTraySubtitle =>
      'Pour quitter RP Music complètement, choisissez Quitter dans la barre système.';

  @override
  String get notificationsSection => 'Notifications';

  @override
  String get playbackControls => 'Contrôles de lecture';

  @override
  String get permissionGranted => 'Autorisation accordée';

  @override
  String get permissionDisabled => 'Autorisation désactivée';

  @override
  String get permissionUnchecked => 'Statut de l\'autorisation non vérifié';

  @override
  String get requestPermission => 'Demander l\'autorisation';

  @override
  String get openNotificationSettings =>
      'Ouvrir les paramètres de notification';

  @override
  String get batteryAndDiagnostics => 'Batterie et diagnostic';

  @override
  String get batteryRestrictions => 'Restrictions de batterie';

  @override
  String get batteryRestrictionsSubtitle =>
      'Vérifiez si Android limite l\'application en arrière-plan.';

  @override
  String get mediaDiagnostics => 'Diagnostic multimédia';

  @override
  String get mediaDiagnosticsSubtitle =>
      'Consultez l\'état de l\'audio et du service.';

  @override
  String get playbackWidgetSection => 'Widget de lecture';

  @override
  String get homeScreenControls => 'Contrôles sur l\'écran d\'accueil';

  @override
  String get homeScreenControlsSubtitle =>
      'Pochette, pause et changement de titre sans ouvrir RP Music.';

  @override
  String get addWidget => 'Ajouter le widget';

  @override
  String get addWidgetManualHint =>
      'Appuyez longuement sur l\'écran d\'accueil → Widgets → RP Music.';

  @override
  String get allowDeleteTitle => 'Autoriser la suppression de fichiers ?';

  @override
  String get allowDeleteDesc =>
      'Android vous demandera de sélectionner le même dossier musical pour accorder l\'accès en écriture. Vous pourrez toujours écouter si vous annulez.';

  @override
  String get storageSection => 'Stockage';

  @override
  String get librarySource => 'Source de la bibliothèque';

  @override
  String get wholeDevice => 'Tout l\'appareil';

  @override
  String get musicFolder => 'Dossier musical';

  @override
  String get includesSubfolders => 'Inclut les sous-dossiers.';

  @override
  String get androidIndexedAudio =>
      'Audio indexé par Android. Autorisation de lecture requise.';

  @override
  String get scanDrivesAudio =>
      'Recherche des fichiers audio sur les lecteurs disponibles.';

  @override
  String get notSelected => 'Non sélectionné';

  @override
  String get scanFiltersSection => 'Filtres d\'analyse';

  @override
  String get minimumDuration => 'Durée minimale';

  @override
  String get noMinimum => 'Aucun minimum';

  @override
  String secondsCount(int seconds) {
    return '$seconds secondes';
  }

  @override
  String get oneMinute => '1 minute';

  @override
  String get twoMinutes => '2 minutes';

  @override
  String get excludeFolder => 'Exclure un dossier';

  @override
  String get excludeFolderSubtitle => 'Les sous-dossiers sont aussi exclus.';

  @override
  String get removeExclusion => 'Retirer l\'exclusion';

  @override
  String get filePermissionsSection => 'Autorisations de fichiers';

  @override
  String get allowDeletingFiles => 'Autoriser la suppression de fichiers';

  @override
  String get chooseMusicFolderFirst =>
      'Choisissez d\'abord un dossier musical.';

  @override
  String get folderWriteGranted => 'Autorisation accordée pour ce dossier.';

  @override
  String get permissionCheckFailed => 'Impossible de vérifier l\'autorisation.';

  @override
  String get checkingPermission => 'Vérification de l\'autorisation…';

  @override
  String get permissionNotGranted => 'Autorisation non accordée.';

  @override
  String get aboutGithubLinkFailed => 'Impossible d\'ouvrir le lien GitHub.';

  @override
  String aboutVersionBeta(String version) {
    return 'Version $version · Bêta';
  }

  @override
  String get aboutDevelopment => 'Développement';

  @override
  String get aboutCreatorDeveloper => 'Créateur et développeur';

  @override
  String get aboutAndroidTester => 'Testeur Android';

  @override
  String get aboutLinks => 'Liens';

  @override
  String get aboutSourceCode => 'Code source';

  @override
  String get aboutReportIssue => 'Signaler un problème';

  @override
  String get aboutLicenses => 'Licences';

  @override
  String get aboutLicenseAndNotices => 'Licence et mentions';

  @override
  String get aboutLicenseSubtitle => 'GPL-3.0-or-later et mentions tierces';

  @override
  String get aboutDocuments => 'Documents';

  @override
  String get aboutRpMusicLicense => 'Licence de RP Music';

  @override
  String get aboutThirdPartyNotices => 'Mentions tierces';

  @override
  String get aboutAndroidComponents => 'Composants Android';

  @override
  String get aboutWindowsAudio => 'Audio Windows';

  @override
  String get aboutLibrariesAndResources => 'Bibliothèques et ressources';

  @override
  String get aboutLicensesByComponent => 'Licences par composant';

  @override
  String get themeBuiltInSection => 'Inclus dans RP Music';

  @override
  String get themeDownloadedSection => 'Téléchargés';

  @override
  String get themeImport => 'Importer un thème';

  @override
  String get themeRemoveTooltip => 'Supprimer le thème';

  @override
  String get themeCatalogSection => 'Catalogue';

  @override
  String get themeAvailable => 'Thèmes disponibles';

  @override
  String get themeRefreshCatalog => 'Actualiser le catalogue';

  @override
  String get themeCatalogError => 'Impossible d\'ouvrir le catalogue';

  @override
  String get themeUpdateAvailable => 'Mise à jour disponible';

  @override
  String get themeInstalled => 'Installé';

  @override
  String get themeUpdateAction => 'Mettre à jour';

  @override
  String get themeDownloadAction => 'Télécharger';

  @override
  String get themeLoadError =>
      'Impossible de lire, télécharger ou enregistrer le thème.';

  @override
  String get updateCurrent => 'Actuelle';

  @override
  String get updateNew => 'Nouvelle';

  @override
  String updateCurrentVersionLabel(String version) {
    return 'Version actuelle : $version';
  }

  @override
  String updateNewVersionLabel(String version) {
    return 'Nouvelle version : $version';
  }

  @override
  String get updateWhatsNew => 'Nouveautés';

  @override
  String updateDownloadingPercent(int percent) {
    return 'Téléchargement $percent %';
  }

  @override
  String get updateManualAndroidHint =>
      'Téléchargez depuis la page officielle et ouvrez l\'APK dans Fichiers. Ne désinstallez pas l\'application.';

  @override
  String get updateExportAndroidHint =>
      'Vous pouvez annuler le téléchargement. Vous pourrez ensuite enregistrer l\'APK et l\'ouvrir depuis Fichiers.';

  @override
  String get updateAutoAndroidHint =>
      'Le téléchargement se fait ici. Android vous demandera de confirmer l\'installation.';

  @override
  String get updateWindowsHint =>
      'Le ZIP se télécharge ici. Extrayez-le ensuite et fermez l\'ancienne version depuis la barre système.';

  @override
  String get updateLater => 'Plus tard';

  @override
  String get updateCancelDownload => 'Annuler le téléchargement';

  @override
  String get updateDownloadFromWeb => 'Télécharger sur le web';

  @override
  String get updateAction => 'Mettre à jour';

  @override
  String get updateSaveApk => 'Enregistrer l\'APK';

  @override
  String get updateInstallAction => 'Installer la mise à jour';

  @override
  String get updateShowZip => 'Afficher le ZIP téléchargé';

  @override
  String get updateAvailableTitle => 'Mise à jour disponible';

  @override
  String get updatesSection => 'Mises à jour';

  @override
  String get updateCheckOnStart => 'Vérifier au démarrage';

  @override
  String get updateCheckOnStartSubtitle => 'À l\'ouverture de RP Music.';

  @override
  String get updateIncludePreviews => 'Inclure les versions bêta';

  @override
  String get updateChecking => 'Vérification…';

  @override
  String get updateCheckNow => 'Rechercher des mises à jour';

  @override
  String get updateViewAction => 'Voir la mise à jour';

  @override
  String get diagnosticsConsulting => 'Vérification…';

  @override
  String get diagnosticsUnavailable => 'Indisponible';

  @override
  String get diagnosticsActive => 'active';

  @override
  String get diagnosticsPaused => 'en pause';

  @override
  String get diagnosticsNoneRecorded => 'aucune enregistrée';

  @override
  String diagnosticsHeader(String version) {
    return 'RP Music $version · diagnostic multimédia';
  }

  @override
  String diagnosticsPlaybackState(String state) {
    return 'Lecture : $state';
  }

  @override
  String diagnosticsAudioLine(String state, int seconds, int queue, int index) {
    return 'Audio : $state ; position : ${seconds}s ; file : $queue ; index : $index';
  }

  @override
  String diagnosticsLastSystemError(String error) {
    return 'Dernière erreur du service : $error';
  }

  @override
  String diagnosticsLastPlaybackError(String error) {
    return 'Dernière erreur audio : $error';
  }

  @override
  String get diagnosticsRecentEvents =>
      'Événements récents (session en cours) :';

  @override
  String get diagnosticsOperationFailed =>
      'Impossible de terminer l\'opération.';

  @override
  String get diagnosticsCopyText => 'Copier le texte';

  @override
  String get diagnosticsTextCopied => 'Texte copié.';

  @override
  String get diagnosticsExportLog => 'Exporter le journal';

  @override
  String get diagnosticsExportCancelled => 'Exportation annulée.';

  @override
  String get diagnosticsLogExported => 'Journal exporté.';

  @override
  String get diagnosticsImportLog => 'Importer un journal';

  @override
  String get diagnosticsImportCancelled => 'Importation annulée.';

  @override
  String get diagnosticsLogTooLarge => 'Le journal dépasse 256 Ko.';

  @override
  String get diagnosticsLogImported =>
      'Journal importé pour lecture. Il n\'est ni exécuté ni envoyé à un serveur.';

  @override
  String get mediaToolsCreateEdit => 'Créer un montage';

  @override
  String get mediaToolsQueryFailed => 'Impossible de consulter les extensions.';

  @override
  String get mediaToolsWindowsPending =>
      'L\'éditeur Windows est en attente. RP Music conserve la lecture habituelle.';

  @override
  String get mediaToolsInstallHint =>
      'Installez l\'extension RP Edits pour créer des vidéos. Elle s\'installe séparément sans modifier votre musique.';

  @override
  String get mediaToolsEditCopy => 'Modifier une copie de ce titre';

  @override
  String get mediaToolsOpenFailed =>
      'Impossible d\'ouvrir l\'éditeur. Vérifiez son installation et réessayez.';

  @override
  String get themeModeTitle => 'Mode du thème';

  @override
  String get themeModeSystem => 'Suivre le système';

  @override
  String get themeModeLight => 'Thème clair';

  @override
  String get hapticFeedback => 'Retour haptique';

  @override
  String get hapticFeedbackSubtitle =>
      'Légère vibration lors du glissement de la barre ou de l\'appui sur les commandes principales.';

  @override
  String get enabledLabel => 'Activé';

  @override
  String get disabledLabel => 'Désactivé';

  @override
  String get skipSilenceTitle => 'Ignorer les silences';

  @override
  String get skipSilenceSubtitle =>
      'Passe les longs passages silencieux pendant la lecture.';

  @override
  String get audioFocusSection => 'Écouteurs et interruptions';

  @override
  String get pauseOnDisconnectTitle => 'Mettre en pause si débranché';

  @override
  String get pauseOnDisconnectSubtitle =>
      'Met automatiquement la musique en pause si vous déconnectez un casque ou Bluetooth.';

  @override
  String get audioInterruptionsTitle => 'Lors des interruptions audio';

  @override
  String get audioInterruptionPause => 'Pause et reprise';

  @override
  String get audioInterruptionDuck => 'Baisser le volume';

  @override
  String get audioInterruptionIgnore => 'Ignorer';

  @override
  String get lyricFontSizeTitle => 'Taille des paroles';

  @override
  String get lyricFontSizeCompact => 'Compacte';

  @override
  String get lyricFontSizeNormal => 'Normale';

  @override
  String get lyricFontSizeLarge => 'Grande';

  @override
  String get keepScreenOnLyricsTitle => 'Garder l\'écran allumé';

  @override
  String get keepScreenOnLyricsSubtitle =>
      'Empêche l\'écran de s\'éteindre pendant l\'affichage des paroles.';

  @override
  String get cacheAndMaintenanceSection => 'Cache et maintenance';

  @override
  String get storageCacheTitle => 'Cache stocké';

  @override
  String get storageCacheCalculating => 'Calcul de la taille…';

  @override
  String storageCacheBreakdown(
    String thumbnails,
    String portraits,
    String lyrics,
  ) {
    return 'Miniatures : $thumbnails · Portraits : $portraits · Paroles : $lyrics';
  }

  @override
  String get clearCacheAction => 'Vider le cache visuel';

  @override
  String get clearCacheConfirmTitle => 'Vider le cache visuel ?';

  @override
  String get clearCacheConfirmBody =>
      'Supprime les miniatures de pochettes et portraits en cache pour libérer de l\'espace. Vos playlists, favoris, paroles et statistiques sont conservés.';

  @override
  String get cacheClearedMessage => 'Cache visuel vidé.';

  @override
  String get rescanMetadataTitle => 'Réanalyser les métadonnées';

  @override
  String get rescanMetadataSubtitle =>
      'Relit le titre, l\'artiste, l\'album et les pochettes de votre bibliothèque.';

  @override
  String get rescanMetadataDone => 'Métadonnées mises à jour.';

  @override
  String get backupSectionSubtitle =>
      'Statistiques, playlists locales et favoris';

  @override
  String get playlistsBackupSection => 'Playlists et favoris';

  @override
  String get exportPlaylistsTitle => 'Exporter playlists et favoris';

  @override
  String get exportPlaylistsSubtitle =>
      'Enregistre vos playlists manuelles et favoris dans un fichier JSON.';

  @override
  String get restorePlaylistsTitle => 'Restaurer playlists et favoris';

  @override
  String get restorePlaylistsSubtitle =>
      'Importe et fusionne une sauvegarde JSON précédente.';

  @override
  String get restorePlaylistsConfirm =>
      'Les favoris seront ajoutés et les playlists manuelles du fichier seront mises à jour. Vos autres playlists locales sont conservées.';

  @override
  String get playlistsBackupSaved => 'Sauvegarde des playlists enregistrée.';

  @override
  String playlistsBackupRestored(int playlists, int favorites) {
    return '$playlists playlists et $favorites favoris restaurés.';
  }
}
