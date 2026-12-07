import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
    Locale('ja'),
    Locale('pt'),
    Locale('ru'),
  ];

  /// No description provided for @appName.
  ///
  /// In es, this message translates to:
  /// **'RP Music'**
  String get appName;

  /// No description provided for @navLibrary.
  ///
  /// In es, this message translates to:
  /// **'Biblioteca'**
  String get navLibrary;

  /// No description provided for @navDailyMix.
  ///
  /// In es, this message translates to:
  /// **'Mix diario'**
  String get navDailyMix;

  /// No description provided for @navSettings.
  ///
  /// In es, this message translates to:
  /// **'Ajustes'**
  String get navSettings;

  /// No description provided for @cancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get save;

  /// No description provided for @apply.
  ///
  /// In es, this message translates to:
  /// **'Aplicar'**
  String get apply;

  /// No description provided for @delete.
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get delete;

  /// No description provided for @close.
  ///
  /// In es, this message translates to:
  /// **'Cerrar'**
  String get close;

  /// No description provided for @back.
  ///
  /// In es, this message translates to:
  /// **'Atrás'**
  String get back;

  /// No description provided for @retry.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get retry;

  /// No description provided for @understood.
  ///
  /// In es, this message translates to:
  /// **'Entendido'**
  String get understood;

  /// No description provided for @undo.
  ///
  /// In es, this message translates to:
  /// **'Deshacer'**
  String get undo;

  /// No description provided for @play.
  ///
  /// In es, this message translates to:
  /// **'Reproducir'**
  String get play;

  /// No description provided for @pause.
  ///
  /// In es, this message translates to:
  /// **'Pausar'**
  String get pause;

  /// No description provided for @previous.
  ///
  /// In es, this message translates to:
  /// **'Anterior'**
  String get previous;

  /// No description provided for @next.
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get next;

  /// No description provided for @shuffle.
  ///
  /// In es, this message translates to:
  /// **'Aleatorio'**
  String get shuffle;

  /// No description provided for @repeatOff.
  ///
  /// In es, this message translates to:
  /// **'Repetición desactivada'**
  String get repeatOff;

  /// No description provided for @repeatOne.
  ///
  /// In es, this message translates to:
  /// **'Repetir canción'**
  String get repeatOne;

  /// No description provided for @repeatAll.
  ///
  /// In es, this message translates to:
  /// **'Repetir todo'**
  String get repeatAll;

  /// No description provided for @favorite.
  ///
  /// In es, this message translates to:
  /// **'Favorito'**
  String get favorite;

  /// No description provided for @localAudio.
  ///
  /// In es, this message translates to:
  /// **'Audio local'**
  String get localAudio;

  /// No description provided for @audioFormatFallback.
  ///
  /// In es, this message translates to:
  /// **'Audio'**
  String get audioFormatFallback;

  /// No description provided for @chooseSongPrompt.
  ///
  /// In es, this message translates to:
  /// **'Elige una canción'**
  String get chooseSongPrompt;

  /// No description provided for @yourLocalLibrary.
  ///
  /// In es, this message translates to:
  /// **'Tu biblioteca local'**
  String get yourLocalLibrary;

  /// No description provided for @unknownArtist.
  ///
  /// In es, this message translates to:
  /// **'Artista desconocido'**
  String get unknownArtist;

  /// No description provided for @noSong.
  ///
  /// In es, this message translates to:
  /// **'Sin canción'**
  String get noSong;

  /// No description provided for @libraryViewTitle.
  ///
  /// In es, this message translates to:
  /// **'Vista de biblioteca'**
  String get libraryViewTitle;

  /// No description provided for @libraryCategorySongs.
  ///
  /// In es, this message translates to:
  /// **'Canciones'**
  String get libraryCategorySongs;

  /// No description provided for @libraryCategoryAlbums.
  ///
  /// In es, this message translates to:
  /// **'Álbumes'**
  String get libraryCategoryAlbums;

  /// No description provided for @libraryCategoryArtists.
  ///
  /// In es, this message translates to:
  /// **'Artistas'**
  String get libraryCategoryArtists;

  /// No description provided for @libraryCategoryFolders.
  ///
  /// In es, this message translates to:
  /// **'Carpetas'**
  String get libraryCategoryFolders;

  /// No description provided for @libraryCategoryFavorites.
  ///
  /// In es, this message translates to:
  /// **'Favoritos'**
  String get libraryCategoryFavorites;

  /// No description provided for @libraryCategoryPlaylists.
  ///
  /// In es, this message translates to:
  /// **'Listas'**
  String get libraryCategoryPlaylists;

  /// No description provided for @libraryTrackCountStatus.
  ///
  /// In es, this message translates to:
  /// **'Biblioteca · {count} pistas'**
  String libraryTrackCountStatus(int count);

  /// No description provided for @libraryTrackCountScanningStatus.
  ///
  /// In es, this message translates to:
  /// **'Biblioteca · {count} pistas · Metadatos {processed}/{total}'**
  String libraryTrackCountScanningStatus(int count, int processed, int total);

  /// No description provided for @search.
  ///
  /// In es, this message translates to:
  /// **'Buscar'**
  String get search;

  /// No description provided for @searchSongs.
  ///
  /// In es, this message translates to:
  /// **'Buscar canciones'**
  String get searchSongs;

  /// No description provided for @closeSearch.
  ///
  /// In es, this message translates to:
  /// **'Cerrar búsqueda'**
  String get closeSearch;

  /// No description provided for @searchInYourMusic.
  ///
  /// In es, this message translates to:
  /// **'Buscar en tu música'**
  String get searchInYourMusic;

  /// No description provided for @recentSearches.
  ///
  /// In es, this message translates to:
  /// **'Búsquedas recientes'**
  String get recentSearches;

  /// No description provided for @clearHistory.
  ///
  /// In es, this message translates to:
  /// **'Borrar historial'**
  String get clearHistory;

  /// No description provided for @searchPrompt.
  ///
  /// In es, this message translates to:
  /// **'Busca canciones, artistas, álbumes o listas'**
  String get searchPrompt;

  /// No description provided for @seeLess.
  ///
  /// In es, this message translates to:
  /// **'Ver menos'**
  String get seeLess;

  /// No description provided for @seeAllCount.
  ///
  /// In es, this message translates to:
  /// **'Ver todo ({count})'**
  String seeAllCount(int count);

  /// No description provided for @noResults.
  ///
  /// In es, this message translates to:
  /// **'No hay resultados'**
  String get noResults;

  /// No description provided for @noResultsDot.
  ///
  /// In es, this message translates to:
  /// **'No hay resultados.'**
  String get noResultsDot;

  /// No description provided for @songOptionsTooltip.
  ///
  /// In es, this message translates to:
  /// **'Opciones de la canción'**
  String get songOptionsTooltip;

  /// No description provided for @goToAlbumItem.
  ///
  /// In es, this message translates to:
  /// **'Ir al álbum · {album}'**
  String goToAlbumItem(String album);

  /// No description provided for @goToArtistItem.
  ///
  /// In es, this message translates to:
  /// **'Ir al artista · {artist}'**
  String goToArtistItem(String artist);

  /// No description provided for @moreOptions.
  ///
  /// In es, this message translates to:
  /// **'Más opciones'**
  String get moreOptions;

  /// No description provided for @newPlaylist.
  ///
  /// In es, this message translates to:
  /// **'Nueva lista'**
  String get newPlaylist;

  /// No description provided for @libraryOptionsTooltip.
  ///
  /// In es, this message translates to:
  /// **'Opciones de biblioteca'**
  String get libraryOptionsTooltip;

  /// No description provided for @chooseFolder.
  ///
  /// In es, this message translates to:
  /// **'Elegir carpeta'**
  String get chooseFolder;

  /// No description provided for @folderShort.
  ///
  /// In es, this message translates to:
  /// **'Carpeta'**
  String get folderShort;

  /// No description provided for @openingYourLibrary.
  ///
  /// In es, this message translates to:
  /// **'Abriendo tu biblioteca…'**
  String get openingYourLibrary;

  /// No description provided for @favoritesEmpty.
  ///
  /// In es, this message translates to:
  /// **'Tus canciones favoritas aparecerán aquí.'**
  String get favoritesEmpty;

  /// No description provided for @emptyTracksFallback.
  ///
  /// In es, this message translates to:
  /// **'No hay canciones. Actualiza la carpeta o cambia tu búsqueda.'**
  String get emptyTracksFallback;

  /// No description provided for @pullToRefreshLibrary.
  ///
  /// In es, this message translates to:
  /// **'Actualizar biblioteca'**
  String get pullToRefreshLibrary;

  /// No description provided for @filtering.
  ///
  /// In es, this message translates to:
  /// **'Filtrado'**
  String get filtering;

  /// No description provided for @playNext.
  ///
  /// In es, this message translates to:
  /// **'Reproducir a continuación'**
  String get playNext;

  /// No description provided for @addToEndOfQueue.
  ///
  /// In es, this message translates to:
  /// **'Añadir al final de la cola'**
  String get addToEndOfQueue;

  /// No description provided for @refresh.
  ///
  /// In es, this message translates to:
  /// **'Actualizar'**
  String get refresh;

  /// No description provided for @orderTooltip.
  ///
  /// In es, this message translates to:
  /// **'Ordenar'**
  String get orderTooltip;

  /// No description provided for @sortSongs.
  ///
  /// In es, this message translates to:
  /// **'Ordenar canciones'**
  String get sortSongs;

  /// No description provided for @sortPlaylists.
  ///
  /// In es, this message translates to:
  /// **'Ordenar listas'**
  String get sortPlaylists;

  /// No description provided for @descending.
  ///
  /// In es, this message translates to:
  /// **'Descendente'**
  String get descending;

  /// No description provided for @ascending.
  ///
  /// In es, this message translates to:
  /// **'Ascendente'**
  String get ascending;

  /// No description provided for @sortByTitle.
  ///
  /// In es, this message translates to:
  /// **'Título'**
  String get sortByTitle;

  /// No description provided for @sortByArtist.
  ///
  /// In es, this message translates to:
  /// **'Artista'**
  String get sortByArtist;

  /// No description provided for @sortByAlbum.
  ///
  /// In es, this message translates to:
  /// **'Álbum'**
  String get sortByAlbum;

  /// No description provided for @sortByDuration.
  ///
  /// In es, this message translates to:
  /// **'Duración'**
  String get sortByDuration;

  /// No description provided for @sortByModified.
  ///
  /// In es, this message translates to:
  /// **'Fecha de modificación'**
  String get sortByModified;

  /// No description provided for @sortBySize.
  ///
  /// In es, this message translates to:
  /// **'Tamaño'**
  String get sortBySize;

  /// No description provided for @sortByFilename.
  ///
  /// In es, this message translates to:
  /// **'Nombre del archivo'**
  String get sortByFilename;

  /// No description provided for @sortByName.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get sortByName;

  /// No description provided for @sortBySongCount.
  ///
  /// In es, this message translates to:
  /// **'Cantidad de canciones'**
  String get sortBySongCount;

  /// No description provided for @rootFolder.
  ///
  /// In es, this message translates to:
  /// **'Carpeta raíz'**
  String get rootFolder;

  /// No description provided for @songsCount.
  ///
  /// In es, this message translates to:
  /// **'{count} canciones'**
  String songsCount(int count);

  /// No description provided for @songsCountWithArtist.
  ///
  /// In es, this message translates to:
  /// **'{count} canciones · {artist}'**
  String songsCountWithArtist(int count, String artist);

  /// No description provided for @tracksCount.
  ///
  /// In es, this message translates to:
  /// **'{count} pistas'**
  String tracksCount(int count);

  /// No description provided for @playAlbum.
  ///
  /// In es, this message translates to:
  /// **'Reproducir álbum'**
  String get playAlbum;

  /// No description provided for @addAlbumToPlaylist.
  ///
  /// In es, this message translates to:
  /// **'Añadir álbum a una lista'**
  String get addAlbumToPlaylist;

  /// No description provided for @createNewPlaylist.
  ///
  /// In es, this message translates to:
  /// **'Crear nueva lista'**
  String get createNewPlaylist;

  /// No description provided for @albumAddedToPlaylist.
  ///
  /// In es, this message translates to:
  /// **'Álbum añadido a la lista'**
  String get albumAddedToPlaylist;

  /// No description provided for @addedNext.
  ///
  /// In es, this message translates to:
  /// **'Añadido a continuación'**
  String get addedNext;

  /// No description provided for @addedToQueue.
  ///
  /// In es, this message translates to:
  /// **'Añadido a la cola'**
  String get addedToQueue;

  /// No description provided for @removedFromPlaylist.
  ///
  /// In es, this message translates to:
  /// **'Quitada de la lista'**
  String get removedFromPlaylist;

  /// No description provided for @removeFromThisPlaylist.
  ///
  /// In es, this message translates to:
  /// **'Quitar de esta lista'**
  String get removeFromThisPlaylist;

  /// No description provided for @addToFavorites.
  ///
  /// In es, this message translates to:
  /// **'Añadir a favoritos'**
  String get addToFavorites;

  /// No description provided for @removeFromFavorites.
  ///
  /// In es, this message translates to:
  /// **'Quitar de favoritos'**
  String get removeFromFavorites;

  /// No description provided for @addToPlaylist.
  ///
  /// In es, this message translates to:
  /// **'Añadir a una lista'**
  String get addToPlaylist;

  /// No description provided for @songDetails.
  ///
  /// In es, this message translates to:
  /// **'Detalles de la canción'**
  String get songDetails;

  /// No description provided for @deleteFromDevice.
  ///
  /// In es, this message translates to:
  /// **'Eliminar del dispositivo'**
  String get deleteFromDevice;

  /// No description provided for @createPlaylistLabel.
  ///
  /// In es, this message translates to:
  /// **'Crear lista'**
  String get createPlaylistLabel;

  /// No description provided for @chooseNewPlaylistName.
  ///
  /// In es, this message translates to:
  /// **'Elige un nombre nuevo para la lista.'**
  String get chooseNewPlaylistName;

  /// No description provided for @addAction.
  ///
  /// In es, this message translates to:
  /// **'Añadir'**
  String get addAction;

  /// No description provided for @playlistOptionsTooltip.
  ///
  /// In es, this message translates to:
  /// **'Opciones de la lista'**
  String get playlistOptionsTooltip;

  /// No description provided for @changeCover.
  ///
  /// In es, this message translates to:
  /// **'Cambiar carátula'**
  String get changeCover;

  /// No description provided for @deletePlaylist.
  ///
  /// In es, this message translates to:
  /// **'Eliminar lista'**
  String get deletePlaylist;

  /// No description provided for @playlistMissingCount.
  ///
  /// In es, this message translates to:
  /// **'{count} canciones no disponibles en esta carpeta'**
  String playlistMissingCount(int count);

  /// No description provided for @playlistMissingSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Se conservan por si vuelves a la carpeta anterior.'**
  String get playlistMissingSubtitle;

  /// No description provided for @removeAction.
  ///
  /// In es, this message translates to:
  /// **'Quitar'**
  String get removeAction;

  /// No description provided for @savedAutomaticPlaylist.
  ///
  /// In es, this message translates to:
  /// **'Lista automática guardada'**
  String get savedAutomaticPlaylist;

  /// No description provided for @localPlaylistLabel.
  ///
  /// In es, this message translates to:
  /// **'LISTA LOCAL'**
  String get localPlaylistLabel;

  /// No description provided for @playlistDescription.
  ///
  /// In es, this message translates to:
  /// **'{count} canciones · {minutes} min'**
  String playlistDescription(int count, int minutes);

  /// No description provided for @playlistDescriptionMissing.
  ///
  /// In es, this message translates to:
  /// **'{count} canciones · {minutes} min · {missing} no disponibles'**
  String playlistDescriptionMissing(int count, int minutes, int missing);

  /// No description provided for @mixActive.
  ///
  /// In es, this message translates to:
  /// **'Mix activo'**
  String get mixActive;

  /// No description provided for @enableMix.
  ///
  /// In es, this message translates to:
  /// **'Activar mix'**
  String get enableMix;

  /// No description provided for @playlistEmptyOutsideFolder.
  ///
  /// In es, this message translates to:
  /// **'Las canciones de esta lista están fuera de la carpeta actual.'**
  String get playlistEmptyOutsideFolder;

  /// No description provided for @playlistEmptyAddFromLibrary.
  ///
  /// In es, this message translates to:
  /// **'Añade canciones desde el menú de la biblioteca.'**
  String get playlistEmptyAddFromLibrary;

  /// No description provided for @createPlaylistEmpty.
  ///
  /// In es, this message translates to:
  /// **'Crea una lista para reunir tu música.'**
  String get createPlaylistEmpty;

  /// No description provided for @playlistAvailableCount.
  ///
  /// In es, this message translates to:
  /// **'{count} disponibles'**
  String playlistAvailableCount(int count);

  /// No description provided for @playlistAvailableCountMissing.
  ///
  /// In es, this message translates to:
  /// **'{count} disponibles · {missing} no disponibles'**
  String playlistAvailableCountMissing(int count, int missing);

  /// No description provided for @deletePlaylistConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar «{name}»? Las canciones seguirán en tu dispositivo y en tu biblioteca.'**
  String deletePlaylistConfirm(String name);

  /// No description provided for @mixSavedSnack.
  ///
  /// In es, this message translates to:
  /// **'Mix guardado en Biblioteca → Listas'**
  String get mixSavedSnack;

  /// No description provided for @viewPlaylist.
  ///
  /// In es, this message translates to:
  /// **'Ver lista'**
  String get viewPlaylist;

  /// No description provided for @deleteFromDeviceTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar del dispositivo?'**
  String get deleteFromDeviceTitle;

  /// No description provided for @deleteFromDeviceConfirm.
  ///
  /// In es, this message translates to:
  /// **'Se borrará el archivo de «{title}» y se quitará de favoritos y listas. Esta acción no se puede deshacer.'**
  String deleteFromDeviceConfirm(String title);

  /// No description provided for @deleteFileButton.
  ///
  /// In es, this message translates to:
  /// **'Eliminar archivo'**
  String get deleteFileButton;

  /// No description provided for @newPlaylistTitle.
  ///
  /// In es, this message translates to:
  /// **'Nueva lista'**
  String get newPlaylistTitle;

  /// No description provided for @nameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get nameLabel;

  /// No description provided for @createAction.
  ///
  /// In es, this message translates to:
  /// **'Crear'**
  String get createAction;

  /// No description provided for @chooseOwnImage.
  ///
  /// In es, this message translates to:
  /// **'Elegir imagen propia'**
  String get chooseOwnImage;

  /// No description provided for @useAutomaticMosaic.
  ///
  /// In es, this message translates to:
  /// **'Usar mosaico automático'**
  String get useAutomaticMosaic;

  /// No description provided for @imageMaxSizeError.
  ///
  /// In es, this message translates to:
  /// **'Elige una imagen de hasta 8 MB.'**
  String get imageMaxSizeError;

  /// No description provided for @imageTooManyPixelsError.
  ///
  /// In es, this message translates to:
  /// **'La imagen tiene demasiados píxeles.'**
  String get imageTooManyPixelsError;

  /// No description provided for @imageSaveError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar la imagen.'**
  String get imageSaveError;

  /// No description provided for @backToAlbums.
  ///
  /// In es, this message translates to:
  /// **'Volver a álbumes'**
  String get backToAlbums;

  /// No description provided for @albumOptionsTooltip.
  ///
  /// In es, this message translates to:
  /// **'Opciones del álbum'**
  String get albumOptionsTooltip;

  /// No description provided for @localAlbumLabel.
  ///
  /// In es, this message translates to:
  /// **'ÁLBUM LOCAL'**
  String get localAlbumLabel;

  /// No description provided for @variousArtists.
  ///
  /// In es, this message translates to:
  /// **'Varios artistas'**
  String get variousArtists;

  /// No description provided for @albumDescriptionKnown.
  ///
  /// In es, this message translates to:
  /// **'{count} canciones · {duration} conocidos'**
  String albumDescriptionKnown(int count, String duration);

  /// No description provided for @albumTrackCount.
  ///
  /// In es, this message translates to:
  /// **'{count} canciones'**
  String albumTrackCount(int count);

  /// No description provided for @currentQueueTab.
  ///
  /// In es, this message translates to:
  /// **'Cola en curso'**
  String get currentQueueTab;

  /// No description provided for @albumTracksTab.
  ///
  /// In es, this message translates to:
  /// **'Pistas del álbum'**
  String get albumTracksTab;

  /// No description provided for @albumNoMatchingTracks.
  ///
  /// In es, this message translates to:
  /// **'No hay canciones que coincidan en este álbum.'**
  String get albumNoMatchingTracks;

  /// No description provided for @albumQueueEmpty.
  ///
  /// In es, this message translates to:
  /// **'La cola está vacía. Reproduce el álbum para comenzar.'**
  String get albumQueueEmpty;

  /// No description provided for @noIndexedMusicBadge.
  ///
  /// In es, this message translates to:
  /// **'● Sin música indexada · 0 pistas'**
  String get noIndexedMusicBadge;

  /// No description provided for @emptyLibraryTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu biblioteca está en silencio'**
  String get emptyLibraryTitle;

  /// No description provided for @emptyLibrarySubtitle.
  ///
  /// In es, this message translates to:
  /// **'RP Music reproduce los archivos de audio locales almacenados en tu dispositivo sin necesidad de conexión ni cuentas.'**
  String get emptyLibrarySubtitle;

  /// No description provided for @openingFolder.
  ///
  /// In es, this message translates to:
  /// **'Abriendo carpeta…'**
  String get openingFolder;

  /// No description provided for @scanDevice.
  ///
  /// In es, this message translates to:
  /// **'Escanear dispositivo'**
  String get scanDevice;

  /// No description provided for @subfoldersIncludedNote.
  ///
  /// In es, this message translates to:
  /// **'Incluiremos también sus subcarpetas.'**
  String get subfoldersIncludedNote;

  /// No description provided for @suggestedQuickPaths.
  ///
  /// In es, this message translates to:
  /// **'RUTAS RÁPIDAS SUGERIDAS'**
  String get suggestedQuickPaths;

  /// No description provided for @commonFolder.
  ///
  /// In es, this message translates to:
  /// **'Carpeta común'**
  String get commonFolder;

  /// No description provided for @sdCard.
  ///
  /// In es, this message translates to:
  /// **'Memoria SD'**
  String get sdCard;

  /// No description provided for @chooseIfAvailable.
  ///
  /// In es, this message translates to:
  /// **'Elegir si está disponible'**
  String get chooseIfAvailable;

  /// No description provided for @welcomeTitle1.
  ///
  /// In es, this message translates to:
  /// **'Tu música, a tu manera'**
  String get welcomeTitle1;

  /// No description provided for @welcomeDesc1.
  ///
  /// In es, this message translates to:
  /// **'Escucha tus archivos en RP Music sin cuenta ni conexión.'**
  String get welcomeDesc1;

  /// No description provided for @welcomeTitle2.
  ///
  /// In es, this message translates to:
  /// **'Elige dónde buscar música'**
  String get welcomeTitle2;

  /// No description provided for @welcomeDesc2.
  ///
  /// In es, this message translates to:
  /// **'Elige una carpeta de música o busca el audio compatible del dispositivo.'**
  String get welcomeDesc2;

  /// No description provided for @welcomeTitle3.
  ///
  /// In es, this message translates to:
  /// **'Controles a mano'**
  String get welcomeTitle3;

  /// No description provided for @welcomeDesc3.
  ///
  /// In es, this message translates to:
  /// **'Activa las notificaciones de reproducción para acceder a los controles desde Android. Puedes decidirlo después en Ajustes.'**
  String get welcomeDesc3;

  /// No description provided for @welcomeTitle4.
  ///
  /// In es, this message translates to:
  /// **'Dale al play'**
  String get welcomeTitle4;

  /// No description provided for @welcomeDesc4.
  ///
  /// In es, this message translates to:
  /// **'Toca una canción en Biblioteca y abre el reproductor desde la barra inferior. Desde ahí puedes ver la cola, seguir la letra o ajustar el sonido.'**
  String get welcomeDesc4;

  /// No description provided for @changeFolder.
  ///
  /// In es, this message translates to:
  /// **'Cambiar carpeta'**
  String get changeFolder;

  /// No description provided for @libraryReadyCount.
  ///
  /// In es, this message translates to:
  /// **'Biblioteca lista · {count} canciones'**
  String libraryReadyCount(int count);

  /// No description provided for @notificationsEnabled.
  ///
  /// In es, this message translates to:
  /// **'Notificaciones activadas'**
  String get notificationsEnabled;

  /// No description provided for @allowNotifications.
  ///
  /// In es, this message translates to:
  /// **'Permitir notificaciones'**
  String get allowNotifications;

  /// No description provided for @stepOfTotal.
  ///
  /// In es, this message translates to:
  /// **'Paso {step} de {total}'**
  String stepOfTotal(int step, int total);

  /// No description provided for @openLibrary.
  ///
  /// In es, this message translates to:
  /// **'Abrir biblioteca'**
  String get openLibrary;

  /// No description provided for @chooseLater.
  ///
  /// In es, this message translates to:
  /// **'Elegir más tarde'**
  String get chooseLater;

  /// No description provided for @continueAction.
  ///
  /// In es, this message translates to:
  /// **'Continuar'**
  String get continueAction;

  /// No description provided for @openPlayerTooltip.
  ///
  /// In es, this message translates to:
  /// **'Abrir reproductor'**
  String get openPlayerTooltip;

  /// No description provided for @nowPlayingTitle.
  ///
  /// In es, this message translates to:
  /// **'Ahora suena'**
  String get nowPlayingTitle;

  /// No description provided for @minimizePlayerLabel.
  ///
  /// In es, this message translates to:
  /// **'Minimizar reproductor'**
  String get minimizePlayerLabel;

  /// No description provided for @showNavigationTooltip.
  ///
  /// In es, this message translates to:
  /// **'Mostrar navegación'**
  String get showNavigationTooltip;

  /// No description provided for @audioOutput.
  ///
  /// In es, this message translates to:
  /// **'Salida de audio'**
  String get audioOutput;

  /// No description provided for @changeAudioOutputTooltip.
  ///
  /// In es, this message translates to:
  /// **'Cambiar salida de audio'**
  String get changeAudioOutputTooltip;

  /// No description provided for @soundSettings.
  ///
  /// In es, this message translates to:
  /// **'Ajustes de sonido'**
  String get soundSettings;

  /// No description provided for @bluetoothDevices.
  ///
  /// In es, this message translates to:
  /// **'Dispositivos Bluetooth'**
  String get bluetoothDevices;

  /// No description provided for @audioOutputChangeFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cambiar la salida de audio.'**
  String get audioOutputChangeFailed;

  /// No description provided for @windowsSoundSettingsHint.
  ///
  /// In es, this message translates to:
  /// **'Abre Sistema > Sonido para cambiar la salida.'**
  String get windowsSoundSettingsHint;

  /// No description provided for @lyrics.
  ///
  /// In es, this message translates to:
  /// **'Letras'**
  String get lyrics;

  /// No description provided for @queue.
  ///
  /// In es, this message translates to:
  /// **'Cola'**
  String get queue;

  /// No description provided for @volume.
  ///
  /// In es, this message translates to:
  /// **'Volumen'**
  String get volume;

  /// No description provided for @mute.
  ///
  /// In es, this message translates to:
  /// **'Silenciar'**
  String get mute;

  /// No description provided for @unmute.
  ///
  /// In es, this message translates to:
  /// **'Activar sonido'**
  String get unmute;

  /// No description provided for @volumePercentSemantic.
  ///
  /// In es, this message translates to:
  /// **'Volumen {percent} por ciento'**
  String volumePercentSemantic(int percent);

  /// No description provided for @playerOptionsTooltip.
  ///
  /// In es, this message translates to:
  /// **'Opciones del reproductor'**
  String get playerOptionsTooltip;

  /// No description provided for @goToAlbum.
  ///
  /// In es, this message translates to:
  /// **'Ir al álbum'**
  String get goToAlbum;

  /// No description provided for @equalizer.
  ///
  /// In es, this message translates to:
  /// **'Ecualizador'**
  String get equalizer;

  /// No description provided for @shareSong.
  ///
  /// In es, this message translates to:
  /// **'Compartir canción'**
  String get shareSong;

  /// No description provided for @shareSongFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo compartir la canción.'**
  String get shareSongFailed;

  /// No description provided for @sleepTimer.
  ///
  /// In es, this message translates to:
  /// **'Temporizador de apagado'**
  String get sleepTimer;

  /// No description provided for @sleepTimerRemaining.
  ///
  /// In es, this message translates to:
  /// **'Restan {minutes} min'**
  String sleepTimerRemaining(int minutes);

  /// No description provided for @minutesShort.
  ///
  /// In es, this message translates to:
  /// **'{minutes} min'**
  String minutesShort(int minutes);

  /// No description provided for @cancelTimer.
  ///
  /// In es, this message translates to:
  /// **'Cancelar temporizador'**
  String get cancelTimer;

  /// No description provided for @timerCancelled.
  ///
  /// In es, this message translates to:
  /// **'Temporizador cancelado'**
  String get timerCancelled;

  /// No description provided for @timerPausedInMinutes.
  ///
  /// In es, this message translates to:
  /// **'La música se pausará en {minutes} min'**
  String timerPausedInMinutes(int minutes);

  /// No description provided for @detailTitle.
  ///
  /// In es, this message translates to:
  /// **'Título'**
  String get detailTitle;

  /// No description provided for @detailArtists.
  ///
  /// In es, this message translates to:
  /// **'Artistas'**
  String get detailArtists;

  /// No description provided for @detailAlbum.
  ///
  /// In es, this message translates to:
  /// **'Álbum'**
  String get detailAlbum;

  /// No description provided for @detailSource.
  ///
  /// In es, this message translates to:
  /// **'Fuente'**
  String get detailSource;

  /// No description provided for @detailFormat.
  ///
  /// In es, this message translates to:
  /// **'Formato'**
  String get detailFormat;

  /// No description provided for @detailDuration.
  ///
  /// In es, this message translates to:
  /// **'Duración'**
  String get detailDuration;

  /// No description provided for @detailTrack.
  ///
  /// In es, this message translates to:
  /// **'Pista'**
  String get detailTrack;

  /// No description provided for @detailDisc.
  ///
  /// In es, this message translates to:
  /// **'Disco'**
  String get detailDisc;

  /// No description provided for @detailSize.
  ///
  /// In es, this message translates to:
  /// **'Tamaño'**
  String get detailSize;

  /// No description provided for @detailLocation.
  ///
  /// In es, this message translates to:
  /// **'Ubicación'**
  String get detailLocation;

  /// No description provided for @closeQueue.
  ///
  /// In es, this message translates to:
  /// **'Cerrar cola'**
  String get closeQueue;

  /// No description provided for @recentlyPlayed.
  ///
  /// In es, this message translates to:
  /// **'Escuchadas recientemente'**
  String get recentlyPlayed;

  /// No description provided for @editMix.
  ///
  /// In es, this message translates to:
  /// **'Editar mezcla'**
  String get editMix;

  /// No description provided for @shuffleEnabled.
  ///
  /// In es, this message translates to:
  /// **'Aleatorio activado'**
  String get shuffleEnabled;

  /// No description provided for @unlockOrder.
  ///
  /// In es, this message translates to:
  /// **'Desbloquear orden'**
  String get unlockOrder;

  /// No description provided for @lockOrder.
  ///
  /// In es, this message translates to:
  /// **'Bloquear orden'**
  String get lockOrder;

  /// No description provided for @disableQueueRepeat.
  ///
  /// In es, this message translates to:
  /// **'Desactivar repetición de la cola'**
  String get disableQueueRepeat;

  /// No description provided for @repeatQueueForever.
  ///
  /// In es, this message translates to:
  /// **'Repetir cola infinitamente'**
  String get repeatQueueForever;

  /// No description provided for @shuffleQueue.
  ///
  /// In es, this message translates to:
  /// **'Mezclar cola'**
  String get shuffleQueue;

  /// No description provided for @clearPending.
  ///
  /// In es, this message translates to:
  /// **'Vaciar pendientes'**
  String get clearPending;

  /// No description provided for @playingNowArtist.
  ///
  /// In es, this message translates to:
  /// **'Sonando ahora · {artist}'**
  String playingNowArtist(String artist);

  /// No description provided for @upNext.
  ///
  /// In es, this message translates to:
  /// **'A continuación'**
  String get upNext;

  /// No description provided for @noPendingSongs.
  ///
  /// In es, this message translates to:
  /// **'No hay canciones pendientes'**
  String get noPendingSongs;

  /// No description provided for @moveNext.
  ///
  /// In es, this message translates to:
  /// **'Mover a continuación'**
  String get moveNext;

  /// No description provided for @moveUp.
  ///
  /// In es, this message translates to:
  /// **'Subir'**
  String get moveUp;

  /// No description provided for @moveDown.
  ///
  /// In es, this message translates to:
  /// **'Bajar'**
  String get moveDown;

  /// No description provided for @removeFromQueue.
  ///
  /// In es, this message translates to:
  /// **'Quitar de la cola'**
  String get removeFromQueue;

  /// No description provided for @songRemovedFromQueue.
  ///
  /// In es, this message translates to:
  /// **'Canción quitada'**
  String get songRemovedFromQueue;

  /// No description provided for @dragToReorder.
  ///
  /// In es, this message translates to:
  /// **'Arrastra para reordenar'**
  String get dragToReorder;

  /// No description provided for @removedFromFavorites.
  ///
  /// In es, this message translates to:
  /// **'Quitada de favoritos'**
  String get removedFromFavorites;

  /// No description provided for @eqBasic.
  ///
  /// In es, this message translates to:
  /// **'Básico'**
  String get eqBasic;

  /// No description provided for @eqAdvanced.
  ///
  /// In es, this message translates to:
  /// **'Avanzado'**
  String get eqAdvanced;

  /// No description provided for @eqUnavailable.
  ///
  /// In es, this message translates to:
  /// **'El ecualizador no está disponible en este dispositivo.'**
  String get eqUnavailable;

  /// No description provided for @eqOpenSongForBands.
  ///
  /// In es, this message translates to:
  /// **'Abre una canción para cargar las bandas.'**
  String get eqOpenSongForBands;

  /// No description provided for @eqDeviceNoGain.
  ///
  /// In es, this message translates to:
  /// **'El dispositivo no permite ajustar la ganancia de las bandas.'**
  String get eqDeviceNoGain;

  /// No description provided for @eqPresets.
  ///
  /// In es, this message translates to:
  /// **'Preajustes'**
  String get eqPresets;

  /// No description provided for @eqPresetFlat.
  ///
  /// In es, this message translates to:
  /// **'Plano'**
  String get eqPresetFlat;

  /// No description provided for @eqPresetBass.
  ///
  /// In es, this message translates to:
  /// **'Graves'**
  String get eqPresetBass;

  /// No description provided for @eqPresetVocals.
  ///
  /// In es, this message translates to:
  /// **'Voces'**
  String get eqPresetVocals;

  /// No description provided for @eqPresetTreble.
  ///
  /// In es, this message translates to:
  /// **'Agudos'**
  String get eqPresetTreble;

  /// No description provided for @eqBassLevel.
  ///
  /// In es, this message translates to:
  /// **'Nivel de graves'**
  String get eqBassLevel;

  /// No description provided for @eqTrebleLevel.
  ///
  /// In es, this message translates to:
  /// **'Nivel de agudos'**
  String get eqTrebleLevel;

  /// No description provided for @eqAndroidBandsNote.
  ///
  /// In es, this message translates to:
  /// **'La curva se adapta a las bandas del ecualizador de Android. Los filtros paramétricos y los efectos adicionales no están disponibles.'**
  String get eqAndroidBandsNote;

  /// No description provided for @eqPreamp.
  ///
  /// In es, this message translates to:
  /// **'Preamplificación'**
  String get eqPreamp;

  /// No description provided for @eqStereoBalance.
  ///
  /// In es, this message translates to:
  /// **'Balance estéreo'**
  String get eqStereoBalance;

  /// No description provided for @eqBalanceCenter.
  ///
  /// In es, this message translates to:
  /// **'Centro'**
  String get eqBalanceCenter;

  /// No description provided for @eqBalanceLeft.
  ///
  /// In es, this message translates to:
  /// **'{percent}% izq.'**
  String eqBalanceLeft(int percent);

  /// No description provided for @eqBalanceRight.
  ///
  /// In es, this message translates to:
  /// **'{percent}% der.'**
  String eqBalanceRight(int percent);

  /// No description provided for @eqPeakLimiter.
  ///
  /// In es, this message translates to:
  /// **'Limitador de picos'**
  String get eqPeakLimiter;

  /// No description provided for @eqNoDynamics.
  ///
  /// In es, this message translates to:
  /// **'Esta compilación no dispone de preamplificación, balance ni limitador.'**
  String get eqNoDynamics;

  /// No description provided for @eqParametricFilters.
  ///
  /// In es, this message translates to:
  /// **'Filtros paramétricos'**
  String get eqParametricFilters;

  /// No description provided for @eqRemoveFilter.
  ///
  /// In es, this message translates to:
  /// **'Quitar filtro'**
  String get eqRemoveFilter;

  /// No description provided for @eqAddFilter.
  ///
  /// In es, this message translates to:
  /// **'Añadir filtro'**
  String get eqAddFilter;

  /// No description provided for @eqSavedProfiles.
  ///
  /// In es, this message translates to:
  /// **'Perfiles guardados'**
  String get eqSavedProfiles;

  /// No description provided for @eqProfileOptions.
  ///
  /// In es, this message translates to:
  /// **'Opciones de {name}'**
  String eqProfileOptions(String name);

  /// No description provided for @eqExport.
  ///
  /// In es, this message translates to:
  /// **'Exportar'**
  String get eqExport;

  /// No description provided for @eqSaveProfile.
  ///
  /// In es, this message translates to:
  /// **'Guardar perfil'**
  String get eqSaveProfile;

  /// No description provided for @eqImportProfile.
  ///
  /// In es, this message translates to:
  /// **'Importar perfil'**
  String get eqImportProfile;

  /// No description provided for @eqProfileName.
  ///
  /// In es, this message translates to:
  /// **'Nombre del perfil'**
  String get eqProfileName;

  /// No description provided for @eqProfileTooLarge.
  ///
  /// In es, this message translates to:
  /// **'El archivo del perfil es demasiado grande.'**
  String get eqProfileTooLarge;

  /// No description provided for @eqOperationFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo completar la operación del ecualizador.'**
  String get eqOperationFailed;

  /// No description provided for @eqFilterValueRange.
  ///
  /// In es, this message translates to:
  /// **'Introduce un valor entre {min} y {max}.'**
  String eqFilterValueRange(double min, double max);

  /// No description provided for @eqParametricFilter.
  ///
  /// In es, this message translates to:
  /// **'Filtro paramétrico'**
  String get eqParametricFilter;

  /// No description provided for @eqFrequencyHz.
  ///
  /// In es, this message translates to:
  /// **'Frecuencia (Hz)'**
  String get eqFrequencyHz;

  /// No description provided for @eqGainDb.
  ///
  /// In es, this message translates to:
  /// **'Ganancia (dB)'**
  String get eqGainDb;

  /// No description provided for @eqQFactor.
  ///
  /// In es, this message translates to:
  /// **'Factor Q · ancho de banda'**
  String get eqQFactor;

  /// No description provided for @profile.
  ///
  /// In es, this message translates to:
  /// **'Perfil'**
  String get profile;

  /// No description provided for @profileCardSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Tu perfil, estadísticas y RP Rewind'**
  String get profileCardSubtitle;

  /// No description provided for @editProfile.
  ///
  /// In es, this message translates to:
  /// **'Editar perfil'**
  String get editProfile;

  /// No description provided for @yourProfile.
  ///
  /// In es, this message translates to:
  /// **'Tu perfil'**
  String get yourProfile;

  /// No description provided for @addPhoto.
  ///
  /// In es, this message translates to:
  /// **'Añadir foto'**
  String get addPhoto;

  /// No description provided for @changePhoto.
  ///
  /// In es, this message translates to:
  /// **'Cambiar foto'**
  String get changePhoto;

  /// No description provided for @removePhoto.
  ///
  /// In es, this message translates to:
  /// **'Quitar foto'**
  String get removePhoto;

  /// No description provided for @usernameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre de usuario'**
  String get usernameLabel;

  /// No description provided for @profileLocalNotice.
  ///
  /// In es, this message translates to:
  /// **'Tu perfil se guarda en este dispositivo.'**
  String get profileLocalNotice;

  /// No description provided for @saveProfile.
  ///
  /// In es, this message translates to:
  /// **'Guardar perfil'**
  String get saveProfile;

  /// No description provided for @profileInvalidImage.
  ///
  /// In es, this message translates to:
  /// **'Elige una imagen válida de hasta 12 MB.'**
  String get profileInvalidImage;

  /// No description provided for @profileSaveFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar el perfil.'**
  String get profileSaveFailed;

  /// No description provided for @noListensYet.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay escuchas registradas.'**
  String get noListensYet;

  /// No description provided for @statsWelcome.
  ///
  /// In es, this message translates to:
  /// **'Bienvenido a tus estadísticas'**
  String get statsWelcome;

  /// No description provided for @statsWelcomeUser.
  ///
  /// In es, this message translates to:
  /// **'Bienvenido a tus estadísticas, {name}'**
  String statsWelcomeUser(String name);

  /// No description provided for @playbackTimeSection.
  ///
  /// In es, this message translates to:
  /// **'Tiempo de reproducción'**
  String get playbackTimeSection;

  /// No description provided for @today.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get today;

  /// No description provided for @thisWeek.
  ///
  /// In es, this message translates to:
  /// **'Esta semana'**
  String get thisWeek;

  /// No description provided for @thisMonth.
  ///
  /// In es, this message translates to:
  /// **'Este mes'**
  String get thisMonth;

  /// No description provided for @yourActivitySection.
  ///
  /// In es, this message translates to:
  /// **'Tu actividad'**
  String get yourActivitySection;

  /// No description provided for @period.
  ///
  /// In es, this message translates to:
  /// **'Periodo'**
  String get period;

  /// No description provided for @last7Days.
  ///
  /// In es, this message translates to:
  /// **'Últimos 7 días'**
  String get last7Days;

  /// No description provided for @last30Days.
  ///
  /// In es, this message translates to:
  /// **'Últimos 30 días'**
  String get last30Days;

  /// No description provided for @allHistory.
  ///
  /// In es, this message translates to:
  /// **'Todo el historial'**
  String get allHistory;

  /// No description provided for @listensCount.
  ///
  /// In es, this message translates to:
  /// **'{count} escuchas'**
  String listensCount(int count);

  /// No description provided for @differentSongsCount.
  ///
  /// In es, this message translates to:
  /// **'{count} canciones diferentes'**
  String differentSongsCount(int count);

  /// No description provided for @currentStreak.
  ///
  /// In es, this message translates to:
  /// **'Racha actual'**
  String get currentStreak;

  /// No description provided for @longestStreak.
  ///
  /// In es, this message translates to:
  /// **'Racha más larga'**
  String get longestStreak;

  /// No description provided for @streakOneDay.
  ///
  /// In es, this message translates to:
  /// **'1 día'**
  String get streakOneDay;

  /// No description provided for @streakManyDays.
  ///
  /// In es, this message translates to:
  /// **'{days} días'**
  String streakManyDays(int days);

  /// No description provided for @monthlyActivity.
  ///
  /// In es, this message translates to:
  /// **'Actividad por mes'**
  String get monthlyActivity;

  /// No description provided for @dailyActivity.
  ///
  /// In es, this message translates to:
  /// **'Actividad diaria'**
  String get dailyActivity;

  /// No description provided for @noActivityYet.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay actividad registrada.'**
  String get noActivityYet;

  /// No description provided for @listensForBucket.
  ///
  /// In es, this message translates to:
  /// **'Escuchas de {label}'**
  String listensForBucket(String label);

  /// No description provided for @top5Songs.
  ///
  /// In es, this message translates to:
  /// **'Top 5 de canciones'**
  String get top5Songs;

  /// No description provided for @oldListensHistoryNote.
  ///
  /// In es, this message translates to:
  /// **'Las escuchas antiguas sin detalle diario aparecen en el ranking de Todo el historial.'**
  String get oldListensHistoryNote;

  /// No description provided for @noListensRecorded.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay escuchas registradas'**
  String get noListensRecorded;

  /// No description provided for @songCountThresholdNote.
  ///
  /// In es, this message translates to:
  /// **'Una canción cuenta al escuchar más de 30 segundos.'**
  String get songCountThresholdNote;

  /// No description provided for @top5Artists.
  ///
  /// In es, this message translates to:
  /// **'Top 5 de artistas'**
  String get top5Artists;

  /// No description provided for @noArtistsInPeriod.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay artistas en este periodo.'**
  String get noArtistsInPeriod;

  /// No description provided for @listeningHabits.
  ///
  /// In es, this message translates to:
  /// **'Hábitos de escucha'**
  String get listeningHabits;

  /// No description provided for @noListeningTimeYet.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay tiempo de escucha registrado'**
  String get noListeningTimeYet;

  /// No description provided for @favoriteDay.
  ///
  /// In es, this message translates to:
  /// **'Día favorito'**
  String get favoriteDay;

  /// No description provided for @mostIntenseDay.
  ///
  /// In es, this message translates to:
  /// **'Tu día más intenso'**
  String get mostIntenseDay;

  /// No description provided for @averagePerListeningDay.
  ///
  /// In es, this message translates to:
  /// **'Promedio por día de escucha'**
  String get averagePerListeningDay;

  /// No description provided for @weekdayMonShort.
  ///
  /// In es, this message translates to:
  /// **'lun'**
  String get weekdayMonShort;

  /// No description provided for @weekdayTueShort.
  ///
  /// In es, this message translates to:
  /// **'mar'**
  String get weekdayTueShort;

  /// No description provided for @weekdayWedShort.
  ///
  /// In es, this message translates to:
  /// **'mié'**
  String get weekdayWedShort;

  /// No description provided for @weekdayThuShort.
  ///
  /// In es, this message translates to:
  /// **'jue'**
  String get weekdayThuShort;

  /// No description provided for @weekdayFriShort.
  ///
  /// In es, this message translates to:
  /// **'vie'**
  String get weekdayFriShort;

  /// No description provided for @weekdaySatShort.
  ///
  /// In es, this message translates to:
  /// **'sáb'**
  String get weekdaySatShort;

  /// No description provided for @weekdaySunShort.
  ///
  /// In es, this message translates to:
  /// **'dom'**
  String get weekdaySunShort;

  /// No description provided for @weekdayMon.
  ///
  /// In es, this message translates to:
  /// **'Lunes'**
  String get weekdayMon;

  /// No description provided for @weekdayTue.
  ///
  /// In es, this message translates to:
  /// **'Martes'**
  String get weekdayTue;

  /// No description provided for @weekdayWed.
  ///
  /// In es, this message translates to:
  /// **'Miércoles'**
  String get weekdayWed;

  /// No description provided for @weekdayThu.
  ///
  /// In es, this message translates to:
  /// **'Jueves'**
  String get weekdayThu;

  /// No description provided for @weekdayFri.
  ///
  /// In es, this message translates to:
  /// **'Viernes'**
  String get weekdayFri;

  /// No description provided for @weekdaySat.
  ///
  /// In es, this message translates to:
  /// **'Sábado'**
  String get weekdaySat;

  /// No description provided for @weekdaySun.
  ///
  /// In es, this message translates to:
  /// **'Domingo'**
  String get weekdaySun;

  /// No description provided for @durationHoursMinutes.
  ///
  /// In es, this message translates to:
  /// **'{hours} h {minutes} min'**
  String durationHoursMinutes(int hours, int minutes);

  /// No description provided for @durationMinutesSeconds.
  ///
  /// In es, this message translates to:
  /// **'{minutes} min {seconds} s'**
  String durationMinutesSeconds(int minutes, int seconds);

  /// No description provided for @durationSeconds.
  ///
  /// In es, this message translates to:
  /// **'{seconds} s'**
  String durationSeconds(int seconds);

  /// No description provided for @listeningHistorySection.
  ///
  /// In es, this message translates to:
  /// **'Historial de escucha'**
  String get listeningHistorySection;

  /// No description provided for @saveBackup.
  ///
  /// In es, this message translates to:
  /// **'Guardar copia'**
  String get saveBackup;

  /// No description provided for @saveBackupSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Elige dónde guardar el archivo JSON. También puedes subirlo a Drive.'**
  String get saveBackupSubtitle;

  /// No description provided for @restoreBackup.
  ///
  /// In es, this message translates to:
  /// **'Restaurar copia'**
  String get restoreBackup;

  /// No description provided for @restoreBackupSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Selecciona un archivo de estadísticas de RP Music.'**
  String get restoreBackupSubtitle;

  /// No description provided for @backupIncompatible.
  ///
  /// In es, this message translates to:
  /// **'La copia es incompatible, está dañada o supera los 32 MB.'**
  String get backupIncompatible;

  /// No description provided for @operationFailedTryAgain.
  ///
  /// In es, this message translates to:
  /// **'No se pudo completar la operación. Inténtalo de nuevo.'**
  String get operationFailedTryAgain;

  /// No description provided for @backupExceeds32Mb.
  ///
  /// In es, this message translates to:
  /// **'La copia supera los 32 MB.'**
  String get backupExceeds32Mb;

  /// No description provided for @backupSaved.
  ///
  /// In es, this message translates to:
  /// **'Copia de estadísticas guardada.'**
  String get backupSaved;

  /// No description provided for @restoreStatsTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Restaurar estadísticas?'**
  String get restoreStatsTitle;

  /// No description provided for @restoreStatsConfirm.
  ///
  /// In es, this message translates to:
  /// **'La copia sustituirá el historial de escucha de este dispositivo.'**
  String get restoreStatsConfirm;

  /// No description provided for @restoreAction.
  ///
  /// In es, this message translates to:
  /// **'Restaurar'**
  String get restoreAction;

  /// No description provided for @statsRestored.
  ///
  /// In es, this message translates to:
  /// **'Estadísticas restauradas.'**
  String get statsRestored;

  /// No description provided for @rewindTitle.
  ///
  /// In es, this message translates to:
  /// **'RP Rewind'**
  String get rewindTitle;

  /// No description provided for @rewindArrivesDec31.
  ///
  /// In es, this message translates to:
  /// **'Tu Rewind llega el 31 de diciembre'**
  String get rewindArrivesDec31;

  /// No description provided for @rewindNotAvailableYet.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay un Rewind disponible'**
  String get rewindNotAvailableYet;

  /// No description provided for @rewindLocalNote.
  ///
  /// In es, this message translates to:
  /// **'Tu resumen se prepara con las escuchas guardadas en este dispositivo.'**
  String get rewindLocalNote;

  /// No description provided for @yourRewindYear.
  ///
  /// In es, this message translates to:
  /// **'Tu RP Rewind {year}'**
  String yourRewindYear(int year);

  /// No description provided for @rewindYearTitle.
  ///
  /// In es, this message translates to:
  /// **'RP Rewind {year}'**
  String rewindYearTitle(int year);

  /// No description provided for @rewindExportFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo exportar el Rewind.'**
  String get rewindExportFailed;

  /// No description provided for @rewindSongsAndArtists.
  ///
  /// In es, this message translates to:
  /// **'{songs} canciones · {artists} artistas'**
  String rewindSongsAndArtists(int songs, int artists);

  /// No description provided for @rewindBestStreak.
  ///
  /// In es, this message translates to:
  /// **'Mejor racha · {days} días'**
  String rewindBestStreak(int days);

  /// No description provided for @rewindMostActiveDay.
  ///
  /// In es, this message translates to:
  /// **'Día más activo · {date}'**
  String rewindMostActiveDay(String date);

  /// No description provided for @rewindMostActiveMonth.
  ///
  /// In es, this message translates to:
  /// **'Mes más activo · {month}/{year}'**
  String rewindMostActiveMonth(int month, int year);

  /// No description provided for @rewindTopGenre.
  ///
  /// In es, this message translates to:
  /// **'Género más escuchado · {genre}'**
  String rewindTopGenre(String genre);

  /// No description provided for @rewindMinutesShort.
  ///
  /// In es, this message translates to:
  /// **'{minutes} min'**
  String rewindMinutesShort(int minutes);

  /// No description provided for @rewindArtistOfYearLabel.
  ///
  /// In es, this message translates to:
  /// **'Artista del año · {artist}'**
  String rewindArtistOfYearLabel(String artist);

  /// No description provided for @rewindSinceDate.
  ///
  /// In es, this message translates to:
  /// **'Desde el {date} · {name}'**
  String rewindSinceDate(String date, String name);

  /// No description provided for @rewindMyMusicalYear.
  ///
  /// In es, this message translates to:
  /// **'Mi año musical'**
  String get rewindMyMusicalYear;

  /// No description provided for @rewindYourMusicalYear.
  ///
  /// In es, this message translates to:
  /// **'Tu año musical'**
  String get rewindYourMusicalYear;

  /// No description provided for @rewindListensSince.
  ///
  /// In es, this message translates to:
  /// **'Escuchas desde el {date}'**
  String rewindListensSince(String date);

  /// No description provided for @rewindListeningTime.
  ///
  /// In es, this message translates to:
  /// **'Tiempo de escucha'**
  String get rewindListeningTime;

  /// No description provided for @rewindMinutesLong.
  ///
  /// In es, this message translates to:
  /// **'{minutes} minutos'**
  String rewindMinutesLong(int minutes);

  /// No description provided for @rewindYourSongOfYear.
  ///
  /// In es, this message translates to:
  /// **'Tu canción del año'**
  String get rewindYourSongOfYear;

  /// No description provided for @rewindYourArtistOfYear.
  ///
  /// In es, this message translates to:
  /// **'Tu artista del año'**
  String get rewindYourArtistOfYear;

  /// No description provided for @rewindHowYouListened.
  ///
  /// In es, this message translates to:
  /// **'Así escuchaste'**
  String get rewindHowYouListened;

  /// No description provided for @rewindFormatStory.
  ///
  /// In es, this message translates to:
  /// **'Historia'**
  String get rewindFormatStory;

  /// No description provided for @rewindFormatSquare.
  ///
  /// In es, this message translates to:
  /// **'Cuadrado'**
  String get rewindFormatSquare;

  /// No description provided for @rewindFormatPortrait.
  ///
  /// In es, this message translates to:
  /// **'Vertical'**
  String get rewindFormatPortrait;

  /// No description provided for @rewindCoverColor.
  ///
  /// In es, this message translates to:
  /// **'Color de la carátula'**
  String get rewindCoverColor;

  /// No description provided for @rewindSavePng.
  ///
  /// In es, this message translates to:
  /// **'Guardar PNG'**
  String get rewindSavePng;

  /// No description provided for @shareAction.
  ///
  /// In es, this message translates to:
  /// **'Compartir'**
  String get shareAction;

  /// No description provided for @appearLessInMix.
  ///
  /// In es, this message translates to:
  /// **'Aparecerá menos en tu mix'**
  String get appearLessInMix;

  /// No description provided for @dailyMixAddSongs.
  ///
  /// In es, this message translates to:
  /// **'Agrega canciones a tu biblioteca para escuchar tu mix diario.'**
  String get dailyMixAddSongs;

  /// No description provided for @dailyMixUnavailable.
  ///
  /// In es, this message translates to:
  /// **'Las canciones del mix de hoy ya no están disponibles en tu biblioteca.'**
  String get dailyMixUnavailable;

  /// No description provided for @regenerateMix.
  ///
  /// In es, this message translates to:
  /// **'Regenerar mix'**
  String get regenerateMix;

  /// No description provided for @dailyMixFavsOnly.
  ///
  /// In es, this message translates to:
  /// **'Una selección con tus favoritos.'**
  String get dailyMixFavsOnly;

  /// No description provided for @dailyMixSelectionToday.
  ///
  /// In es, this message translates to:
  /// **'Una selección de tu biblioteca para hoy.'**
  String get dailyMixSelectionToday;

  /// No description provided for @dailyMixFavsAndArtists.
  ///
  /// In es, this message translates to:
  /// **'Tus favoritos y música de {artists}.'**
  String dailyMixFavsAndArtists(String artists);

  /// No description provided for @dailyMixTodayWithArtists.
  ///
  /// In es, this message translates to:
  /// **'Una selección para hoy con {artists}.'**
  String dailyMixTodayWithArtists(String artists);

  /// No description provided for @todayYourMixIs.
  ///
  /// In es, this message translates to:
  /// **'Hoy tu mix es {title}'**
  String todayYourMixIs(String title);

  /// No description provided for @mixSongsAndDescription.
  ///
  /// In es, this message translates to:
  /// **'{count} canciones · {description}'**
  String mixSongsAndDescription(int count, String description);

  /// No description provided for @playTrackTitle.
  ///
  /// In es, this message translates to:
  /// **'Reproducir {title}'**
  String playTrackTitle(String title);

  /// No description provided for @playMix.
  ///
  /// In es, this message translates to:
  /// **'Reproducir mix'**
  String get playMix;

  /// No description provided for @playMixShuffle.
  ///
  /// In es, this message translates to:
  /// **'Reproducir mix en aleatorio'**
  String get playMixShuffle;

  /// No description provided for @mixPreferences.
  ///
  /// In es, this message translates to:
  /// **'Preferencias del mix'**
  String get mixPreferences;

  /// No description provided for @mixResetDislikedPrompt.
  ///
  /// In es, this message translates to:
  /// **'Marcaste {count} canciones con «No me interesa». ¿Quieres volver a incluirlas con la frecuencia habitual?'**
  String mixResetDislikedPrompt(int count);

  /// No description provided for @resetAction.
  ///
  /// In es, this message translates to:
  /// **'Restablecer'**
  String get resetAction;

  /// No description provided for @saveAsPlaylist.
  ///
  /// In es, this message translates to:
  /// **'Guardar como lista'**
  String get saveAsPlaylist;

  /// No description provided for @holdSongForRecommendations.
  ///
  /// In es, this message translates to:
  /// **'Mantén pulsada una canción para ajustar tus recomendaciones.'**
  String get holdSongForRecommendations;

  /// No description provided for @notInterested.
  ///
  /// In es, this message translates to:
  /// **'No me interesa'**
  String get notInterested;

  /// No description provided for @notInterestedSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Mostrar menos esta canción y renovar el mix'**
  String get notInterestedSubtitle;

  /// No description provided for @collageStyle.
  ///
  /// In es, this message translates to:
  /// **'Estilo del collage'**
  String get collageStyle;

  /// No description provided for @collageMosaic.
  ///
  /// In es, this message translates to:
  /// **'Mosaico'**
  String get collageMosaic;

  /// No description provided for @collageOrbit.
  ///
  /// In es, this message translates to:
  /// **'Órbita'**
  String get collageOrbit;

  /// No description provided for @collageCutouts.
  ///
  /// In es, this message translates to:
  /// **'Recortes'**
  String get collageCutouts;

  /// No description provided for @collageFan.
  ///
  /// In es, this message translates to:
  /// **'Abanico'**
  String get collageFan;

  /// No description provided for @monthJanShort.
  ///
  /// In es, this message translates to:
  /// **'ene'**
  String get monthJanShort;

  /// No description provided for @monthFebShort.
  ///
  /// In es, this message translates to:
  /// **'feb'**
  String get monthFebShort;

  /// No description provided for @monthMarShort.
  ///
  /// In es, this message translates to:
  /// **'mar'**
  String get monthMarShort;

  /// No description provided for @monthAprShort.
  ///
  /// In es, this message translates to:
  /// **'abr'**
  String get monthAprShort;

  /// No description provided for @monthMayShort.
  ///
  /// In es, this message translates to:
  /// **'may'**
  String get monthMayShort;

  /// No description provided for @monthJunShort.
  ///
  /// In es, this message translates to:
  /// **'jun'**
  String get monthJunShort;

  /// No description provided for @monthJulShort.
  ///
  /// In es, this message translates to:
  /// **'jul'**
  String get monthJulShort;

  /// No description provided for @monthAugShort.
  ///
  /// In es, this message translates to:
  /// **'ago'**
  String get monthAugShort;

  /// No description provided for @monthSepShort.
  ///
  /// In es, this message translates to:
  /// **'sep'**
  String get monthSepShort;

  /// No description provided for @monthOctShort.
  ///
  /// In es, this message translates to:
  /// **'oct'**
  String get monthOctShort;

  /// No description provided for @monthNovShort.
  ///
  /// In es, this message translates to:
  /// **'nov'**
  String get monthNovShort;

  /// No description provided for @monthDecShort.
  ///
  /// In es, this message translates to:
  /// **'dic'**
  String get monthDecShort;

  /// No description provided for @joinAnd.
  ///
  /// In es, this message translates to:
  /// **' y '**
  String get joinAnd;

  /// No description provided for @syncedLyrics.
  ///
  /// In es, this message translates to:
  /// **'Letras sincronizadas'**
  String get syncedLyrics;

  /// No description provided for @lyricPreviewLine1.
  ///
  /// In es, this message translates to:
  /// **'Suena la ciudad'**
  String get lyricPreviewLine1;

  /// No description provided for @lyricPreviewLine2.
  ///
  /// In es, this message translates to:
  /// **'Y sigo el compás'**
  String get lyricPreviewLine2;

  /// No description provided for @lyricStyleOriginal.
  ///
  /// In es, this message translates to:
  /// **'Original RP'**
  String get lyricStyleOriginal;

  /// No description provided for @lyricStyleKaraoke.
  ///
  /// In es, this message translates to:
  /// **'Karaoke'**
  String get lyricStyleKaraoke;

  /// No description provided for @lyricStyleSoftFocus.
  ///
  /// In es, this message translates to:
  /// **'Enfoque suave'**
  String get lyricStyleSoftFocus;

  /// No description provided for @lyricStylePulse.
  ///
  /// In es, this message translates to:
  /// **'Pulso'**
  String get lyricStylePulse;

  /// No description provided for @unlockLyrics.
  ///
  /// In es, this message translates to:
  /// **'Desbloquear letra'**
  String get unlockLyrics;

  /// No description provided for @lockLyrics.
  ///
  /// In es, this message translates to:
  /// **'Bloquear letra'**
  String get lockLyrics;

  /// No description provided for @followSong.
  ///
  /// In es, this message translates to:
  /// **'Seguir canción'**
  String get followSong;

  /// No description provided for @openStage.
  ///
  /// In es, this message translates to:
  /// **'Abrir escena'**
  String get openStage;

  /// No description provided for @importLrcOrTxt.
  ///
  /// In es, this message translates to:
  /// **'Importar LRC o TXT'**
  String get importLrcOrTxt;

  /// No description provided for @exitStage.
  ///
  /// In es, this message translates to:
  /// **'Salir de escena'**
  String get exitStage;

  /// No description provided for @tapBackdropToHideControls.
  ///
  /// In es, this message translates to:
  /// **'Toca el fondo para ocultar controles'**
  String get tapBackdropToHideControls;

  /// No description provided for @lyricsReadFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo leer la letra guardada.'**
  String get lyricsReadFailed;

  /// No description provided for @lyricsFileTooLargeOrUnreadable.
  ///
  /// In es, this message translates to:
  /// **'El archivo supera 256 KB o no se pudo leer.'**
  String get lyricsFileTooLargeOrUnreadable;

  /// No description provided for @lyricsFileTooLarge.
  ///
  /// In es, this message translates to:
  /// **'El archivo supera 256 KB.'**
  String get lyricsFileTooLarge;

  /// No description provided for @lyricsFileEmpty.
  ///
  /// In es, this message translates to:
  /// **'El archivo está vacío.'**
  String get lyricsFileEmpty;

  /// No description provided for @lyricsImportFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo importar la letra.'**
  String get lyricsImportFailed;

  /// No description provided for @importLyricsPrompt.
  ///
  /// In es, this message translates to:
  /// **'Importa una letra en formato LRC o TXT.'**
  String get importLyricsPrompt;

  /// No description provided for @searchingLyrics.
  ///
  /// In es, this message translates to:
  /// **'Buscando letra…'**
  String get searchingLyrics;

  /// No description provided for @noLyricsAvailable.
  ///
  /// In es, this message translates to:
  /// **'No hay letra disponible.'**
  String get noLyricsAvailable;

  /// No description provided for @importLyrics.
  ///
  /// In es, this message translates to:
  /// **'Importar letra'**
  String get importLyrics;

  /// No description provided for @lyricsNoSyncTimes.
  ///
  /// In es, this message translates to:
  /// **'Esta copia no incluye tiempos de sincronización.'**
  String get lyricsNoSyncTimes;

  /// No description provided for @mixVolume.
  ///
  /// In es, this message translates to:
  /// **'Volumen'**
  String get mixVolume;

  /// No description provided for @mixEqualizer.
  ///
  /// In es, this message translates to:
  /// **'Ecualizador'**
  String get mixEqualizer;

  /// No description provided for @mixEffects.
  ///
  /// In es, this message translates to:
  /// **'Efectos'**
  String get mixEffects;

  /// No description provided for @mixPosition.
  ///
  /// In es, this message translates to:
  /// **'Posición'**
  String get mixPosition;

  /// No description provided for @mixCustom.
  ///
  /// In es, this message translates to:
  /// **'Personalizado'**
  String get mixCustom;

  /// No description provided for @mixFade.
  ///
  /// In es, this message translates to:
  /// **'Fundido'**
  String get mixFade;

  /// No description provided for @mixPresetWave.
  ///
  /// In es, this message translates to:
  /// **'Onda'**
  String get mixPresetWave;

  /// No description provided for @mixPresetCut.
  ///
  /// In es, this message translates to:
  /// **'Corte'**
  String get mixPresetCut;

  /// No description provided for @mixPresetRhythmicCut.
  ///
  /// In es, this message translates to:
  /// **'Corte rítmico'**
  String get mixPresetRhythmicCut;

  /// No description provided for @mixVolUniform.
  ///
  /// In es, this message translates to:
  /// **'Uniforme'**
  String get mixVolUniform;

  /// No description provided for @mixVolSmooth.
  ///
  /// In es, this message translates to:
  /// **'Suave'**
  String get mixVolSmooth;

  /// No description provided for @mixVolLateIn.
  ///
  /// In es, this message translates to:
  /// **'Entrada tardía'**
  String get mixVolLateIn;

  /// No description provided for @mixVolQuickOut.
  ///
  /// In es, this message translates to:
  /// **'Salida rápida'**
  String get mixVolQuickOut;

  /// No description provided for @mixEqFlat.
  ///
  /// In es, this message translates to:
  /// **'Plano'**
  String get mixEqFlat;

  /// No description provided for @mixEqReduceBass.
  ///
  /// In es, this message translates to:
  /// **'Reducir graves'**
  String get mixEqReduceBass;

  /// No description provided for @mixEqBoostMids.
  ///
  /// In es, this message translates to:
  /// **'Resaltar medios'**
  String get mixEqBoostMids;

  /// No description provided for @mixEqSoftenTreble.
  ///
  /// In es, this message translates to:
  /// **'Suavizar agudos'**
  String get mixEqSoftenTreble;

  /// No description provided for @mixFxNone.
  ///
  /// In es, this message translates to:
  /// **'Sin efecto'**
  String get mixFxNone;

  /// No description provided for @mixFxSoftLowPass.
  ///
  /// In es, this message translates to:
  /// **'Pasa-bajo suave'**
  String get mixFxSoftLowPass;

  /// No description provided for @mixFxStrongLowPass.
  ///
  /// In es, this message translates to:
  /// **'Pasa-bajo intenso'**
  String get mixFxStrongLowPass;

  /// No description provided for @mixFxSoftHighPass.
  ///
  /// In es, this message translates to:
  /// **'Pasa-alto suave'**
  String get mixFxSoftHighPass;

  /// No description provided for @mixFxStrongHighPass.
  ///
  /// In es, this message translates to:
  /// **'Pasa-alto intenso'**
  String get mixFxStrongHighPass;

  /// No description provided for @mixPreviewInterrupted.
  ///
  /// In es, this message translates to:
  /// **'Se interrumpió la escucha previa.'**
  String get mixPreviewInterrupted;

  /// No description provided for @mixTransitionPlayFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo reproducir esta transición.'**
  String get mixTransitionPlayFailed;

  /// No description provided for @mixReadingAudio.
  ///
  /// In es, this message translates to:
  /// **'Leyendo audio…'**
  String get mixReadingAudio;

  /// No description provided for @mixWaveUnavailable.
  ///
  /// In es, this message translates to:
  /// **'Onda no disponible'**
  String get mixWaveUnavailable;

  /// No description provided for @mixEntry.
  ///
  /// In es, this message translates to:
  /// **'Entrada'**
  String get mixEntry;

  /// No description provided for @mixExit.
  ///
  /// In es, this message translates to:
  /// **'Salida'**
  String get mixExit;

  /// No description provided for @mixStep.
  ///
  /// In es, this message translates to:
  /// **'{lane} · Paso {step}'**
  String mixStep(String lane, int step);

  /// No description provided for @mixSilence.
  ///
  /// In es, this message translates to:
  /// **'Silencio'**
  String get mixSilence;

  /// No description provided for @mixCrossfadeStart.
  ///
  /// In es, this message translates to:
  /// **'Inicio del cruce'**
  String get mixCrossfadeStart;

  /// No description provided for @mixStopPreview.
  ///
  /// In es, this message translates to:
  /// **'Detener previa'**
  String get mixStopPreview;

  /// No description provided for @mixLoopPreview.
  ///
  /// In es, this message translates to:
  /// **'Escuchar en bucle'**
  String get mixLoopPreview;

  /// No description provided for @mixSave.
  ///
  /// In es, this message translates to:
  /// **'Guardar mezcla'**
  String get mixSave;

  /// No description provided for @mixPrevTransition.
  ///
  /// In es, this message translates to:
  /// **'Transición anterior'**
  String get mixPrevTransition;

  /// No description provided for @mixNextTransition.
  ///
  /// In es, this message translates to:
  /// **'Siguiente transición'**
  String get mixNextTransition;

  /// No description provided for @mixTransitionCounter.
  ///
  /// In es, this message translates to:
  /// **'Transición {current} de {total}'**
  String mixTransitionCounter(int current, int total);

  /// No description provided for @mixNeedsDurations.
  ///
  /// In es, this message translates to:
  /// **'Se necesita la duración de ambas canciones para editar esta transición.'**
  String get mixNeedsDurations;

  /// No description provided for @mixBarsCount.
  ///
  /// In es, this message translates to:
  /// **'{count} comp.'**
  String mixBarsCount(int count);

  /// No description provided for @mixDurationSeconds.
  ///
  /// In es, this message translates to:
  /// **'Duración · {seconds} s'**
  String mixDurationSeconds(int seconds);

  /// No description provided for @mixFullTransition.
  ///
  /// In es, this message translates to:
  /// **'Transición completa'**
  String get mixFullTransition;

  /// No description provided for @mixVolPresetsBoth.
  ///
  /// In es, this message translates to:
  /// **'Preajustes de volumen · ambas pistas'**
  String get mixVolPresetsBoth;

  /// No description provided for @mixVolBySteps.
  ///
  /// In es, this message translates to:
  /// **'Volumen por pasos'**
  String get mixVolBySteps;

  /// No description provided for @mixLinear.
  ///
  /// In es, this message translates to:
  /// **'Lineal'**
  String get mixLinear;

  /// No description provided for @mixEqualPower.
  ///
  /// In es, this message translates to:
  /// **'Potencia constante'**
  String get mixEqualPower;

  /// No description provided for @mixInCurve.
  ///
  /// In es, this message translates to:
  /// **'Curva de entrada'**
  String get mixInCurve;

  /// No description provided for @mixOutCurve.
  ///
  /// In es, this message translates to:
  /// **'Curva de salida'**
  String get mixOutCurve;

  /// No description provided for @mixEqPresets.
  ///
  /// In es, this message translates to:
  /// **'Preajustes de ecualizador'**
  String get mixEqPresets;

  /// No description provided for @mixMids.
  ///
  /// In es, this message translates to:
  /// **'Medios'**
  String get mixMids;

  /// No description provided for @mixEffectsPresets.
  ///
  /// In es, this message translates to:
  /// **'Preajustes de efectos'**
  String get mixEffectsPresets;

  /// No description provided for @mixNoFilter.
  ///
  /// In es, this message translates to:
  /// **'Sin filtro'**
  String get mixNoFilter;

  /// No description provided for @mixLowPassPercent.
  ///
  /// In es, this message translates to:
  /// **'Pasa-bajo · {percent} %'**
  String mixLowPassPercent(int percent);

  /// No description provided for @mixHighPassPercent.
  ///
  /// In es, this message translates to:
  /// **'Pasa-alto · {percent} %'**
  String mixHighPassPercent(int percent);

  /// No description provided for @mixUseAuto.
  ///
  /// In es, this message translates to:
  /// **'Usar automático'**
  String get mixUseAuto;

  /// No description provided for @mixMajor.
  ///
  /// In es, this message translates to:
  /// **'mayor'**
  String get mixMajor;

  /// No description provided for @mixMinor.
  ///
  /// In es, this message translates to:
  /// **'menor'**
  String get mixMinor;

  /// No description provided for @noteC.
  ///
  /// In es, this message translates to:
  /// **'Do'**
  String get noteC;

  /// No description provided for @noteCSharp.
  ///
  /// In es, this message translates to:
  /// **'Do♯'**
  String get noteCSharp;

  /// No description provided for @noteD.
  ///
  /// In es, this message translates to:
  /// **'Re'**
  String get noteD;

  /// No description provided for @noteEFlat.
  ///
  /// In es, this message translates to:
  /// **'Mi♭'**
  String get noteEFlat;

  /// No description provided for @noteE.
  ///
  /// In es, this message translates to:
  /// **'Mi'**
  String get noteE;

  /// No description provided for @noteF.
  ///
  /// In es, this message translates to:
  /// **'Fa'**
  String get noteF;

  /// No description provided for @noteFSharp.
  ///
  /// In es, this message translates to:
  /// **'Fa♯'**
  String get noteFSharp;

  /// No description provided for @noteG.
  ///
  /// In es, this message translates to:
  /// **'Sol'**
  String get noteG;

  /// No description provided for @noteAFlat.
  ///
  /// In es, this message translates to:
  /// **'La♭'**
  String get noteAFlat;

  /// No description provided for @noteA.
  ///
  /// In es, this message translates to:
  /// **'La'**
  String get noteA;

  /// No description provided for @noteBFlat.
  ///
  /// In es, this message translates to:
  /// **'Si♭'**
  String get noteBFlat;

  /// No description provided for @noteB.
  ///
  /// In es, this message translates to:
  /// **'Si'**
  String get noteB;

  /// No description provided for @searchInSettings.
  ///
  /// In es, this message translates to:
  /// **'Buscar en ajustes'**
  String get searchInSettings;

  /// No description provided for @clearSearch.
  ///
  /// In es, this message translates to:
  /// **'Limpiar búsqueda'**
  String get clearSearch;

  /// No description provided for @noSettingsFound.
  ///
  /// In es, this message translates to:
  /// **'No se encontraron ajustes'**
  String get noSettingsFound;

  /// No description provided for @preferencesSection.
  ///
  /// In es, this message translates to:
  /// **'Preferencias'**
  String get preferencesSection;

  /// No description provided for @appearance.
  ///
  /// In es, this message translates to:
  /// **'Apariencia'**
  String get appearance;

  /// No description provided for @appearanceSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Temas, modo oscuro y vista de listas'**
  String get appearanceSubtitle;

  /// No description provided for @playback.
  ///
  /// In es, this message translates to:
  /// **'Reproducción'**
  String get playback;

  /// No description provided for @playbackSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Repetición, fundido y normalización'**
  String get playbackSubtitle;

  /// No description provided for @library.
  ///
  /// In es, this message translates to:
  /// **'Biblioteca'**
  String get library;

  /// No description provided for @librarySettingsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Carpeta de música y permisos'**
  String get librarySettingsSubtitle;

  /// No description provided for @language.
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get language;

  /// No description provided for @languageSystem.
  ///
  /// In es, this message translates to:
  /// **'Idioma del sistema'**
  String get languageSystem;

  /// No description provided for @statsBackup.
  ///
  /// In es, this message translates to:
  /// **'Copia de estadísticas'**
  String get statsBackup;

  /// No description provided for @statsBackupSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Guardar o restaurar tu historial de escucha'**
  String get statsBackupSubtitle;

  /// No description provided for @supportProjectSection.
  ///
  /// In es, this message translates to:
  /// **'Apoyar el proyecto'**
  String get supportProjectSection;

  /// No description provided for @starOnGitHub.
  ///
  /// In es, this message translates to:
  /// **'Dar una estrella en GitHub'**
  String get starOnGitHub;

  /// No description provided for @starOnGitHubSubtitle.
  ///
  /// In es, this message translates to:
  /// **'¿Te gusta RP Music? Puedes apoyar el proyecto con una estrella.'**
  String get starOnGitHubSubtitle;

  /// No description provided for @systemSection.
  ///
  /// In es, this message translates to:
  /// **'Sistema'**
  String get systemSection;

  /// No description provided for @backgroundPlayback.
  ///
  /// In es, this message translates to:
  /// **'Reproducción en segundo plano'**
  String get backgroundPlayback;

  /// No description provided for @systemControlsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Controles del sistema'**
  String get systemControlsSubtitle;

  /// No description provided for @homeScreen.
  ///
  /// In es, this message translates to:
  /// **'Pantalla de inicio'**
  String get homeScreen;

  /// No description provided for @playbackWidgetSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Widget de reproducción'**
  String get playbackWidgetSubtitle;

  /// No description provided for @informationSection.
  ///
  /// In es, this message translates to:
  /// **'Información'**
  String get informationSection;

  /// No description provided for @aboutRpMusic.
  ///
  /// In es, this message translates to:
  /// **'Acerca de RP Music'**
  String get aboutRpMusic;

  /// No description provided for @appVersionSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Versión de la app'**
  String get appVersionSubtitle;

  /// No description provided for @versionAndUpdatesSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Versión y actualizaciones'**
  String get versionAndUpdatesSubtitle;

  /// No description provided for @customizationSection.
  ///
  /// In es, this message translates to:
  /// **'Personalización'**
  String get customizationSection;

  /// No description provided for @themes.
  ///
  /// In es, this message translates to:
  /// **'Temas'**
  String get themes;

  /// No description provided for @liquidGlassBackground.
  ///
  /// In es, this message translates to:
  /// **'Fondo de Liquid Glass'**
  String get liquidGlassBackground;

  /// No description provided for @blurredCover.
  ///
  /// In es, this message translates to:
  /// **'Carátula desenfocada'**
  String get blurredCover;

  /// No description provided for @coverColorsOption.
  ///
  /// In es, this message translates to:
  /// **'Colores de la carátula'**
  String get coverColorsOption;

  /// No description provided for @playlistViewSetting.
  ///
  /// In es, this message translates to:
  /// **'Vista de listas'**
  String get playlistViewSetting;

  /// No description provided for @playlistViewList.
  ///
  /// In es, this message translates to:
  /// **'Lista'**
  String get playlistViewList;

  /// No description provided for @playlistViewCards.
  ///
  /// In es, this message translates to:
  /// **'Tarjetas'**
  String get playlistViewCards;

  /// No description provided for @darkTheme.
  ///
  /// In es, this message translates to:
  /// **'Tema oscuro'**
  String get darkTheme;

  /// No description provided for @amoledBlack.
  ///
  /// In es, this message translates to:
  /// **'Negro AMOLED'**
  String get amoledBlack;

  /// No description provided for @amoledBlackSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Usa un fondo negro puro con el tema oscuro.'**
  String get amoledBlackSubtitle;

  /// No description provided for @appColor.
  ///
  /// In es, this message translates to:
  /// **'Color de la app'**
  String get appColor;

  /// No description provided for @accentOriginal.
  ///
  /// In es, this message translates to:
  /// **'Original'**
  String get accentOriginal;

  /// No description provided for @accentSlateBlue.
  ///
  /// In es, this message translates to:
  /// **'Azul grisáceo'**
  String get accentSlateBlue;

  /// No description provided for @accentSageGreen.
  ///
  /// In es, this message translates to:
  /// **'Verde salvia'**
  String get accentSageGreen;

  /// No description provided for @accentMauve.
  ///
  /// In es, this message translates to:
  /// **'Malva'**
  String get accentMauve;

  /// No description provided for @accentClayRose.
  ///
  /// In es, this message translates to:
  /// **'Rosa arcilla'**
  String get accentClayRose;

  /// No description provided for @accentSand.
  ///
  /// In es, this message translates to:
  /// **'Arena'**
  String get accentSand;

  /// No description provided for @coverColorsSetting.
  ///
  /// In es, this message translates to:
  /// **'Colores de la carátula'**
  String get coverColorsSetting;

  /// No description provided for @coverColorsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Adapta el color de la app a la canción que suena.'**
  String get coverColorsSubtitle;

  /// No description provided for @fluidAnimations.
  ///
  /// In es, this message translates to:
  /// **'Animaciones fluidas'**
  String get fluidAnimations;

  /// No description provided for @fluidAnimationsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Suaviza la navegación y los cambios de canción en el reproductor.'**
  String get fluidAnimationsSubtitle;

  /// No description provided for @mixCollageSection.
  ///
  /// In es, this message translates to:
  /// **'Collage del mix'**
  String get mixCollageSection;

  /// No description provided for @rotateCollageDaily.
  ///
  /// In es, this message translates to:
  /// **'Cambiar el estilo cada día'**
  String get rotateCollageDaily;

  /// No description provided for @artistImagesSection.
  ///
  /// In es, this message translates to:
  /// **'Imágenes de artistas'**
  String get artistImagesSection;

  /// No description provided for @artistPhotos.
  ///
  /// In es, this message translates to:
  /// **'Fotos de artistas'**
  String get artistPhotos;

  /// No description provided for @artistPhotosSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Al activar, se consultan el nombre y una canción en Deezer; Wikimedia sirve de respaldo por nombre. Las fotos se guardan en este dispositivo.'**
  String get artistPhotosSubtitle;

  /// No description provided for @interfaceSize.
  ///
  /// In es, this message translates to:
  /// **'Tamaño de la interfaz'**
  String get interfaceSize;

  /// No description provided for @resetSizeTooltip.
  ///
  /// In es, this message translates to:
  /// **'Restablecer tamaño'**
  String get resetSizeTooltip;

  /// No description provided for @appIcon.
  ///
  /// In es, this message translates to:
  /// **'Icono de la app'**
  String get appIcon;

  /// No description provided for @currentIcon.
  ///
  /// In es, this message translates to:
  /// **'Icono actual: {name}'**
  String currentIcon(String name);

  /// No description provided for @appIconChangeFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cambiar el icono.'**
  String get appIconChangeFailed;

  /// No description provided for @appIconAuto.
  ///
  /// In es, this message translates to:
  /// **'Automático'**
  String get appIconAuto;

  /// No description provided for @appIconOriginal.
  ///
  /// In es, this message translates to:
  /// **'Original'**
  String get appIconOriginal;

  /// No description provided for @appIconChristmas.
  ///
  /// In es, this message translates to:
  /// **'Navidad'**
  String get appIconChristmas;

  /// No description provided for @appIconMonochrome.
  ///
  /// In es, this message translates to:
  /// **'Monocromo'**
  String get appIconMonochrome;

  /// No description provided for @queueSection.
  ///
  /// In es, this message translates to:
  /// **'Cola'**
  String get queueSection;

  /// No description provided for @repeat.
  ///
  /// In es, this message translates to:
  /// **'Repetición'**
  String get repeat;

  /// No description provided for @repeatSettingOff.
  ///
  /// In es, this message translates to:
  /// **'Desactivada'**
  String get repeatSettingOff;

  /// No description provided for @repeatSettingAll.
  ///
  /// In es, this message translates to:
  /// **'Toda la cola'**
  String get repeatSettingAll;

  /// No description provided for @repeatSettingOne.
  ///
  /// In es, this message translates to:
  /// **'Una canción'**
  String get repeatSettingOne;

  /// No description provided for @transitionsSection.
  ///
  /// In es, this message translates to:
  /// **'Transiciones'**
  String get transitionsSection;

  /// No description provided for @gaplessPlayback.
  ///
  /// In es, this message translates to:
  /// **'Reproducción sin pausas'**
  String get gaplessPlayback;

  /// No description provided for @gaplessSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Se aplica en transiciones sin fundido.'**
  String get gaplessSubtitle;

  /// No description provided for @localMixer.
  ///
  /// In es, this message translates to:
  /// **'Mixer local'**
  String get localMixer;

  /// No description provided for @localMixerSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Alinea la entrada con el pulso de la pista anterior cuando sus ritmos son compatibles.'**
  String get localMixerSubtitle;

  /// No description provided for @crossfadeSongs.
  ///
  /// In es, this message translates to:
  /// **'Fundido entre canciones'**
  String get crossfadeSongs;

  /// No description provided for @crossfadeSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Mezcla las pistas cuando avanzan automáticamente.'**
  String get crossfadeSubtitle;

  /// No description provided for @manualCrossfade.
  ///
  /// In es, this message translates to:
  /// **'Fundido al cambiar manualmente'**
  String get manualCrossfade;

  /// No description provided for @manualCrossfadeSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Se aplica al saltar o elegir otra canción mientras suena música.'**
  String get manualCrossfadeSubtitle;

  /// No description provided for @durationSecondsLabel.
  ///
  /// In es, this message translates to:
  /// **'Duración: {seconds} s'**
  String durationSecondsLabel(int seconds);

  /// No description provided for @secondsShortValue.
  ///
  /// In es, this message translates to:
  /// **'{seconds} s'**
  String secondsShortValue(int seconds);

  /// No description provided for @volumeSection.
  ///
  /// In es, this message translates to:
  /// **'Volumen'**
  String get volumeSection;

  /// No description provided for @replayGainTitle.
  ///
  /// In es, this message translates to:
  /// **'Normalización de volumen (ReplayGain)'**
  String get replayGainTitle;

  /// No description provided for @replayGainOff.
  ///
  /// In es, this message translates to:
  /// **'Desactivada'**
  String get replayGainOff;

  /// No description provided for @replayGainTrack.
  ///
  /// In es, this message translates to:
  /// **'Por canción'**
  String get replayGainTrack;

  /// No description provided for @replayGainAlbum.
  ///
  /// In es, this message translates to:
  /// **'Por álbum'**
  String get replayGainAlbum;

  /// No description provided for @systemTraySection.
  ///
  /// In es, this message translates to:
  /// **'Bandeja del sistema'**
  String get systemTraySection;

  /// No description provided for @closeToTrayTitle.
  ///
  /// In es, this message translates to:
  /// **'Seguir reproduciendo al cerrar la ventana'**
  String get closeToTrayTitle;

  /// No description provided for @closeToTraySubtitle.
  ///
  /// In es, this message translates to:
  /// **'Para cerrar RP Music por completo, elige Salir en la bandeja.'**
  String get closeToTraySubtitle;

  /// No description provided for @notificationsSection.
  ///
  /// In es, this message translates to:
  /// **'Notificaciones'**
  String get notificationsSection;

  /// No description provided for @playbackControls.
  ///
  /// In es, this message translates to:
  /// **'Controles de reproducción'**
  String get playbackControls;

  /// No description provided for @permissionGranted.
  ///
  /// In es, this message translates to:
  /// **'Permiso concedido'**
  String get permissionGranted;

  /// No description provided for @permissionDisabled.
  ///
  /// In es, this message translates to:
  /// **'Permiso desactivado'**
  String get permissionDisabled;

  /// No description provided for @permissionUnchecked.
  ///
  /// In es, this message translates to:
  /// **'Estado del permiso sin comprobar'**
  String get permissionUnchecked;

  /// No description provided for @requestPermission.
  ///
  /// In es, this message translates to:
  /// **'Solicitar permiso'**
  String get requestPermission;

  /// No description provided for @openNotificationSettings.
  ///
  /// In es, this message translates to:
  /// **'Abrir ajustes de notificaciones'**
  String get openNotificationSettings;

  /// No description provided for @batteryAndDiagnostics.
  ///
  /// In es, this message translates to:
  /// **'Batería y diagnóstico'**
  String get batteryAndDiagnostics;

  /// No description provided for @batteryRestrictions.
  ///
  /// In es, this message translates to:
  /// **'Restricciones de batería'**
  String get batteryRestrictions;

  /// No description provided for @batteryRestrictionsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Revisa si Android limita la app en segundo plano.'**
  String get batteryRestrictionsSubtitle;

  /// No description provided for @mediaDiagnostics.
  ///
  /// In es, this message translates to:
  /// **'Diagnóstico multimedia'**
  String get mediaDiagnostics;

  /// No description provided for @mediaDiagnosticsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Consulta el estado del audio y del servicio.'**
  String get mediaDiagnosticsSubtitle;

  /// No description provided for @playbackWidgetSection.
  ///
  /// In es, this message translates to:
  /// **'Widget de reproducción'**
  String get playbackWidgetSection;

  /// No description provided for @homeScreenControls.
  ///
  /// In es, this message translates to:
  /// **'Controles en la pantalla de inicio'**
  String get homeScreenControls;

  /// No description provided for @homeScreenControlsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Carátula, pausa y cambio de canción sin abrir RP Music.'**
  String get homeScreenControlsSubtitle;

  /// No description provided for @addWidget.
  ///
  /// In es, this message translates to:
  /// **'Añadir widget'**
  String get addWidget;

  /// No description provided for @addWidgetManualHint.
  ///
  /// In es, this message translates to:
  /// **'Mantén pulsada la pantalla de inicio → Widgets → RP Music.'**
  String get addWidgetManualHint;

  /// No description provided for @allowDeleteTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Permitir eliminar archivos?'**
  String get allowDeleteTitle;

  /// No description provided for @allowDeleteDesc.
  ///
  /// In es, this message translates to:
  /// **'Android te pedirá seleccionar la misma carpeta de música para dar permiso de escritura. Podrás seguir escuchando si cancelas.'**
  String get allowDeleteDesc;

  /// No description provided for @storageSection.
  ///
  /// In es, this message translates to:
  /// **'Almacenamiento'**
  String get storageSection;

  /// No description provided for @librarySource.
  ///
  /// In es, this message translates to:
  /// **'Origen de la biblioteca'**
  String get librarySource;

  /// No description provided for @wholeDevice.
  ///
  /// In es, this message translates to:
  /// **'Todo el dispositivo'**
  String get wholeDevice;

  /// No description provided for @musicFolder.
  ///
  /// In es, this message translates to:
  /// **'Carpeta de música'**
  String get musicFolder;

  /// No description provided for @includesSubfolders.
  ///
  /// In es, this message translates to:
  /// **'Incluye las subcarpetas.'**
  String get includesSubfolders;

  /// No description provided for @androidIndexedAudio.
  ///
  /// In es, this message translates to:
  /// **'Audio indexado por Android. Requiere permiso de lectura.'**
  String get androidIndexedAudio;

  /// No description provided for @scanDrivesAudio.
  ///
  /// In es, this message translates to:
  /// **'Busca archivos de audio en las unidades disponibles.'**
  String get scanDrivesAudio;

  /// No description provided for @notSelected.
  ///
  /// In es, this message translates to:
  /// **'Sin seleccionar'**
  String get notSelected;

  /// No description provided for @scanFiltersSection.
  ///
  /// In es, this message translates to:
  /// **'Filtros de escaneo'**
  String get scanFiltersSection;

  /// No description provided for @minimumDuration.
  ///
  /// In es, this message translates to:
  /// **'Duración mínima'**
  String get minimumDuration;

  /// No description provided for @noMinimum.
  ///
  /// In es, this message translates to:
  /// **'Sin mínimo'**
  String get noMinimum;

  /// No description provided for @secondsCount.
  ///
  /// In es, this message translates to:
  /// **'{seconds} segundos'**
  String secondsCount(int seconds);

  /// No description provided for @oneMinute.
  ///
  /// In es, this message translates to:
  /// **'1 minuto'**
  String get oneMinute;

  /// No description provided for @twoMinutes.
  ///
  /// In es, this message translates to:
  /// **'2 minutos'**
  String get twoMinutes;

  /// No description provided for @excludeFolder.
  ///
  /// In es, this message translates to:
  /// **'Excluir carpeta'**
  String get excludeFolder;

  /// No description provided for @excludeFolderSubtitle.
  ///
  /// In es, this message translates to:
  /// **'También se excluyen sus subcarpetas.'**
  String get excludeFolderSubtitle;

  /// No description provided for @removeExclusion.
  ///
  /// In es, this message translates to:
  /// **'Quitar exclusión'**
  String get removeExclusion;

  /// No description provided for @filePermissionsSection.
  ///
  /// In es, this message translates to:
  /// **'Permisos de archivos'**
  String get filePermissionsSection;

  /// No description provided for @allowDeletingFiles.
  ///
  /// In es, this message translates to:
  /// **'Permitir eliminar archivos'**
  String get allowDeletingFiles;

  /// No description provided for @chooseMusicFolderFirst.
  ///
  /// In es, this message translates to:
  /// **'Elige primero una carpeta de música.'**
  String get chooseMusicFolderFirst;

  /// No description provided for @folderWriteGranted.
  ///
  /// In es, this message translates to:
  /// **'Permiso concedido para esta carpeta.'**
  String get folderWriteGranted;

  /// No description provided for @permissionCheckFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo comprobar el permiso.'**
  String get permissionCheckFailed;

  /// No description provided for @checkingPermission.
  ///
  /// In es, this message translates to:
  /// **'Comprobando permiso…'**
  String get checkingPermission;

  /// No description provided for @permissionNotGranted.
  ///
  /// In es, this message translates to:
  /// **'Permiso sin conceder.'**
  String get permissionNotGranted;

  /// No description provided for @aboutGithubLinkFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir el enlace de GitHub.'**
  String get aboutGithubLinkFailed;

  /// No description provided for @aboutVersionBeta.
  ///
  /// In es, this message translates to:
  /// **'Versión {version} · Beta'**
  String aboutVersionBeta(String version);

  /// No description provided for @aboutDevelopment.
  ///
  /// In es, this message translates to:
  /// **'Desarrollo'**
  String get aboutDevelopment;

  /// No description provided for @aboutCreatorDeveloper.
  ///
  /// In es, this message translates to:
  /// **'Creador y desarrollador'**
  String get aboutCreatorDeveloper;

  /// No description provided for @aboutAndroidTester.
  ///
  /// In es, this message translates to:
  /// **'Tester de Android'**
  String get aboutAndroidTester;

  /// No description provided for @aboutLinks.
  ///
  /// In es, this message translates to:
  /// **'Enlaces'**
  String get aboutLinks;

  /// No description provided for @aboutSourceCode.
  ///
  /// In es, this message translates to:
  /// **'Código fuente'**
  String get aboutSourceCode;

  /// No description provided for @aboutReportIssue.
  ///
  /// In es, this message translates to:
  /// **'Reportar un problema'**
  String get aboutReportIssue;

  /// No description provided for @aboutLicenses.
  ///
  /// In es, this message translates to:
  /// **'Licencias'**
  String get aboutLicenses;

  /// No description provided for @aboutLicenseAndNotices.
  ///
  /// In es, this message translates to:
  /// **'Licencia y avisos'**
  String get aboutLicenseAndNotices;

  /// No description provided for @aboutLicenseSubtitle.
  ///
  /// In es, this message translates to:
  /// **'GPL-3.0-or-later y avisos de terceros'**
  String get aboutLicenseSubtitle;

  /// No description provided for @aboutDocuments.
  ///
  /// In es, this message translates to:
  /// **'Documentos'**
  String get aboutDocuments;

  /// No description provided for @aboutRpMusicLicense.
  ///
  /// In es, this message translates to:
  /// **'Licencia de RP Music'**
  String get aboutRpMusicLicense;

  /// No description provided for @aboutThirdPartyNotices.
  ///
  /// In es, this message translates to:
  /// **'Avisos de terceros'**
  String get aboutThirdPartyNotices;

  /// No description provided for @aboutAndroidComponents.
  ///
  /// In es, this message translates to:
  /// **'Componentes de Android'**
  String get aboutAndroidComponents;

  /// No description provided for @aboutWindowsAudio.
  ///
  /// In es, this message translates to:
  /// **'Audio de Windows'**
  String get aboutWindowsAudio;

  /// No description provided for @aboutLibrariesAndResources.
  ///
  /// In es, this message translates to:
  /// **'Bibliotecas y recursos'**
  String get aboutLibrariesAndResources;

  /// No description provided for @aboutLicensesByComponent.
  ///
  /// In es, this message translates to:
  /// **'Licencias por componente'**
  String get aboutLicensesByComponent;

  /// No description provided for @themeBuiltInSection.
  ///
  /// In es, this message translates to:
  /// **'Incluidos en RP Music'**
  String get themeBuiltInSection;

  /// No description provided for @themeDownloadedSection.
  ///
  /// In es, this message translates to:
  /// **'Descargados'**
  String get themeDownloadedSection;

  /// No description provided for @themeImport.
  ///
  /// In es, this message translates to:
  /// **'Importar tema'**
  String get themeImport;

  /// No description provided for @themeRemoveTooltip.
  ///
  /// In es, this message translates to:
  /// **'Quitar tema'**
  String get themeRemoveTooltip;

  /// No description provided for @themeCatalogSection.
  ///
  /// In es, this message translates to:
  /// **'Catálogo'**
  String get themeCatalogSection;

  /// No description provided for @themeAvailable.
  ///
  /// In es, this message translates to:
  /// **'Temas disponibles'**
  String get themeAvailable;

  /// No description provided for @themeRefreshCatalog.
  ///
  /// In es, this message translates to:
  /// **'Actualizar catálogo'**
  String get themeRefreshCatalog;

  /// No description provided for @themeCatalogError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir el catálogo'**
  String get themeCatalogError;

  /// No description provided for @themeUpdateAvailable.
  ///
  /// In es, this message translates to:
  /// **'Actualización disponible'**
  String get themeUpdateAvailable;

  /// No description provided for @themeInstalled.
  ///
  /// In es, this message translates to:
  /// **'Instalado'**
  String get themeInstalled;

  /// No description provided for @themeUpdateAction.
  ///
  /// In es, this message translates to:
  /// **'Actualizar tema'**
  String get themeUpdateAction;

  /// No description provided for @themeDownloadAction.
  ///
  /// In es, this message translates to:
  /// **'Descargar'**
  String get themeDownloadAction;

  /// No description provided for @themeLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo leer, descargar o guardar el tema.'**
  String get themeLoadError;

  /// No description provided for @updateCurrent.
  ///
  /// In es, this message translates to:
  /// **'Actual'**
  String get updateCurrent;

  /// No description provided for @updateNew.
  ///
  /// In es, this message translates to:
  /// **'Nueva'**
  String get updateNew;

  /// No description provided for @updateCurrentVersionLabel.
  ///
  /// In es, this message translates to:
  /// **'Versión actual: {version}'**
  String updateCurrentVersionLabel(String version);

  /// No description provided for @updateNewVersionLabel.
  ///
  /// In es, this message translates to:
  /// **'Nueva versión: {version}'**
  String updateNewVersionLabel(String version);

  /// No description provided for @updateWhatsNew.
  ///
  /// In es, this message translates to:
  /// **'Novedades'**
  String get updateWhatsNew;

  /// No description provided for @updateDownloadingPercent.
  ///
  /// In es, this message translates to:
  /// **'Descargando {percent} %'**
  String updateDownloadingPercent(int percent);

  /// No description provided for @updateManualAndroidHint.
  ///
  /// In es, this message translates to:
  /// **'Descarga desde la página oficial y abre el APK en Archivos. No desinstales la app.'**
  String get updateManualAndroidHint;

  /// No description provided for @updateExportAndroidHint.
  ///
  /// In es, this message translates to:
  /// **'Puedes cancelar la descarga. Después podrás guardar el APK y abrirlo desde Archivos.'**
  String get updateExportAndroidHint;

  /// No description provided for @updateAutoAndroidHint.
  ///
  /// In es, this message translates to:
  /// **'La descarga se realiza aquí. Android te pedirá confirmar la instalación.'**
  String get updateAutoAndroidHint;

  /// No description provided for @updateWindowsHint.
  ///
  /// In es, this message translates to:
  /// **'El ZIP se descarga aquí. Después deberás extraerlo y cerrar la versión anterior desde la bandeja.'**
  String get updateWindowsHint;

  /// No description provided for @updateLater.
  ///
  /// In es, this message translates to:
  /// **'Más tarde'**
  String get updateLater;

  /// No description provided for @updateCancelDownload.
  ///
  /// In es, this message translates to:
  /// **'Cancelar descarga'**
  String get updateCancelDownload;

  /// No description provided for @updateDownloadFromWeb.
  ///
  /// In es, this message translates to:
  /// **'Descargar desde la web'**
  String get updateDownloadFromWeb;

  /// No description provided for @updateAction.
  ///
  /// In es, this message translates to:
  /// **'Actualizar'**
  String get updateAction;

  /// No description provided for @updateSaveApk.
  ///
  /// In es, this message translates to:
  /// **'Guardar APK'**
  String get updateSaveApk;

  /// No description provided for @updateInstallAction.
  ///
  /// In es, this message translates to:
  /// **'Instalar actualización'**
  String get updateInstallAction;

  /// No description provided for @updateShowZip.
  ///
  /// In es, this message translates to:
  /// **'Mostrar ZIP descargado'**
  String get updateShowZip;

  /// No description provided for @updateAvailableTitle.
  ///
  /// In es, this message translates to:
  /// **'Actualización disponible'**
  String get updateAvailableTitle;

  /// No description provided for @updatesSection.
  ///
  /// In es, this message translates to:
  /// **'Actualizaciones'**
  String get updatesSection;

  /// No description provided for @updateCheckOnStart.
  ///
  /// In es, this message translates to:
  /// **'Buscar al iniciar la app'**
  String get updateCheckOnStart;

  /// No description provided for @updateCheckOnStartSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Al abrir RP Music desde cero.'**
  String get updateCheckOnStartSubtitle;

  /// No description provided for @updateIncludePreviews.
  ///
  /// In es, this message translates to:
  /// **'Incluir versiones de prueba'**
  String get updateIncludePreviews;

  /// No description provided for @updateChecking.
  ///
  /// In es, this message translates to:
  /// **'Consultando…'**
  String get updateChecking;

  /// No description provided for @updateCheckNow.
  ///
  /// In es, this message translates to:
  /// **'Buscar actualizaciones'**
  String get updateCheckNow;

  /// No description provided for @updateViewAction.
  ///
  /// In es, this message translates to:
  /// **'Ver actualización'**
  String get updateViewAction;

  /// No description provided for @diagnosticsConsulting.
  ///
  /// In es, this message translates to:
  /// **'Consultando…'**
  String get diagnosticsConsulting;

  /// No description provided for @diagnosticsUnavailable.
  ///
  /// In es, this message translates to:
  /// **'No disponible'**
  String get diagnosticsUnavailable;

  /// No description provided for @diagnosticsActive.
  ///
  /// In es, this message translates to:
  /// **'activa'**
  String get diagnosticsActive;

  /// No description provided for @diagnosticsPaused.
  ///
  /// In es, this message translates to:
  /// **'pausada'**
  String get diagnosticsPaused;

  /// No description provided for @diagnosticsNoneRecorded.
  ///
  /// In es, this message translates to:
  /// **'ninguno registrado'**
  String get diagnosticsNoneRecorded;

  /// No description provided for @diagnosticsHeader.
  ///
  /// In es, this message translates to:
  /// **'RP Music {version} · diagnóstico multimedia'**
  String diagnosticsHeader(String version);

  /// No description provided for @diagnosticsPlaybackState.
  ///
  /// In es, this message translates to:
  /// **'Reproducción: {state}'**
  String diagnosticsPlaybackState(String state);

  /// No description provided for @diagnosticsAudioLine.
  ///
  /// In es, this message translates to:
  /// **'Audio: {state}; posición: {seconds}s; cola: {queue}; índice: {index}'**
  String diagnosticsAudioLine(String state, int seconds, int queue, int index);

  /// No description provided for @diagnosticsLastSystemError.
  ///
  /// In es, this message translates to:
  /// **'Último error del servicio: {error}'**
  String diagnosticsLastSystemError(String error);

  /// No description provided for @diagnosticsLastPlaybackError.
  ///
  /// In es, this message translates to:
  /// **'Último error de audio: {error}'**
  String diagnosticsLastPlaybackError(String error);

  /// No description provided for @diagnosticsRecentEvents.
  ///
  /// In es, this message translates to:
  /// **'Eventos recientes (sesión actual):'**
  String get diagnosticsRecentEvents;

  /// No description provided for @diagnosticsOperationFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo completar la operación.'**
  String get diagnosticsOperationFailed;

  /// No description provided for @diagnosticsCopyText.
  ///
  /// In es, this message translates to:
  /// **'Copiar texto'**
  String get diagnosticsCopyText;

  /// No description provided for @diagnosticsTextCopied.
  ///
  /// In es, this message translates to:
  /// **'Texto copiado.'**
  String get diagnosticsTextCopied;

  /// No description provided for @diagnosticsExportLog.
  ///
  /// In es, this message translates to:
  /// **'Exportar log'**
  String get diagnosticsExportLog;

  /// No description provided for @diagnosticsExportCancelled.
  ///
  /// In es, this message translates to:
  /// **'Exportación cancelada.'**
  String get diagnosticsExportCancelled;

  /// No description provided for @diagnosticsLogExported.
  ///
  /// In es, this message translates to:
  /// **'Log exportado.'**
  String get diagnosticsLogExported;

  /// No description provided for @diagnosticsImportLog.
  ///
  /// In es, this message translates to:
  /// **'Importar log'**
  String get diagnosticsImportLog;

  /// No description provided for @diagnosticsImportCancelled.
  ///
  /// In es, this message translates to:
  /// **'Importación cancelada.'**
  String get diagnosticsImportCancelled;

  /// No description provided for @diagnosticsLogTooLarge.
  ///
  /// In es, this message translates to:
  /// **'El log supera 256 KB.'**
  String get diagnosticsLogTooLarge;

  /// No description provided for @diagnosticsLogImported.
  ///
  /// In es, this message translates to:
  /// **'Log importado para lectura. No se ejecuta ni se envía a ningún servidor.'**
  String get diagnosticsLogImported;

  /// No description provided for @mediaToolsCreateEdit.
  ///
  /// In es, this message translates to:
  /// **'Crear un edit'**
  String get mediaToolsCreateEdit;

  /// No description provided for @mediaToolsQueryFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudieron consultar los complementos.'**
  String get mediaToolsQueryFailed;

  /// No description provided for @mediaToolsWindowsPending.
  ///
  /// In es, this message translates to:
  /// **'El editor para Windows está pendiente. RP Music conserva la reproducción habitual.'**
  String get mediaToolsWindowsPending;

  /// No description provided for @mediaToolsInstallHint.
  ///
  /// In es, this message translates to:
  /// **'Instala el complemento RP Edits para crear vídeos. Se instala por separado y no modifica tu música.'**
  String get mediaToolsInstallHint;

  /// No description provided for @mediaToolsEditCopy.
  ///
  /// In es, this message translates to:
  /// **'Editar una copia de esta canción'**
  String get mediaToolsEditCopy;

  /// No description provided for @mediaToolsOpenFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir el editor. Revisa su instalación y vuelve a intentarlo.'**
  String get mediaToolsOpenFailed;

  /// No description provided for @themeModeTitle.
  ///
  /// In es, this message translates to:
  /// **'Modo de tema'**
  String get themeModeTitle;

  /// No description provided for @themeModeSystem.
  ///
  /// In es, this message translates to:
  /// **'Seguir al sistema'**
  String get themeModeSystem;

  /// No description provided for @themeModeLight.
  ///
  /// In es, this message translates to:
  /// **'Tema claro'**
  String get themeModeLight;

  /// No description provided for @hapticFeedback.
  ///
  /// In es, this message translates to:
  /// **'Respuesta háptica'**
  String get hapticFeedback;

  /// No description provided for @hapticFeedbackSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Vibración suave al deslizar la barra o pulsar controles principales.'**
  String get hapticFeedbackSubtitle;

  /// No description provided for @enabledLabel.
  ///
  /// In es, this message translates to:
  /// **'Activado'**
  String get enabledLabel;

  /// No description provided for @disabledLabel.
  ///
  /// In es, this message translates to:
  /// **'Desactivado'**
  String get disabledLabel;

  /// No description provided for @skipSilenceTitle.
  ///
  /// In es, this message translates to:
  /// **'Omitir silencios'**
  String get skipSilenceTitle;

  /// No description provided for @skipSilenceSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Salta tramos largos en silencio durante la reproducción.'**
  String get skipSilenceSubtitle;

  /// No description provided for @audioFocusSection.
  ///
  /// In es, this message translates to:
  /// **'Auriculares e interrupciones'**
  String get audioFocusSection;

  /// No description provided for @pauseOnDisconnectTitle.
  ///
  /// In es, this message translates to:
  /// **'Pausar al desconectar auriculares'**
  String get pauseOnDisconnectTitle;

  /// No description provided for @pauseOnDisconnectSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Detiene la música automáticamente si desconectas auriculares o Bluetooth.'**
  String get pauseOnDisconnectSubtitle;

  /// No description provided for @audioInterruptionsTitle.
  ///
  /// In es, this message translates to:
  /// **'Al recibir interrupciones'**
  String get audioInterruptionsTitle;

  /// No description provided for @audioInterruptionPause.
  ///
  /// In es, this message translates to:
  /// **'Pausar y reanudar'**
  String get audioInterruptionPause;

  /// No description provided for @audioInterruptionDuck.
  ///
  /// In es, this message translates to:
  /// **'Bajar volumen'**
  String get audioInterruptionDuck;

  /// No description provided for @audioInterruptionIgnore.
  ///
  /// In es, this message translates to:
  /// **'Ignorar'**
  String get audioInterruptionIgnore;

  /// No description provided for @lyricFontSizeTitle.
  ///
  /// In es, this message translates to:
  /// **'Tamaño de letra'**
  String get lyricFontSizeTitle;

  /// No description provided for @lyricFontSizeCompact.
  ///
  /// In es, this message translates to:
  /// **'Compacto'**
  String get lyricFontSizeCompact;

  /// No description provided for @lyricFontSizeNormal.
  ///
  /// In es, this message translates to:
  /// **'Normal'**
  String get lyricFontSizeNormal;

  /// No description provided for @lyricFontSizeLarge.
  ///
  /// In es, this message translates to:
  /// **'Grande'**
  String get lyricFontSizeLarge;

  /// No description provided for @keepScreenOnLyricsTitle.
  ///
  /// In es, this message translates to:
  /// **'Mantener pantalla encendida'**
  String get keepScreenOnLyricsTitle;

  /// No description provided for @keepScreenOnLyricsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Evita que la pantalla se apague mientras ves las letras.'**
  String get keepScreenOnLyricsSubtitle;

  /// No description provided for @cacheAndMaintenanceSection.
  ///
  /// In es, this message translates to:
  /// **'Caché y mantenimiento'**
  String get cacheAndMaintenanceSection;

  /// No description provided for @storageCacheTitle.
  ///
  /// In es, this message translates to:
  /// **'Caché almacenada'**
  String get storageCacheTitle;

  /// No description provided for @storageCacheCalculating.
  ///
  /// In es, this message translates to:
  /// **'Calculando tamaño…'**
  String get storageCacheCalculating;

  /// No description provided for @storageCacheBreakdown.
  ///
  /// In es, this message translates to:
  /// **'Miniaturas: {thumbnails} · Retratos: {portraits} · Letras: {lyrics}'**
  String storageCacheBreakdown(
    String thumbnails,
    String portraits,
    String lyrics,
  );

  /// No description provided for @clearCacheAction.
  ///
  /// In es, this message translates to:
  /// **'Limpiar caché visual'**
  String get clearCacheAction;

  /// No description provided for @clearCacheConfirmTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Limpiar caché visual?'**
  String get clearCacheConfirmTitle;

  /// No description provided for @clearCacheConfirmBody.
  ///
  /// In es, this message translates to:
  /// **'Elimina las miniaturas de portadas y retratos cacheados para liberar espacio. Tus listas, favoritos, letras y estadísticas no se borran.'**
  String get clearCacheConfirmBody;

  /// No description provided for @cacheClearedMessage.
  ///
  /// In es, this message translates to:
  /// **'Caché visual limpiada.'**
  String get cacheClearedMessage;

  /// No description provided for @rescanMetadataTitle.
  ///
  /// In es, this message translates to:
  /// **'Reescanear metadatos'**
  String get rescanMetadataTitle;

  /// No description provided for @rescanMetadataSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Vuelve a leer título, artista, álbum y carátulas de tu biblioteca.'**
  String get rescanMetadataSubtitle;

  /// No description provided for @rescanMetadataDone.
  ///
  /// In es, this message translates to:
  /// **'Metadatos actualizados.'**
  String get rescanMetadataDone;

  /// No description provided for @backupSectionSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Estadísticas, listas locales y favoritos'**
  String get backupSectionSubtitle;

  /// No description provided for @playlistsBackupSection.
  ///
  /// In es, this message translates to:
  /// **'Listas y favoritos'**
  String get playlistsBackupSection;

  /// No description provided for @exportPlaylistsTitle.
  ///
  /// In es, this message translates to:
  /// **'Exportar listas y favoritos'**
  String get exportPlaylistsTitle;

  /// No description provided for @exportPlaylistsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Guarda tus listas manuales y favoritos en un archivo JSON.'**
  String get exportPlaylistsSubtitle;

  /// No description provided for @restorePlaylistsTitle.
  ///
  /// In es, this message translates to:
  /// **'Restaurar listas y favoritos'**
  String get restorePlaylistsTitle;

  /// No description provided for @restorePlaylistsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Importa y fusiona un respaldo previo desde JSON.'**
  String get restorePlaylistsSubtitle;

  /// No description provided for @restorePlaylistsConfirm.
  ///
  /// In es, this message translates to:
  /// **'Se añadirán los favoritos y se actualizarán las listas manuales incluidas en el archivo. Tus demás listas locales se conservan.'**
  String get restorePlaylistsConfirm;

  /// No description provided for @playlistsBackupSaved.
  ///
  /// In es, this message translates to:
  /// **'Respaldo de listas guardado.'**
  String get playlistsBackupSaved;

  /// No description provided for @playlistsBackupRestored.
  ///
  /// In es, this message translates to:
  /// **'Restauradas {playlists} listas y {favorites} favoritos.'**
  String playlistsBackupRestored(int playlists, int favorites);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'it',
    'ja',
    'pt',
    'ru',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
