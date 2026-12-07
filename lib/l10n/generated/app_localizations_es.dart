// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'RP Music';

  @override
  String get navLibrary => 'Biblioteca';

  @override
  String get navDailyMix => 'Mix diario';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Guardar';

  @override
  String get apply => 'Aplicar';

  @override
  String get delete => 'Eliminar';

  @override
  String get close => 'Cerrar';

  @override
  String get back => 'Atrás';

  @override
  String get retry => 'Reintentar';

  @override
  String get understood => 'Entendido';

  @override
  String get undo => 'Deshacer';

  @override
  String get play => 'Reproducir';

  @override
  String get pause => 'Pausar';

  @override
  String get previous => 'Anterior';

  @override
  String get next => 'Siguiente';

  @override
  String get shuffle => 'Aleatorio';

  @override
  String get repeatOff => 'Repetición desactivada';

  @override
  String get repeatOne => 'Repetir canción';

  @override
  String get repeatAll => 'Repetir todo';

  @override
  String get favorite => 'Favorito';

  @override
  String get localAudio => 'Audio local';

  @override
  String get audioFormatFallback => 'Audio';

  @override
  String get chooseSongPrompt => 'Elige una canción';

  @override
  String get yourLocalLibrary => 'Tu biblioteca local';

  @override
  String get unknownArtist => 'Artista desconocido';

  @override
  String get noSong => 'Sin canción';

  @override
  String get libraryViewTitle => 'Vista de biblioteca';

  @override
  String get libraryCategorySongs => 'Canciones';

  @override
  String get libraryCategoryAlbums => 'Álbumes';

  @override
  String get libraryCategoryArtists => 'Artistas';

  @override
  String get libraryCategoryFolders => 'Carpetas';

  @override
  String get libraryCategoryFavorites => 'Favoritos';

  @override
  String get libraryCategoryPlaylists => 'Listas';

  @override
  String libraryTrackCountStatus(int count) {
    return 'Biblioteca · $count pistas';
  }

  @override
  String libraryTrackCountScanningStatus(int count, int processed, int total) {
    return 'Biblioteca · $count pistas · Metadatos $processed/$total';
  }

  @override
  String get search => 'Buscar';

  @override
  String get searchSongs => 'Buscar canciones';

  @override
  String get closeSearch => 'Cerrar búsqueda';

  @override
  String get searchInYourMusic => 'Buscar en tu música';

  @override
  String get recentSearches => 'Búsquedas recientes';

  @override
  String get clearHistory => 'Borrar historial';

  @override
  String get searchPrompt => 'Busca canciones, artistas, álbumes o listas';

  @override
  String get seeLess => 'Ver menos';

  @override
  String seeAllCount(int count) {
    return 'Ver todo ($count)';
  }

  @override
  String get noResults => 'No hay resultados';

  @override
  String get noResultsDot => 'No hay resultados.';

  @override
  String get songOptionsTooltip => 'Opciones de la canción';

  @override
  String goToAlbumItem(String album) {
    return 'Ir al álbum · $album';
  }

  @override
  String goToArtistItem(String artist) {
    return 'Ir al artista · $artist';
  }

  @override
  String get moreOptions => 'Más opciones';

  @override
  String get newPlaylist => 'Nueva lista';

  @override
  String get libraryOptionsTooltip => 'Opciones de biblioteca';

  @override
  String get chooseFolder => 'Elegir carpeta';

  @override
  String get folderShort => 'Carpeta';

  @override
  String get openingYourLibrary => 'Abriendo tu biblioteca…';

  @override
  String get favoritesEmpty => 'Tus canciones favoritas aparecerán aquí.';

  @override
  String get emptyTracksFallback =>
      'No hay canciones. Actualiza la carpeta o cambia tu búsqueda.';

  @override
  String get pullToRefreshLibrary => 'Actualizar biblioteca';

  @override
  String get filtering => 'Filtrado';

  @override
  String get playNext => 'Reproducir a continuación';

  @override
  String get addToEndOfQueue => 'Añadir al final de la cola';

  @override
  String get refresh => 'Actualizar';

  @override
  String get orderTooltip => 'Ordenar';

  @override
  String get sortSongs => 'Ordenar canciones';

  @override
  String get sortPlaylists => 'Ordenar listas';

  @override
  String get descending => 'Descendente';

  @override
  String get ascending => 'Ascendente';

  @override
  String get sortByTitle => 'Título';

  @override
  String get sortByArtist => 'Artista';

  @override
  String get sortByAlbum => 'Álbum';

  @override
  String get sortByDuration => 'Duración';

  @override
  String get sortByModified => 'Fecha de modificación';

  @override
  String get sortBySize => 'Tamaño';

  @override
  String get sortByFilename => 'Nombre del archivo';

  @override
  String get sortByName => 'Nombre';

  @override
  String get sortBySongCount => 'Cantidad de canciones';

  @override
  String get rootFolder => 'Carpeta raíz';

  @override
  String songsCount(int count) {
    return '$count canciones';
  }

  @override
  String songsCountWithArtist(int count, String artist) {
    return '$count canciones · $artist';
  }

  @override
  String tracksCount(int count) {
    return '$count pistas';
  }

  @override
  String get playAlbum => 'Reproducir álbum';

  @override
  String get addAlbumToPlaylist => 'Añadir álbum a una lista';

  @override
  String get createNewPlaylist => 'Crear nueva lista';

  @override
  String get albumAddedToPlaylist => 'Álbum añadido a la lista';

  @override
  String get addedNext => 'Añadido a continuación';

  @override
  String get addedToQueue => 'Añadido a la cola';

  @override
  String get removedFromPlaylist => 'Quitada de la lista';

  @override
  String get removeFromThisPlaylist => 'Quitar de esta lista';

  @override
  String get addToFavorites => 'Añadir a favoritos';

  @override
  String get removeFromFavorites => 'Quitar de favoritos';

  @override
  String get addToPlaylist => 'Añadir a una lista';

  @override
  String get songDetails => 'Detalles de la canción';

  @override
  String get deleteFromDevice => 'Eliminar del dispositivo';

  @override
  String get createPlaylistLabel => 'Crear lista';

  @override
  String get chooseNewPlaylistName => 'Elige un nombre nuevo para la lista.';

  @override
  String get addAction => 'Añadir';

  @override
  String get playlistOptionsTooltip => 'Opciones de la lista';

  @override
  String get changeCover => 'Cambiar carátula';

  @override
  String get deletePlaylist => 'Eliminar lista';

  @override
  String playlistMissingCount(int count) {
    return '$count canciones no disponibles en esta carpeta';
  }

  @override
  String get playlistMissingSubtitle =>
      'Se conservan por si vuelves a la carpeta anterior.';

  @override
  String get removeAction => 'Quitar';

  @override
  String get savedAutomaticPlaylist => 'Lista automática guardada';

  @override
  String get localPlaylistLabel => 'LISTA LOCAL';

  @override
  String playlistDescription(int count, int minutes) {
    return '$count canciones · $minutes min';
  }

  @override
  String playlistDescriptionMissing(int count, int minutes, int missing) {
    return '$count canciones · $minutes min · $missing no disponibles';
  }

  @override
  String get mixActive => 'Mix activo';

  @override
  String get enableMix => 'Activar mix';

  @override
  String get playlistEmptyOutsideFolder =>
      'Las canciones de esta lista están fuera de la carpeta actual.';

  @override
  String get playlistEmptyAddFromLibrary =>
      'Añade canciones desde el menú de la biblioteca.';

  @override
  String get createPlaylistEmpty => 'Crea una lista para reunir tu música.';

  @override
  String playlistAvailableCount(int count) {
    return '$count disponibles';
  }

  @override
  String playlistAvailableCountMissing(int count, int missing) {
    return '$count disponibles · $missing no disponibles';
  }

  @override
  String deletePlaylistConfirm(String name) {
    return '¿Eliminar «$name»? Las canciones seguirán en tu dispositivo y en tu biblioteca.';
  }

  @override
  String get mixSavedSnack => 'Mix guardado en Biblioteca → Listas';

  @override
  String get viewPlaylist => 'Ver lista';

  @override
  String get deleteFromDeviceTitle => '¿Eliminar del dispositivo?';

  @override
  String deleteFromDeviceConfirm(String title) {
    return 'Se borrará el archivo de «$title» y se quitará de favoritos y listas. Esta acción no se puede deshacer.';
  }

  @override
  String get deleteFileButton => 'Eliminar archivo';

  @override
  String get newPlaylistTitle => 'Nueva lista';

  @override
  String get nameLabel => 'Nombre';

  @override
  String get createAction => 'Crear';

  @override
  String get chooseOwnImage => 'Elegir imagen propia';

  @override
  String get useAutomaticMosaic => 'Usar mosaico automático';

  @override
  String get imageMaxSizeError => 'Elige una imagen de hasta 8 MB.';

  @override
  String get imageTooManyPixelsError => 'La imagen tiene demasiados píxeles.';

  @override
  String get imageSaveError => 'No se pudo guardar la imagen.';

  @override
  String get backToAlbums => 'Volver a álbumes';

  @override
  String get albumOptionsTooltip => 'Opciones del álbum';

  @override
  String get localAlbumLabel => 'ÁLBUM LOCAL';

  @override
  String get variousArtists => 'Varios artistas';

  @override
  String albumDescriptionKnown(int count, String duration) {
    return '$count canciones · $duration conocidos';
  }

  @override
  String albumTrackCount(int count) {
    return '$count canciones';
  }

  @override
  String get currentQueueTab => 'Cola en curso';

  @override
  String get albumTracksTab => 'Pistas del álbum';

  @override
  String get albumNoMatchingTracks =>
      'No hay canciones que coincidan en este álbum.';

  @override
  String get albumQueueEmpty =>
      'La cola está vacía. Reproduce el álbum para comenzar.';

  @override
  String get noIndexedMusicBadge => '● Sin música indexada · 0 pistas';

  @override
  String get emptyLibraryTitle => 'Tu biblioteca está en silencio';

  @override
  String get emptyLibrarySubtitle =>
      'RP Music reproduce los archivos de audio locales almacenados en tu dispositivo sin necesidad de conexión ni cuentas.';

  @override
  String get openingFolder => 'Abriendo carpeta…';

  @override
  String get scanDevice => 'Escanear dispositivo';

  @override
  String get subfoldersIncludedNote => 'Incluiremos también sus subcarpetas.';

  @override
  String get suggestedQuickPaths => 'RUTAS RÁPIDAS SUGERIDAS';

  @override
  String get commonFolder => 'Carpeta común';

  @override
  String get sdCard => 'Memoria SD';

  @override
  String get chooseIfAvailable => 'Elegir si está disponible';

  @override
  String get welcomeTitle1 => 'Tu música, a tu manera';

  @override
  String get welcomeDesc1 =>
      'Escucha tus archivos en RP Music sin cuenta ni conexión.';

  @override
  String get welcomeTitle2 => 'Elige dónde buscar música';

  @override
  String get welcomeDesc2 =>
      'Elige una carpeta de música o busca el audio compatible del dispositivo.';

  @override
  String get welcomeTitle3 => 'Controles a mano';

  @override
  String get welcomeDesc3 =>
      'Activa las notificaciones de reproducción para acceder a los controles desde Android. Puedes decidirlo después en Ajustes.';

  @override
  String get welcomeTitle4 => 'Dale al play';

  @override
  String get welcomeDesc4 =>
      'Toca una canción en Biblioteca y abre el reproductor desde la barra inferior. Desde ahí puedes ver la cola, seguir la letra o ajustar el sonido.';

  @override
  String get changeFolder => 'Cambiar carpeta';

  @override
  String libraryReadyCount(int count) {
    return 'Biblioteca lista · $count canciones';
  }

  @override
  String get notificationsEnabled => 'Notificaciones activadas';

  @override
  String get allowNotifications => 'Permitir notificaciones';

  @override
  String stepOfTotal(int step, int total) {
    return 'Paso $step de $total';
  }

  @override
  String get openLibrary => 'Abrir biblioteca';

  @override
  String get chooseLater => 'Elegir más tarde';

  @override
  String get continueAction => 'Continuar';

  @override
  String get openPlayerTooltip => 'Abrir reproductor';

  @override
  String get nowPlayingTitle => 'Ahora suena';

  @override
  String get minimizePlayerLabel => 'Minimizar reproductor';

  @override
  String get showNavigationTooltip => 'Mostrar navegación';

  @override
  String get audioOutput => 'Salida de audio';

  @override
  String get changeAudioOutputTooltip => 'Cambiar salida de audio';

  @override
  String get soundSettings => 'Ajustes de sonido';

  @override
  String get bluetoothDevices => 'Dispositivos Bluetooth';

  @override
  String get audioOutputChangeFailed =>
      'No se pudo cambiar la salida de audio.';

  @override
  String get windowsSoundSettingsHint =>
      'Abre Sistema > Sonido para cambiar la salida.';

  @override
  String get lyrics => 'Letras';

  @override
  String get queue => 'Cola';

  @override
  String get volume => 'Volumen';

  @override
  String get mute => 'Silenciar';

  @override
  String get unmute => 'Activar sonido';

  @override
  String volumePercentSemantic(int percent) {
    return 'Volumen $percent por ciento';
  }

  @override
  String get playerOptionsTooltip => 'Opciones del reproductor';

  @override
  String get goToAlbum => 'Ir al álbum';

  @override
  String get equalizer => 'Ecualizador';

  @override
  String get shareSong => 'Compartir canción';

  @override
  String get shareSongFailed => 'No se pudo compartir la canción.';

  @override
  String get sleepTimer => 'Temporizador de apagado';

  @override
  String sleepTimerRemaining(int minutes) {
    return 'Restan $minutes min';
  }

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get cancelTimer => 'Cancelar temporizador';

  @override
  String get timerCancelled => 'Temporizador cancelado';

  @override
  String timerPausedInMinutes(int minutes) {
    return 'La música se pausará en $minutes min';
  }

  @override
  String get detailTitle => 'Título';

  @override
  String get detailArtists => 'Artistas';

  @override
  String get detailAlbum => 'Álbum';

  @override
  String get detailSource => 'Fuente';

  @override
  String get detailFormat => 'Formato';

  @override
  String get detailDuration => 'Duración';

  @override
  String get detailTrack => 'Pista';

  @override
  String get detailDisc => 'Disco';

  @override
  String get detailSize => 'Tamaño';

  @override
  String get detailLocation => 'Ubicación';

  @override
  String get closeQueue => 'Cerrar cola';

  @override
  String get recentlyPlayed => 'Escuchadas recientemente';

  @override
  String get editMix => 'Editar mezcla';

  @override
  String get shuffleEnabled => 'Aleatorio activado';

  @override
  String get unlockOrder => 'Desbloquear orden';

  @override
  String get lockOrder => 'Bloquear orden';

  @override
  String get disableQueueRepeat => 'Desactivar repetición de la cola';

  @override
  String get repeatQueueForever => 'Repetir cola infinitamente';

  @override
  String get shuffleQueue => 'Mezclar cola';

  @override
  String get clearPending => 'Vaciar pendientes';

  @override
  String playingNowArtist(String artist) {
    return 'Sonando ahora · $artist';
  }

  @override
  String get upNext => 'A continuación';

  @override
  String get noPendingSongs => 'No hay canciones pendientes';

  @override
  String get moveNext => 'Mover a continuación';

  @override
  String get moveUp => 'Subir';

  @override
  String get moveDown => 'Bajar';

  @override
  String get removeFromQueue => 'Quitar de la cola';

  @override
  String get songRemovedFromQueue => 'Canción quitada';

  @override
  String get dragToReorder => 'Arrastra para reordenar';

  @override
  String get removedFromFavorites => 'Quitada de favoritos';

  @override
  String get eqBasic => 'Básico';

  @override
  String get eqAdvanced => 'Avanzado';

  @override
  String get eqUnavailable =>
      'El ecualizador no está disponible en este dispositivo.';

  @override
  String get eqOpenSongForBands => 'Abre una canción para cargar las bandas.';

  @override
  String get eqDeviceNoGain =>
      'El dispositivo no permite ajustar la ganancia de las bandas.';

  @override
  String get eqPresets => 'Preajustes';

  @override
  String get eqPresetFlat => 'Plano';

  @override
  String get eqPresetBass => 'Graves';

  @override
  String get eqPresetVocals => 'Voces';

  @override
  String get eqPresetTreble => 'Agudos';

  @override
  String get eqBassLevel => 'Nivel de graves';

  @override
  String get eqTrebleLevel => 'Nivel de agudos';

  @override
  String get eqAndroidBandsNote =>
      'La curva se adapta a las bandas del ecualizador de Android. Los filtros paramétricos y los efectos adicionales no están disponibles.';

  @override
  String get eqPreamp => 'Preamplificación';

  @override
  String get eqStereoBalance => 'Balance estéreo';

  @override
  String get eqBalanceCenter => 'Centro';

  @override
  String eqBalanceLeft(int percent) {
    return '$percent% izq.';
  }

  @override
  String eqBalanceRight(int percent) {
    return '$percent% der.';
  }

  @override
  String get eqPeakLimiter => 'Limitador de picos';

  @override
  String get eqNoDynamics =>
      'Esta compilación no dispone de preamplificación, balance ni limitador.';

  @override
  String get eqParametricFilters => 'Filtros paramétricos';

  @override
  String get eqRemoveFilter => 'Quitar filtro';

  @override
  String get eqAddFilter => 'Añadir filtro';

  @override
  String get eqSavedProfiles => 'Perfiles guardados';

  @override
  String eqProfileOptions(String name) {
    return 'Opciones de $name';
  }

  @override
  String get eqExport => 'Exportar';

  @override
  String get eqSaveProfile => 'Guardar perfil';

  @override
  String get eqImportProfile => 'Importar perfil';

  @override
  String get eqProfileName => 'Nombre del perfil';

  @override
  String get eqProfileTooLarge => 'El archivo del perfil es demasiado grande.';

  @override
  String get eqOperationFailed =>
      'No se pudo completar la operación del ecualizador.';

  @override
  String eqFilterValueRange(double min, double max) {
    return 'Introduce un valor entre $min y $max.';
  }

  @override
  String get eqParametricFilter => 'Filtro paramétrico';

  @override
  String get eqFrequencyHz => 'Frecuencia (Hz)';

  @override
  String get eqGainDb => 'Ganancia (dB)';

  @override
  String get eqQFactor => 'Factor Q · ancho de banda';

  @override
  String get profile => 'Perfil';

  @override
  String get profileCardSubtitle => 'Tu perfil, estadísticas y RP Rewind';

  @override
  String get editProfile => 'Editar perfil';

  @override
  String get yourProfile => 'Tu perfil';

  @override
  String get addPhoto => 'Añadir foto';

  @override
  String get changePhoto => 'Cambiar foto';

  @override
  String get removePhoto => 'Quitar foto';

  @override
  String get usernameLabel => 'Nombre de usuario';

  @override
  String get profileLocalNotice => 'Tu perfil se guarda en este dispositivo.';

  @override
  String get saveProfile => 'Guardar perfil';

  @override
  String get profileInvalidImage => 'Elige una imagen válida de hasta 12 MB.';

  @override
  String get profileSaveFailed => 'No se pudo guardar el perfil.';

  @override
  String get noListensYet => 'Todavía no hay escuchas registradas.';

  @override
  String get statsWelcome => 'Bienvenido a tus estadísticas';

  @override
  String statsWelcomeUser(String name) {
    return 'Bienvenido a tus estadísticas, $name';
  }

  @override
  String get playbackTimeSection => 'Tiempo de reproducción';

  @override
  String get today => 'Hoy';

  @override
  String get thisWeek => 'Esta semana';

  @override
  String get thisMonth => 'Este mes';

  @override
  String get yourActivitySection => 'Tu actividad';

  @override
  String get period => 'Periodo';

  @override
  String get last7Days => 'Últimos 7 días';

  @override
  String get last30Days => 'Últimos 30 días';

  @override
  String get allHistory => 'Todo el historial';

  @override
  String listensCount(int count) {
    return '$count escuchas';
  }

  @override
  String differentSongsCount(int count) {
    return '$count canciones diferentes';
  }

  @override
  String get currentStreak => 'Racha actual';

  @override
  String get longestStreak => 'Racha más larga';

  @override
  String get streakOneDay => '1 día';

  @override
  String streakManyDays(int days) {
    return '$days días';
  }

  @override
  String get monthlyActivity => 'Actividad por mes';

  @override
  String get dailyActivity => 'Actividad diaria';

  @override
  String get noActivityYet => 'Todavía no hay actividad registrada.';

  @override
  String listensForBucket(String label) {
    return 'Escuchas de $label';
  }

  @override
  String get top5Songs => 'Top 5 de canciones';

  @override
  String get oldListensHistoryNote =>
      'Las escuchas antiguas sin detalle diario aparecen en el ranking de Todo el historial.';

  @override
  String get noListensRecorded => 'Todavía no hay escuchas registradas';

  @override
  String get songCountThresholdNote =>
      'Una canción cuenta al escuchar más de 30 segundos.';

  @override
  String get top5Artists => 'Top 5 de artistas';

  @override
  String get noArtistsInPeriod => 'Todavía no hay artistas en este periodo.';

  @override
  String get listeningHabits => 'Hábitos de escucha';

  @override
  String get noListeningTimeYet =>
      'Todavía no hay tiempo de escucha registrado';

  @override
  String get favoriteDay => 'Día favorito';

  @override
  String get mostIntenseDay => 'Tu día más intenso';

  @override
  String get averagePerListeningDay => 'Promedio por día de escucha';

  @override
  String get weekdayMonShort => 'lun';

  @override
  String get weekdayTueShort => 'mar';

  @override
  String get weekdayWedShort => 'mié';

  @override
  String get weekdayThuShort => 'jue';

  @override
  String get weekdayFriShort => 'vie';

  @override
  String get weekdaySatShort => 'sáb';

  @override
  String get weekdaySunShort => 'dom';

  @override
  String get weekdayMon => 'Lunes';

  @override
  String get weekdayTue => 'Martes';

  @override
  String get weekdayWed => 'Miércoles';

  @override
  String get weekdayThu => 'Jueves';

  @override
  String get weekdayFri => 'Viernes';

  @override
  String get weekdaySat => 'Sábado';

  @override
  String get weekdaySun => 'Domingo';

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
  String get listeningHistorySection => 'Historial de escucha';

  @override
  String get saveBackup => 'Guardar copia';

  @override
  String get saveBackupSubtitle =>
      'Elige dónde guardar el archivo JSON. También puedes subirlo a Drive.';

  @override
  String get restoreBackup => 'Restaurar copia';

  @override
  String get restoreBackupSubtitle =>
      'Selecciona un archivo de estadísticas de RP Music.';

  @override
  String get backupIncompatible =>
      'La copia es incompatible, está dañada o supera los 32 MB.';

  @override
  String get operationFailedTryAgain =>
      'No se pudo completar la operación. Inténtalo de nuevo.';

  @override
  String get backupExceeds32Mb => 'La copia supera los 32 MB.';

  @override
  String get backupSaved => 'Copia de estadísticas guardada.';

  @override
  String get restoreStatsTitle => '¿Restaurar estadísticas?';

  @override
  String get restoreStatsConfirm =>
      'La copia sustituirá el historial de escucha de este dispositivo.';

  @override
  String get restoreAction => 'Restaurar';

  @override
  String get statsRestored => 'Estadísticas restauradas.';

  @override
  String get rewindTitle => 'RP Rewind';

  @override
  String get rewindArrivesDec31 => 'Tu Rewind llega el 31 de diciembre';

  @override
  String get rewindNotAvailableYet => 'Todavía no hay un Rewind disponible';

  @override
  String get rewindLocalNote =>
      'Tu resumen se prepara con las escuchas guardadas en este dispositivo.';

  @override
  String yourRewindYear(int year) {
    return 'Tu RP Rewind $year';
  }

  @override
  String rewindYearTitle(int year) {
    return 'RP Rewind $year';
  }

  @override
  String get rewindExportFailed => 'No se pudo exportar el Rewind.';

  @override
  String rewindSongsAndArtists(int songs, int artists) {
    return '$songs canciones · $artists artistas';
  }

  @override
  String rewindBestStreak(int days) {
    return 'Mejor racha · $days días';
  }

  @override
  String rewindMostActiveDay(String date) {
    return 'Día más activo · $date';
  }

  @override
  String rewindMostActiveMonth(int month, int year) {
    return 'Mes más activo · $month/$year';
  }

  @override
  String rewindTopGenre(String genre) {
    return 'Género más escuchado · $genre';
  }

  @override
  String rewindMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String rewindArtistOfYearLabel(String artist) {
    return 'Artista del año · $artist';
  }

  @override
  String rewindSinceDate(String date, String name) {
    return 'Desde el $date · $name';
  }

  @override
  String get rewindMyMusicalYear => 'Mi año musical';

  @override
  String get rewindYourMusicalYear => 'Tu año musical';

  @override
  String rewindListensSince(String date) {
    return 'Escuchas desde el $date';
  }

  @override
  String get rewindListeningTime => 'Tiempo de escucha';

  @override
  String rewindMinutesLong(int minutes) {
    return '$minutes minutos';
  }

  @override
  String get rewindYourSongOfYear => 'Tu canción del año';

  @override
  String get rewindYourArtistOfYear => 'Tu artista del año';

  @override
  String get rewindHowYouListened => 'Así escuchaste';

  @override
  String get rewindFormatStory => 'Historia';

  @override
  String get rewindFormatSquare => 'Cuadrado';

  @override
  String get rewindFormatPortrait => 'Vertical';

  @override
  String get rewindCoverColor => 'Color de la carátula';

  @override
  String get rewindSavePng => 'Guardar PNG';

  @override
  String get shareAction => 'Compartir';

  @override
  String get appearLessInMix => 'Aparecerá menos en tu mix';

  @override
  String get dailyMixAddSongs =>
      'Agrega canciones a tu biblioteca para escuchar tu mix diario.';

  @override
  String get dailyMixUnavailable =>
      'Las canciones del mix de hoy ya no están disponibles en tu biblioteca.';

  @override
  String get regenerateMix => 'Regenerar mix';

  @override
  String get dailyMixFavsOnly => 'Una selección con tus favoritos.';

  @override
  String get dailyMixSelectionToday =>
      'Una selección de tu biblioteca para hoy.';

  @override
  String dailyMixFavsAndArtists(String artists) {
    return 'Tus favoritos y música de $artists.';
  }

  @override
  String dailyMixTodayWithArtists(String artists) {
    return 'Una selección para hoy con $artists.';
  }

  @override
  String todayYourMixIs(String title) {
    return 'Hoy tu mix es $title';
  }

  @override
  String mixSongsAndDescription(int count, String description) {
    return '$count canciones · $description';
  }

  @override
  String playTrackTitle(String title) {
    return 'Reproducir $title';
  }

  @override
  String get playMix => 'Reproducir mix';

  @override
  String get playMixShuffle => 'Reproducir mix en aleatorio';

  @override
  String get mixPreferences => 'Preferencias del mix';

  @override
  String mixResetDislikedPrompt(int count) {
    return 'Marcaste $count canciones con «No me interesa». ¿Quieres volver a incluirlas con la frecuencia habitual?';
  }

  @override
  String get resetAction => 'Restablecer';

  @override
  String get saveAsPlaylist => 'Guardar como lista';

  @override
  String get holdSongForRecommendations =>
      'Mantén pulsada una canción para ajustar tus recomendaciones.';

  @override
  String get notInterested => 'No me interesa';

  @override
  String get notInterestedSubtitle =>
      'Mostrar menos esta canción y renovar el mix';

  @override
  String get collageStyle => 'Estilo del collage';

  @override
  String get collageMosaic => 'Mosaico';

  @override
  String get collageOrbit => 'Órbita';

  @override
  String get collageCutouts => 'Recortes';

  @override
  String get collageFan => 'Abanico';

  @override
  String get monthJanShort => 'ene';

  @override
  String get monthFebShort => 'feb';

  @override
  String get monthMarShort => 'mar';

  @override
  String get monthAprShort => 'abr';

  @override
  String get monthMayShort => 'may';

  @override
  String get monthJunShort => 'jun';

  @override
  String get monthJulShort => 'jul';

  @override
  String get monthAugShort => 'ago';

  @override
  String get monthSepShort => 'sep';

  @override
  String get monthOctShort => 'oct';

  @override
  String get monthNovShort => 'nov';

  @override
  String get monthDecShort => 'dic';

  @override
  String get joinAnd => ' y ';

  @override
  String get syncedLyrics => 'Letras sincronizadas';

  @override
  String get lyricPreviewLine1 => 'Suena la ciudad';

  @override
  String get lyricPreviewLine2 => 'Y sigo el compás';

  @override
  String get lyricStyleOriginal => 'Original RP';

  @override
  String get lyricStyleKaraoke => 'Karaoke';

  @override
  String get lyricStyleSoftFocus => 'Enfoque suave';

  @override
  String get lyricStylePulse => 'Pulso';

  @override
  String get unlockLyrics => 'Desbloquear letra';

  @override
  String get lockLyrics => 'Bloquear letra';

  @override
  String get followSong => 'Seguir canción';

  @override
  String get openStage => 'Abrir escena';

  @override
  String get importLrcOrTxt => 'Importar LRC o TXT';

  @override
  String get exitStage => 'Salir de escena';

  @override
  String get tapBackdropToHideControls =>
      'Toca el fondo para ocultar controles';

  @override
  String get lyricsReadFailed => 'No se pudo leer la letra guardada.';

  @override
  String get lyricsFileTooLargeOrUnreadable =>
      'El archivo supera 256 KB o no se pudo leer.';

  @override
  String get lyricsFileTooLarge => 'El archivo supera 256 KB.';

  @override
  String get lyricsFileEmpty => 'El archivo está vacío.';

  @override
  String get lyricsImportFailed => 'No se pudo importar la letra.';

  @override
  String get importLyricsPrompt => 'Importa una letra en formato LRC o TXT.';

  @override
  String get searchingLyrics => 'Buscando letra…';

  @override
  String get noLyricsAvailable => 'No hay letra disponible.';

  @override
  String get importLyrics => 'Importar letra';

  @override
  String get lyricsNoSyncTimes =>
      'Esta copia no incluye tiempos de sincronización.';

  @override
  String get mixVolume => 'Volumen';

  @override
  String get mixEqualizer => 'Ecualizador';

  @override
  String get mixEffects => 'Efectos';

  @override
  String get mixPosition => 'Posición';

  @override
  String get mixCustom => 'Personalizado';

  @override
  String get mixFade => 'Fundido';

  @override
  String get mixPresetWave => 'Onda';

  @override
  String get mixPresetCut => 'Corte';

  @override
  String get mixPresetRhythmicCut => 'Corte rítmico';

  @override
  String get mixVolUniform => 'Uniforme';

  @override
  String get mixVolSmooth => 'Suave';

  @override
  String get mixVolLateIn => 'Entrada tardía';

  @override
  String get mixVolQuickOut => 'Salida rápida';

  @override
  String get mixEqFlat => 'Plano';

  @override
  String get mixEqReduceBass => 'Reducir graves';

  @override
  String get mixEqBoostMids => 'Resaltar medios';

  @override
  String get mixEqSoftenTreble => 'Suavizar agudos';

  @override
  String get mixFxNone => 'Sin efecto';

  @override
  String get mixFxSoftLowPass => 'Pasa-bajo suave';

  @override
  String get mixFxStrongLowPass => 'Pasa-bajo intenso';

  @override
  String get mixFxSoftHighPass => 'Pasa-alto suave';

  @override
  String get mixFxStrongHighPass => 'Pasa-alto intenso';

  @override
  String get mixPreviewInterrupted => 'Se interrumpió la escucha previa.';

  @override
  String get mixTransitionPlayFailed =>
      'No se pudo reproducir esta transición.';

  @override
  String get mixReadingAudio => 'Leyendo audio…';

  @override
  String get mixWaveUnavailable => 'Onda no disponible';

  @override
  String get mixEntry => 'Entrada';

  @override
  String get mixExit => 'Salida';

  @override
  String mixStep(String lane, int step) {
    return '$lane · Paso $step';
  }

  @override
  String get mixSilence => 'Silencio';

  @override
  String get mixCrossfadeStart => 'Inicio del cruce';

  @override
  String get mixStopPreview => 'Detener previa';

  @override
  String get mixLoopPreview => 'Escuchar en bucle';

  @override
  String get mixSave => 'Guardar mezcla';

  @override
  String get mixPrevTransition => 'Transición anterior';

  @override
  String get mixNextTransition => 'Siguiente transición';

  @override
  String mixTransitionCounter(int current, int total) {
    return 'Transición $current de $total';
  }

  @override
  String get mixNeedsDurations =>
      'Se necesita la duración de ambas canciones para editar esta transición.';

  @override
  String mixBarsCount(int count) {
    return '$count comp.';
  }

  @override
  String mixDurationSeconds(int seconds) {
    return 'Duración · $seconds s';
  }

  @override
  String get mixFullTransition => 'Transición completa';

  @override
  String get mixVolPresetsBoth => 'Preajustes de volumen · ambas pistas';

  @override
  String get mixVolBySteps => 'Volumen por pasos';

  @override
  String get mixLinear => 'Lineal';

  @override
  String get mixEqualPower => 'Potencia constante';

  @override
  String get mixInCurve => 'Curva de entrada';

  @override
  String get mixOutCurve => 'Curva de salida';

  @override
  String get mixEqPresets => 'Preajustes de ecualizador';

  @override
  String get mixMids => 'Medios';

  @override
  String get mixEffectsPresets => 'Preajustes de efectos';

  @override
  String get mixNoFilter => 'Sin filtro';

  @override
  String mixLowPassPercent(int percent) {
    return 'Pasa-bajo · $percent %';
  }

  @override
  String mixHighPassPercent(int percent) {
    return 'Pasa-alto · $percent %';
  }

  @override
  String get mixUseAuto => 'Usar automático';

  @override
  String get mixMajor => 'mayor';

  @override
  String get mixMinor => 'menor';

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
  String get searchInSettings => 'Buscar en ajustes';

  @override
  String get clearSearch => 'Limpiar búsqueda';

  @override
  String get noSettingsFound => 'No se encontraron ajustes';

  @override
  String get preferencesSection => 'Preferencias';

  @override
  String get appearance => 'Apariencia';

  @override
  String get appearanceSubtitle => 'Temas, modo oscuro y vista de listas';

  @override
  String get playback => 'Reproducción';

  @override
  String get playbackSubtitle => 'Repetición, fundido y normalización';

  @override
  String get library => 'Biblioteca';

  @override
  String get librarySettingsSubtitle => 'Carpeta de música y permisos';

  @override
  String get language => 'Idioma';

  @override
  String get languageSystem => 'Idioma del sistema';

  @override
  String get statsBackup => 'Copia de estadísticas';

  @override
  String get statsBackupSubtitle =>
      'Guardar o restaurar tu historial de escucha';

  @override
  String get supportProjectSection => 'Apoyar el proyecto';

  @override
  String get starOnGitHub => 'Dar una estrella en GitHub';

  @override
  String get starOnGitHubSubtitle =>
      '¿Te gusta RP Music? Puedes apoyar el proyecto con una estrella.';

  @override
  String get systemSection => 'Sistema';

  @override
  String get backgroundPlayback => 'Reproducción en segundo plano';

  @override
  String get systemControlsSubtitle => 'Controles del sistema';

  @override
  String get homeScreen => 'Pantalla de inicio';

  @override
  String get playbackWidgetSubtitle => 'Widget de reproducción';

  @override
  String get informationSection => 'Información';

  @override
  String get aboutRpMusic => 'Acerca de RP Music';

  @override
  String get appVersionSubtitle => 'Versión de la app';

  @override
  String get versionAndUpdatesSubtitle => 'Versión y actualizaciones';

  @override
  String get customizationSection => 'Personalización';

  @override
  String get themes => 'Temas';

  @override
  String get liquidGlassBackground => 'Fondo de Liquid Glass';

  @override
  String get blurredCover => 'Carátula desenfocada';

  @override
  String get coverColorsOption => 'Colores de la carátula';

  @override
  String get playlistViewSetting => 'Vista de listas';

  @override
  String get playlistViewList => 'Lista';

  @override
  String get playlistViewCards => 'Tarjetas';

  @override
  String get darkTheme => 'Tema oscuro';

  @override
  String get amoledBlack => 'Negro AMOLED';

  @override
  String get amoledBlackSubtitle =>
      'Usa un fondo negro puro con el tema oscuro.';

  @override
  String get appColor => 'Color de la app';

  @override
  String get accentOriginal => 'Original';

  @override
  String get accentSlateBlue => 'Azul grisáceo';

  @override
  String get accentSageGreen => 'Verde salvia';

  @override
  String get accentMauve => 'Malva';

  @override
  String get accentClayRose => 'Rosa arcilla';

  @override
  String get accentSand => 'Arena';

  @override
  String get coverColorsSetting => 'Colores de la carátula';

  @override
  String get coverColorsSubtitle =>
      'Adapta el color de la app a la canción que suena.';

  @override
  String get fluidAnimations => 'Animaciones fluidas';

  @override
  String get fluidAnimationsSubtitle =>
      'Suaviza la navegación y los cambios de canción en el reproductor.';

  @override
  String get mixCollageSection => 'Collage del mix';

  @override
  String get rotateCollageDaily => 'Cambiar el estilo cada día';

  @override
  String get artistImagesSection => 'Imágenes de artistas';

  @override
  String get artistPhotos => 'Fotos de artistas';

  @override
  String get artistPhotosSubtitle =>
      'Al activar, se consultan el nombre y una canción en Deezer; Wikimedia sirve de respaldo por nombre. Las fotos se guardan en este dispositivo.';

  @override
  String get interfaceSize => 'Tamaño de la interfaz';

  @override
  String get resetSizeTooltip => 'Restablecer tamaño';

  @override
  String get appIcon => 'Icono de la app';

  @override
  String currentIcon(String name) {
    return 'Icono actual: $name';
  }

  @override
  String get appIconChangeFailed => 'No se pudo cambiar el icono.';

  @override
  String get appIconAuto => 'Automático';

  @override
  String get appIconOriginal => 'Original';

  @override
  String get appIconChristmas => 'Navidad';

  @override
  String get appIconMonochrome => 'Monocromo';

  @override
  String get queueSection => 'Cola';

  @override
  String get repeat => 'Repetición';

  @override
  String get repeatSettingOff => 'Desactivada';

  @override
  String get repeatSettingAll => 'Toda la cola';

  @override
  String get repeatSettingOne => 'Una canción';

  @override
  String get transitionsSection => 'Transiciones';

  @override
  String get gaplessPlayback => 'Reproducción sin pausas';

  @override
  String get gaplessSubtitle => 'Se aplica en transiciones sin fundido.';

  @override
  String get localMixer => 'Mixer local';

  @override
  String get localMixerSubtitle =>
      'Alinea la entrada con el pulso de la pista anterior cuando sus ritmos son compatibles.';

  @override
  String get crossfadeSongs => 'Fundido entre canciones';

  @override
  String get crossfadeSubtitle =>
      'Mezcla las pistas cuando avanzan automáticamente.';

  @override
  String get manualCrossfade => 'Fundido al cambiar manualmente';

  @override
  String get manualCrossfadeSubtitle =>
      'Se aplica al saltar o elegir otra canción mientras suena música.';

  @override
  String durationSecondsLabel(int seconds) {
    return 'Duración: $seconds s';
  }

  @override
  String secondsShortValue(int seconds) {
    return '$seconds s';
  }

  @override
  String get volumeSection => 'Volumen';

  @override
  String get replayGainTitle => 'Normalización de volumen (ReplayGain)';

  @override
  String get replayGainOff => 'Desactivada';

  @override
  String get replayGainTrack => 'Por canción';

  @override
  String get replayGainAlbum => 'Por álbum';

  @override
  String get systemTraySection => 'Bandeja del sistema';

  @override
  String get closeToTrayTitle => 'Seguir reproduciendo al cerrar la ventana';

  @override
  String get closeToTraySubtitle =>
      'Para cerrar RP Music por completo, elige Salir en la bandeja.';

  @override
  String get notificationsSection => 'Notificaciones';

  @override
  String get playbackControls => 'Controles de reproducción';

  @override
  String get permissionGranted => 'Permiso concedido';

  @override
  String get permissionDisabled => 'Permiso desactivado';

  @override
  String get permissionUnchecked => 'Estado del permiso sin comprobar';

  @override
  String get requestPermission => 'Solicitar permiso';

  @override
  String get openNotificationSettings => 'Abrir ajustes de notificaciones';

  @override
  String get batteryAndDiagnostics => 'Batería y diagnóstico';

  @override
  String get batteryRestrictions => 'Restricciones de batería';

  @override
  String get batteryRestrictionsSubtitle =>
      'Revisa si Android limita la app en segundo plano.';

  @override
  String get mediaDiagnostics => 'Diagnóstico multimedia';

  @override
  String get mediaDiagnosticsSubtitle =>
      'Consulta el estado del audio y del servicio.';

  @override
  String get playbackWidgetSection => 'Widget de reproducción';

  @override
  String get homeScreenControls => 'Controles en la pantalla de inicio';

  @override
  String get homeScreenControlsSubtitle =>
      'Carátula, pausa y cambio de canción sin abrir RP Music.';

  @override
  String get addWidget => 'Añadir widget';

  @override
  String get addWidgetManualHint =>
      'Mantén pulsada la pantalla de inicio → Widgets → RP Music.';

  @override
  String get allowDeleteTitle => '¿Permitir eliminar archivos?';

  @override
  String get allowDeleteDesc =>
      'Android te pedirá seleccionar la misma carpeta de música para dar permiso de escritura. Podrás seguir escuchando si cancelas.';

  @override
  String get storageSection => 'Almacenamiento';

  @override
  String get librarySource => 'Origen de la biblioteca';

  @override
  String get wholeDevice => 'Todo el dispositivo';

  @override
  String get musicFolder => 'Carpeta de música';

  @override
  String get includesSubfolders => 'Incluye las subcarpetas.';

  @override
  String get androidIndexedAudio =>
      'Audio indexado por Android. Requiere permiso de lectura.';

  @override
  String get scanDrivesAudio =>
      'Busca archivos de audio en las unidades disponibles.';

  @override
  String get notSelected => 'Sin seleccionar';

  @override
  String get scanFiltersSection => 'Filtros de escaneo';

  @override
  String get minimumDuration => 'Duración mínima';

  @override
  String get noMinimum => 'Sin mínimo';

  @override
  String secondsCount(int seconds) {
    return '$seconds segundos';
  }

  @override
  String get oneMinute => '1 minuto';

  @override
  String get twoMinutes => '2 minutos';

  @override
  String get excludeFolder => 'Excluir carpeta';

  @override
  String get excludeFolderSubtitle => 'También se excluyen sus subcarpetas.';

  @override
  String get removeExclusion => 'Quitar exclusión';

  @override
  String get filePermissionsSection => 'Permisos de archivos';

  @override
  String get allowDeletingFiles => 'Permitir eliminar archivos';

  @override
  String get chooseMusicFolderFirst => 'Elige primero una carpeta de música.';

  @override
  String get folderWriteGranted => 'Permiso concedido para esta carpeta.';

  @override
  String get permissionCheckFailed => 'No se pudo comprobar el permiso.';

  @override
  String get checkingPermission => 'Comprobando permiso…';

  @override
  String get permissionNotGranted => 'Permiso sin conceder.';

  @override
  String get aboutGithubLinkFailed => 'No se pudo abrir el enlace de GitHub.';

  @override
  String aboutVersionBeta(String version) {
    return 'Versión $version · Beta';
  }

  @override
  String get aboutDevelopment => 'Desarrollo';

  @override
  String get aboutCreatorDeveloper => 'Creador y desarrollador';

  @override
  String get aboutAndroidTester => 'Tester de Android';

  @override
  String get aboutLinks => 'Enlaces';

  @override
  String get aboutSourceCode => 'Código fuente';

  @override
  String get aboutReportIssue => 'Reportar un problema';

  @override
  String get aboutLicenses => 'Licencias';

  @override
  String get aboutLicenseAndNotices => 'Licencia y avisos';

  @override
  String get aboutLicenseSubtitle => 'GPL-3.0-or-later y avisos de terceros';

  @override
  String get aboutDocuments => 'Documentos';

  @override
  String get aboutRpMusicLicense => 'Licencia de RP Music';

  @override
  String get aboutThirdPartyNotices => 'Avisos de terceros';

  @override
  String get aboutAndroidComponents => 'Componentes de Android';

  @override
  String get aboutWindowsAudio => 'Audio de Windows';

  @override
  String get aboutLibrariesAndResources => 'Bibliotecas y recursos';

  @override
  String get aboutLicensesByComponent => 'Licencias por componente';

  @override
  String get themeBuiltInSection => 'Incluidos en RP Music';

  @override
  String get themeDownloadedSection => 'Descargados';

  @override
  String get themeImport => 'Importar tema';

  @override
  String get themeRemoveTooltip => 'Quitar tema';

  @override
  String get themeCatalogSection => 'Catálogo';

  @override
  String get themeAvailable => 'Temas disponibles';

  @override
  String get themeRefreshCatalog => 'Actualizar catálogo';

  @override
  String get themeCatalogError => 'No se pudo abrir el catálogo';

  @override
  String get themeUpdateAvailable => 'Actualización disponible';

  @override
  String get themeInstalled => 'Instalado';

  @override
  String get themeUpdateAction => 'Actualizar tema';

  @override
  String get themeDownloadAction => 'Descargar';

  @override
  String get themeLoadError => 'No se pudo leer, descargar o guardar el tema.';

  @override
  String get updateCurrent => 'Actual';

  @override
  String get updateNew => 'Nueva';

  @override
  String updateCurrentVersionLabel(String version) {
    return 'Versión actual: $version';
  }

  @override
  String updateNewVersionLabel(String version) {
    return 'Nueva versión: $version';
  }

  @override
  String get updateWhatsNew => 'Novedades';

  @override
  String updateDownloadingPercent(int percent) {
    return 'Descargando $percent %';
  }

  @override
  String get updateManualAndroidHint =>
      'Descarga desde la página oficial y abre el APK en Archivos. No desinstales la app.';

  @override
  String get updateExportAndroidHint =>
      'Puedes cancelar la descarga. Después podrás guardar el APK y abrirlo desde Archivos.';

  @override
  String get updateAutoAndroidHint =>
      'La descarga se realiza aquí. Android te pedirá confirmar la instalación.';

  @override
  String get updateWindowsHint =>
      'El ZIP se descarga aquí. Después deberás extraerlo y cerrar la versión anterior desde la bandeja.';

  @override
  String get updateLater => 'Más tarde';

  @override
  String get updateCancelDownload => 'Cancelar descarga';

  @override
  String get updateDownloadFromWeb => 'Descargar desde la web';

  @override
  String get updateAction => 'Actualizar';

  @override
  String get updateSaveApk => 'Guardar APK';

  @override
  String get updateInstallAction => 'Instalar actualización';

  @override
  String get updateShowZip => 'Mostrar ZIP descargado';

  @override
  String get updateAvailableTitle => 'Actualización disponible';

  @override
  String get updatesSection => 'Actualizaciones';

  @override
  String get updateCheckOnStart => 'Buscar al iniciar la app';

  @override
  String get updateCheckOnStartSubtitle => 'Al abrir RP Music desde cero.';

  @override
  String get updateIncludePreviews => 'Incluir versiones de prueba';

  @override
  String get updateChecking => 'Consultando…';

  @override
  String get updateCheckNow => 'Buscar actualizaciones';

  @override
  String get updateViewAction => 'Ver actualización';

  @override
  String get diagnosticsConsulting => 'Consultando…';

  @override
  String get diagnosticsUnavailable => 'No disponible';

  @override
  String get diagnosticsActive => 'activa';

  @override
  String get diagnosticsPaused => 'pausada';

  @override
  String get diagnosticsNoneRecorded => 'ninguno registrado';

  @override
  String diagnosticsHeader(String version) {
    return 'RP Music $version · diagnóstico multimedia';
  }

  @override
  String diagnosticsPlaybackState(String state) {
    return 'Reproducción: $state';
  }

  @override
  String diagnosticsAudioLine(String state, int seconds, int queue, int index) {
    return 'Audio: $state; posición: ${seconds}s; cola: $queue; índice: $index';
  }

  @override
  String diagnosticsLastSystemError(String error) {
    return 'Último error del servicio: $error';
  }

  @override
  String diagnosticsLastPlaybackError(String error) {
    return 'Último error de audio: $error';
  }

  @override
  String get diagnosticsRecentEvents => 'Eventos recientes (sesión actual):';

  @override
  String get diagnosticsOperationFailed => 'No se pudo completar la operación.';

  @override
  String get diagnosticsCopyText => 'Copiar texto';

  @override
  String get diagnosticsTextCopied => 'Texto copiado.';

  @override
  String get diagnosticsExportLog => 'Exportar log';

  @override
  String get diagnosticsExportCancelled => 'Exportación cancelada.';

  @override
  String get diagnosticsLogExported => 'Log exportado.';

  @override
  String get diagnosticsImportLog => 'Importar log';

  @override
  String get diagnosticsImportCancelled => 'Importación cancelada.';

  @override
  String get diagnosticsLogTooLarge => 'El log supera 256 KB.';

  @override
  String get diagnosticsLogImported =>
      'Log importado para lectura. No se ejecuta ni se envía a ningún servidor.';

  @override
  String get mediaToolsCreateEdit => 'Crear un edit';

  @override
  String get mediaToolsQueryFailed =>
      'No se pudieron consultar los complementos.';

  @override
  String get mediaToolsWindowsPending =>
      'El editor para Windows está pendiente. RP Music conserva la reproducción habitual.';

  @override
  String get mediaToolsInstallHint =>
      'Instala el complemento RP Edits para crear vídeos. Se instala por separado y no modifica tu música.';

  @override
  String get mediaToolsEditCopy => 'Editar una copia de esta canción';

  @override
  String get mediaToolsOpenFailed =>
      'No se pudo abrir el editor. Revisa su instalación y vuelve a intentarlo.';

  @override
  String get themeModeTitle => 'Modo de tema';

  @override
  String get themeModeSystem => 'Seguir al sistema';

  @override
  String get themeModeLight => 'Tema claro';

  @override
  String get hapticFeedback => 'Respuesta háptica';

  @override
  String get hapticFeedbackSubtitle =>
      'Vibración suave al deslizar la barra o pulsar controles principales.';

  @override
  String get enabledLabel => 'Activado';

  @override
  String get disabledLabel => 'Desactivado';

  @override
  String get skipSilenceTitle => 'Omitir silencios';

  @override
  String get skipSilenceSubtitle =>
      'Salta tramos largos en silencio durante la reproducción.';

  @override
  String get audioFocusSection => 'Auriculares e interrupciones';

  @override
  String get pauseOnDisconnectTitle => 'Pausar al desconectar auriculares';

  @override
  String get pauseOnDisconnectSubtitle =>
      'Detiene la música automáticamente si desconectas auriculares o Bluetooth.';

  @override
  String get audioInterruptionsTitle => 'Al recibir interrupciones';

  @override
  String get audioInterruptionPause => 'Pausar y reanudar';

  @override
  String get audioInterruptionDuck => 'Bajar volumen';

  @override
  String get audioInterruptionIgnore => 'Ignorar';

  @override
  String get lyricFontSizeTitle => 'Tamaño de letra';

  @override
  String get lyricFontSizeCompact => 'Compacto';

  @override
  String get lyricFontSizeNormal => 'Normal';

  @override
  String get lyricFontSizeLarge => 'Grande';

  @override
  String get keepScreenOnLyricsTitle => 'Mantener pantalla encendida';

  @override
  String get keepScreenOnLyricsSubtitle =>
      'Evita que la pantalla se apague mientras ves las letras.';

  @override
  String get cacheAndMaintenanceSection => 'Caché y mantenimiento';

  @override
  String get storageCacheTitle => 'Caché almacenada';

  @override
  String get storageCacheCalculating => 'Calculando tamaño…';

  @override
  String storageCacheBreakdown(
    String thumbnails,
    String portraits,
    String lyrics,
  ) {
    return 'Miniaturas: $thumbnails · Retratos: $portraits · Letras: $lyrics';
  }

  @override
  String get clearCacheAction => 'Limpiar caché visual';

  @override
  String get clearCacheConfirmTitle => '¿Limpiar caché visual?';

  @override
  String get clearCacheConfirmBody =>
      'Elimina las miniaturas de portadas y retratos cacheados para liberar espacio. Tus listas, favoritos, letras y estadísticas no se borran.';

  @override
  String get cacheClearedMessage => 'Caché visual limpiada.';

  @override
  String get rescanMetadataTitle => 'Reescanear metadatos';

  @override
  String get rescanMetadataSubtitle =>
      'Vuelve a leer título, artista, álbum y carátulas de tu biblioteca.';

  @override
  String get rescanMetadataDone => 'Metadatos actualizados.';

  @override
  String get backupSectionSubtitle =>
      'Estadísticas, listas locales y favoritos';

  @override
  String get playlistsBackupSection => 'Listas y favoritos';

  @override
  String get exportPlaylistsTitle => 'Exportar listas y favoritos';

  @override
  String get exportPlaylistsSubtitle =>
      'Guarda tus listas manuales y favoritos en un archivo JSON.';

  @override
  String get restorePlaylistsTitle => 'Restaurar listas y favoritos';

  @override
  String get restorePlaylistsSubtitle =>
      'Importa y fusiona un respaldo previo desde JSON.';

  @override
  String get restorePlaylistsConfirm =>
      'Se añadirán los favoritos y se actualizarán las listas manuales incluidas en el archivo. Tus demás listas locales se conservan.';

  @override
  String get playlistsBackupSaved => 'Respaldo de listas guardado.';

  @override
  String playlistsBackupRestored(int playlists, int favorites) {
    return 'Restauradas $playlists listas y $favorites favoritos.';
  }
}
