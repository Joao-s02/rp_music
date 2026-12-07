// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'RP Music';

  @override
  String get navLibrary => 'Библиотека';

  @override
  String get navDailyMix => 'Микс дня';

  @override
  String get navSettings => 'Настройки';

  @override
  String get cancel => 'Отмена';

  @override
  String get save => 'Сохранить';

  @override
  String get apply => 'Применить';

  @override
  String get delete => 'Удалить';

  @override
  String get close => 'Закрыть';

  @override
  String get back => 'Назад';

  @override
  String get retry => 'Повторить';

  @override
  String get understood => 'Понятно';

  @override
  String get undo => 'Отменить';

  @override
  String get play => 'Воспроизвести';

  @override
  String get pause => 'Пауза';

  @override
  String get previous => 'Предыдущий';

  @override
  String get next => 'Следующий';

  @override
  String get shuffle => 'Перемешать';

  @override
  String get repeatOff => 'Повтор выключен';

  @override
  String get repeatOne => 'Повтор трека';

  @override
  String get repeatAll => 'Повтор всего';

  @override
  String get favorite => 'Избранное';

  @override
  String get localAudio => 'Локальное аудио';

  @override
  String get audioFormatFallback => 'Аудио';

  @override
  String get chooseSongPrompt => 'Выберите трек';

  @override
  String get yourLocalLibrary => 'Ваша локальная библиотека';

  @override
  String get unknownArtist => 'Неизвестный исполнитель';

  @override
  String get noSong => 'Нет трека';

  @override
  String get libraryViewTitle => 'Вид библиотеки';

  @override
  String get libraryCategorySongs => 'Треки';

  @override
  String get libraryCategoryAlbums => 'Альбомы';

  @override
  String get libraryCategoryArtists => 'Исполнители';

  @override
  String get libraryCategoryFolders => 'Папки';

  @override
  String get libraryCategoryFavorites => 'Избранное';

  @override
  String get libraryCategoryPlaylists => 'Плейлисты';

  @override
  String libraryTrackCountStatus(int count) {
    return 'Библиотека · $count треков';
  }

  @override
  String libraryTrackCountScanningStatus(int count, int processed, int total) {
    return 'Библиотека · $count треков · Метаданные $processed/$total';
  }

  @override
  String get search => 'Поиск';

  @override
  String get searchSongs => 'Поиск треков';

  @override
  String get closeSearch => 'Закрыть поиск';

  @override
  String get searchInYourMusic => 'Поиск по вашей музыке';

  @override
  String get recentSearches => 'Недавние запросы';

  @override
  String get clearHistory => 'Очистить историю';

  @override
  String get searchPrompt => 'Ищите треки, исполнителей, альбомы или плейлисты';

  @override
  String get seeLess => 'Свернуть';

  @override
  String seeAllCount(int count) {
    return 'Показать все ($count)';
  }

  @override
  String get noResults => 'Ничего не найдено';

  @override
  String get noResultsDot => 'Ничего не найдено.';

  @override
  String get songOptionsTooltip => 'Параметры трека';

  @override
  String goToAlbumItem(String album) {
    return 'К альбому · $album';
  }

  @override
  String goToArtistItem(String artist) {
    return 'К исполнителю · $artist';
  }

  @override
  String get moreOptions => 'Ещё';

  @override
  String get newPlaylist => 'Новый плейлист';

  @override
  String get libraryOptionsTooltip => 'Параметры библиотеки';

  @override
  String get chooseFolder => 'Выбрать папку';

  @override
  String get folderShort => 'Папка';

  @override
  String get openingYourLibrary => 'Открытие библиотеки…';

  @override
  String get favoritesEmpty => 'Здесь появятся ваши избранные треки.';

  @override
  String get emptyTracksFallback =>
      'Треков нет. Обновите папку или измените запрос.';

  @override
  String get pullToRefreshLibrary => 'Обновить библиотеку';

  @override
  String get filtering => 'Сортировка';

  @override
  String get playNext => 'Воспроизвести далее';

  @override
  String get addToEndOfQueue => 'Добавить в конец очереди';

  @override
  String get refresh => 'Обновить';

  @override
  String get orderTooltip => 'Сортировка';

  @override
  String get sortSongs => 'Сортировать треки';

  @override
  String get sortPlaylists => 'Сортировать плейлисты';

  @override
  String get descending => 'По убыванию';

  @override
  String get ascending => 'По возрастанию';

  @override
  String get sortByTitle => 'Название';

  @override
  String get sortByArtist => 'Исполнитель';

  @override
  String get sortByAlbum => 'Альбом';

  @override
  String get sortByDuration => 'Длительность';

  @override
  String get sortByModified => 'Дата изменения';

  @override
  String get sortBySize => 'Размер';

  @override
  String get sortByFilename => 'Имя файла';

  @override
  String get sortByName => 'Имя';

  @override
  String get sortBySongCount => 'Количество треков';

  @override
  String get rootFolder => 'Корневая папка';

  @override
  String songsCount(int count) {
    return '$count треков';
  }

  @override
  String songsCountWithArtist(int count, String artist) {
    return '$count треков · $artist';
  }

  @override
  String tracksCount(int count) {
    return '$count треков';
  }

  @override
  String get playAlbum => 'Включить альбом';

  @override
  String get addAlbumToPlaylist => 'Добавить альбом в плейлист';

  @override
  String get createNewPlaylist => 'Создать новый плейлист';

  @override
  String get albumAddedToPlaylist => 'Альбом добавлен в плейлист';

  @override
  String get addedNext => 'Добавлено следующим';

  @override
  String get addedToQueue => 'Добавлено в очередь';

  @override
  String get removedFromPlaylist => 'Удалено из плейлиста';

  @override
  String get removeFromThisPlaylist => 'Удалить из этого плейлиста';

  @override
  String get addToFavorites => 'Добавить в избранное';

  @override
  String get removeFromFavorites => 'Убрать из избранного';

  @override
  String get addToPlaylist => 'Добавить в плейлист';

  @override
  String get songDetails => 'Сведения о треке';

  @override
  String get deleteFromDevice => 'Удалить с устройства';

  @override
  String get createPlaylistLabel => 'Создать плейлист';

  @override
  String get chooseNewPlaylistName => 'Выберите новое название для плейлиста.';

  @override
  String get addAction => 'Добавить';

  @override
  String get playlistOptionsTooltip => 'Параметры плейлиста';

  @override
  String get changeCover => 'Изменить обложку';

  @override
  String get deletePlaylist => 'Удалить плейлист';

  @override
  String playlistMissingCount(int count) {
    return '$count треков недоступны в этой папке';
  }

  @override
  String get playlistMissingSubtitle =>
      'Они сохраняются на случай, если вы вернётесь к прежней папке.';

  @override
  String get removeAction => 'Убрать';

  @override
  String get savedAutomaticPlaylist => 'Сохранённый автоплейлист';

  @override
  String get localPlaylistLabel => 'ЛОКАЛЬНЫЙ ПЛЕЙЛИСТ';

  @override
  String playlistDescription(int count, int minutes) {
    return '$count треков · $minutes мин';
  }

  @override
  String playlistDescriptionMissing(int count, int minutes, int missing) {
    return '$count треков · $minutes мин · $missing недоступны';
  }

  @override
  String get mixActive => 'Микс активен';

  @override
  String get enableMix => 'Включить микс';

  @override
  String get playlistEmptyOutsideFolder =>
      'Треки этого плейлиста находятся вне текущей папки.';

  @override
  String get playlistEmptyAddFromLibrary =>
      'Добавьте треки из меню библиотеки.';

  @override
  String get createPlaylistEmpty =>
      'Создайте плейлист, чтобы собрать любимую музыку.';

  @override
  String playlistAvailableCount(int count) {
    return 'Доступно: $count';
  }

  @override
  String playlistAvailableCountMissing(int count, int missing) {
    return 'Доступно: $count · недоступно: $missing';
  }

  @override
  String deletePlaylistConfirm(String name) {
    return 'Удалить «$name»? Треки останутся на устройстве и в библиотеке.';
  }

  @override
  String get mixSavedSnack => 'Микс сохранён в Библиотека → Плейлисты';

  @override
  String get viewPlaylist => 'Открыть';

  @override
  String get deleteFromDeviceTitle => 'Удалить с устройства?';

  @override
  String deleteFromDeviceConfirm(String title) {
    return 'Файл «$title» будет удалён с устройства, а также из избранного и плейлистов. Это действие нельзя отменить.';
  }

  @override
  String get deleteFileButton => 'Удалить файл';

  @override
  String get newPlaylistTitle => 'Новый плейлист';

  @override
  String get nameLabel => 'Название';

  @override
  String get createAction => 'Создать';

  @override
  String get chooseOwnImage => 'Выбрать изображение';

  @override
  String get useAutomaticMosaic => 'Использовать авто-мозаику';

  @override
  String get imageMaxSizeError => 'Выберите изображение размером до 8 МБ.';

  @override
  String get imageTooManyPixelsError =>
      'Слишком большое разрешение изображения.';

  @override
  String get imageSaveError => 'Не удалось сохранить изображение.';

  @override
  String get backToAlbums => 'Назад к альбомам';

  @override
  String get albumOptionsTooltip => 'Параметры альбома';

  @override
  String get localAlbumLabel => 'ЛОКАЛЬНЫЙ АЛЬБОМ';

  @override
  String get variousArtists => 'Разные исполнители';

  @override
  String albumDescriptionKnown(int count, String duration) {
    return '$count треков · известно $duration';
  }

  @override
  String albumTrackCount(int count) {
    return '$count треков';
  }

  @override
  String get currentQueueTab => 'Текущая очередь';

  @override
  String get albumTracksTab => 'Треки альбома';

  @override
  String get albumNoMatchingTracks => 'В этом альбоме нет подходящих треков.';

  @override
  String get albumQueueEmpty =>
      'Очередь пуста. Запустите альбом, чтобы начать.';

  @override
  String get noIndexedMusicBadge => '● Нет индексированной музыки · 0 треков';

  @override
  String get emptyLibraryTitle => 'В библиотеке пока тихо';

  @override
  String get emptyLibrarySubtitle =>
      'RP Music воспроизводит локальные аудиофайлы на вашем устройстве без интернета и учётной записи.';

  @override
  String get openingFolder => 'Открытие папки…';

  @override
  String get scanDevice => 'Сканировать устройство';

  @override
  String get subfoldersIncludedNote => 'Вложенные папки также будут включены.';

  @override
  String get suggestedQuickPaths => 'БЫСТРЫЕ ПУТИ';

  @override
  String get commonFolder => 'Обычная папка';

  @override
  String get sdCard => 'SD-карта';

  @override
  String get chooseIfAvailable => 'Выбрать при наличии';

  @override
  String get welcomeTitle1 => 'Ваша музыка, ваши правила';

  @override
  String get welcomeDesc1 =>
      'Слушайте свои файлы в RP Music без аккаунта и подключения к сети.';

  @override
  String get welcomeTitle2 => 'Выберите источник музыки';

  @override
  String get welcomeDesc2 =>
      'Выберите папку с музыкой или просканируйте устройство на совместимые аудиофайлы.';

  @override
  String get welcomeTitle3 => 'Управление под рукой';

  @override
  String get welcomeDesc3 =>
      'Включите уведомления плеера для управления из системы Android. Настроить можно и позже.';

  @override
  String get welcomeTitle4 => 'Нажмите Play';

  @override
  String get welcomeDesc4 =>
      'Выберите трек в Библиотеке и откройте плеер на нижней панели, чтобы смотреть очередь, текст или настраивать звук.';

  @override
  String get changeFolder => 'Сменить папку';

  @override
  String libraryReadyCount(int count) {
    return 'Библиотека готова · $count треков';
  }

  @override
  String get notificationsEnabled => 'Уведомления включены';

  @override
  String get allowNotifications => 'Разрешить уведомления';

  @override
  String stepOfTotal(int step, int total) {
    return 'Шаг $step из $total';
  }

  @override
  String get openLibrary => 'Открыть библиотеку';

  @override
  String get chooseLater => 'Выбрать позже';

  @override
  String get continueAction => 'Продолжить';

  @override
  String get openPlayerTooltip => 'Открыть плеер';

  @override
  String get nowPlayingTitle => 'Сейчас играет';

  @override
  String get minimizePlayerLabel => 'Свернуть плеер';

  @override
  String get showNavigationTooltip => 'Показать навигацию';

  @override
  String get audioOutput => 'Вывод звука';

  @override
  String get changeAudioOutputTooltip => 'Изменить вывод звука';

  @override
  String get soundSettings => 'Настройки звука';

  @override
  String get bluetoothDevices => 'Устройства Bluetooth';

  @override
  String get audioOutputChangeFailed =>
      'Не удалось изменить устройство вывода.';

  @override
  String get windowsSoundSettingsHint =>
      'Откройте Система > Звук для смены вывода.';

  @override
  String get lyrics => 'Текст';

  @override
  String get queue => 'Очередь';

  @override
  String get volume => 'Громкость';

  @override
  String get mute => 'Без звука';

  @override
  String get unmute => 'Включить звук';

  @override
  String volumePercentSemantic(int percent) {
    return 'Громкость $percent процентов';
  }

  @override
  String get playerOptionsTooltip => 'Параметры плеера';

  @override
  String get goToAlbum => 'Перейти к альбому';

  @override
  String get equalizer => 'Эквалайзер';

  @override
  String get shareSong => 'Поделиться треком';

  @override
  String get shareSongFailed => 'Не удалось поделиться треком.';

  @override
  String get sleepTimer => 'Таймер сна';

  @override
  String sleepTimerRemaining(int minutes) {
    return 'Осталось $minutes мин';
  }

  @override
  String minutesShort(int minutes) {
    return '$minutes мин';
  }

  @override
  String get cancelTimer => 'Отменить таймер';

  @override
  String get timerCancelled => 'Таймер отменён';

  @override
  String timerPausedInMinutes(int minutes) {
    return 'Воспроизведение остановится через $minutes мин';
  }

  @override
  String get detailTitle => 'Название';

  @override
  String get detailArtists => 'Исполнители';

  @override
  String get detailAlbum => 'Альбом';

  @override
  String get detailSource => 'Источник';

  @override
  String get detailFormat => 'Формат';

  @override
  String get detailDuration => 'Длительность';

  @override
  String get detailTrack => 'Трек';

  @override
  String get detailDisc => 'Диск';

  @override
  String get detailSize => 'Размер';

  @override
  String get detailLocation => 'Расположение';

  @override
  String get closeQueue => 'Закрыть очередь';

  @override
  String get recentlyPlayed => 'Недавно прослушано';

  @override
  String get editMix => 'Настроить микс';

  @override
  String get shuffleEnabled => 'Перемешивание включено';

  @override
  String get unlockOrder => 'Разблокировать порядок';

  @override
  String get lockOrder => 'Заблокировать порядок';

  @override
  String get disableQueueRepeat => 'Отключить повтор очереди';

  @override
  String get repeatQueueForever => 'Повторять очередь бесконечно';

  @override
  String get shuffleQueue => 'Перемешать очередь';

  @override
  String get clearPending => 'Очистить следующие';

  @override
  String playingNowArtist(String artist) {
    return 'Сейчас играет · $artist';
  }

  @override
  String get upNext => 'Далее';

  @override
  String get noPendingSongs => 'Нет ожидающих треков';

  @override
  String get moveNext => 'Поставить следующим';

  @override
  String get moveUp => 'Выше';

  @override
  String get moveDown => 'Ниже';

  @override
  String get removeFromQueue => 'Убрать из очереди';

  @override
  String get songRemovedFromQueue => 'Трек убран';

  @override
  String get dragToReorder => 'Перетащите для изменения порядка';

  @override
  String get removedFromFavorites => 'Убрано из избранного';

  @override
  String get eqBasic => 'Базовый';

  @override
  String get eqAdvanced => 'Расширенный';

  @override
  String get eqUnavailable => 'Эквалайзер недоступен на этом устройстве.';

  @override
  String get eqOpenSongForBands => 'Включите трек, чтобы загрузить полосы.';

  @override
  String get eqDeviceNoGain => 'Устройство не позволяет менять усиление полос.';

  @override
  String get eqPresets => 'Пресеты';

  @override
  String get eqPresetFlat => 'Ровный';

  @override
  String get eqPresetBass => 'Басы';

  @override
  String get eqPresetVocals => 'Вокал';

  @override
  String get eqPresetTreble => 'Высокие';

  @override
  String get eqBassLevel => 'Уровень басов';

  @override
  String get eqTrebleLevel => 'Уровень высоких';

  @override
  String get eqAndroidBandsNote =>
      'Кривая подстраивается под полосы эквалайзера Android. Параметрические фильтры и эффекты недоступны.';

  @override
  String get eqPreamp => 'Предусиление';

  @override
  String get eqStereoBalance => 'Стереобаланс';

  @override
  String get eqBalanceCenter => 'Центр';

  @override
  String eqBalanceLeft(int percent) {
    return '$percent% лев.';
  }

  @override
  String eqBalanceRight(int percent) {
    return '$percent% прав.';
  }

  @override
  String get eqPeakLimiter => 'Лимитер пиков';

  @override
  String get eqNoDynamics =>
      'Эта сборка не поддерживает предусиление, баланс и лимитер.';

  @override
  String get eqParametricFilters => 'Параметрические фильтры';

  @override
  String get eqRemoveFilter => 'Удалить фильтр';

  @override
  String get eqAddFilter => 'Добавить фильтр';

  @override
  String get eqSavedProfiles => 'Сохранённые профили';

  @override
  String eqProfileOptions(String name) {
    return 'Параметры $name';
  }

  @override
  String get eqExport => 'Экспорт';

  @override
  String get eqSaveProfile => 'Сохранить профиль';

  @override
  String get eqImportProfile => 'Импорт профиля';

  @override
  String get eqProfileName => 'Название профиля';

  @override
  String get eqProfileTooLarge => 'Файл профиля слишком большой.';

  @override
  String get eqOperationFailed => 'Не удалось выполнить операцию эквалайзера.';

  @override
  String eqFilterValueRange(double min, double max) {
    return 'Введите значение от $min до $max.';
  }

  @override
  String get eqParametricFilter => 'Параметрический фильтр';

  @override
  String get eqFrequencyHz => 'Частота (Гц)';

  @override
  String get eqGainDb => 'Усиление (дБ)';

  @override
  String get eqQFactor => 'Добротность Q · полоса';

  @override
  String get profile => 'Профиль';

  @override
  String get profileCardSubtitle => 'Ваш профиль, статистика и RP Rewind';

  @override
  String get editProfile => 'Изменить профиль';

  @override
  String get yourProfile => 'Ваш профиль';

  @override
  String get addPhoto => 'Добавить фото';

  @override
  String get changePhoto => 'Сменить фото';

  @override
  String get removePhoto => 'Удалить фото';

  @override
  String get usernameLabel => 'Имя пользователя';

  @override
  String get profileLocalNotice =>
      'Ваш профиль сохраняется на этом устройстве.';

  @override
  String get saveProfile => 'Сохранить профиль';

  @override
  String get profileInvalidImage => 'Выберите изображение размером до 12 МБ.';

  @override
  String get profileSaveFailed => 'Не удалось сохранить профиль.';

  @override
  String get noListensYet => 'Прослушиваний пока нет.';

  @override
  String get statsWelcome => 'Добро пожаловать в статистику';

  @override
  String statsWelcomeUser(String name) {
    return 'Ваша статистика, $name';
  }

  @override
  String get playbackTimeSection => 'Время воспроизведения';

  @override
  String get today => 'Сегодня';

  @override
  String get thisWeek => 'На этой неделе';

  @override
  String get thisMonth => 'В этом месяце';

  @override
  String get yourActivitySection => 'Ваша активность';

  @override
  String get period => 'Период';

  @override
  String get last7Days => 'Последние 7 дней';

  @override
  String get last30Days => 'Последние 30 дней';

  @override
  String get allHistory => 'Вся история';

  @override
  String listensCount(int count) {
    return 'Прослушиваний: $count';
  }

  @override
  String differentSongsCount(int count) {
    return 'Разных треков: $count';
  }

  @override
  String get currentStreak => 'Текущая серия';

  @override
  String get longestStreak => 'Лучшая серия';

  @override
  String get streakOneDay => '1 день';

  @override
  String streakManyDays(int days) {
    return '$days дн.';
  }

  @override
  String get monthlyActivity => 'Активность по месяцам';

  @override
  String get dailyActivity => 'Активность по дням';

  @override
  String get noActivityYet => 'Активности пока нет.';

  @override
  String listensForBucket(String label) {
    return 'Прослушивания за $label';
  }

  @override
  String get top5Songs => 'Топ-5 треков';

  @override
  String get oldListensHistoryNote =>
      'Старые прослушивания без дневной детализации учитываются в рейтинге за всю историю.';

  @override
  String get noListensRecorded => 'Прослушиваний пока нет';

  @override
  String get songCountThresholdNote =>
      'Трек засчитывается после 30 секунд прослушивания.';

  @override
  String get top5Artists => 'Топ-5 исполнителей';

  @override
  String get noArtistsInPeriod => 'За этот период исполнителей пока нет.';

  @override
  String get listeningHabits => 'Привычки прослушивания';

  @override
  String get noListeningTimeYet => 'Время прослушивания ещё не записано';

  @override
  String get favoriteDay => 'Любимый день';

  @override
  String get mostIntenseDay => 'Самый активный день';

  @override
  String get averagePerListeningDay => 'В среднем за день';

  @override
  String get weekdayMonShort => 'пн';

  @override
  String get weekdayTueShort => 'вт';

  @override
  String get weekdayWedShort => 'ср';

  @override
  String get weekdayThuShort => 'чт';

  @override
  String get weekdayFriShort => 'пт';

  @override
  String get weekdaySatShort => 'сб';

  @override
  String get weekdaySunShort => 'вс';

  @override
  String get weekdayMon => 'Понедельник';

  @override
  String get weekdayTue => 'Вторник';

  @override
  String get weekdayWed => 'Среда';

  @override
  String get weekdayThu => 'Четверг';

  @override
  String get weekdayFri => 'Пятница';

  @override
  String get weekdaySat => 'Суббота';

  @override
  String get weekdaySun => 'Воскресенье';

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours ч $minutes мин';
  }

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '$minutes мин $seconds с';
  }

  @override
  String durationSeconds(int seconds) {
    return '$seconds с';
  }

  @override
  String get listeningHistorySection => 'История прослушиваний';

  @override
  String get saveBackup => 'Сохранить копию';

  @override
  String get saveBackupSubtitle =>
      'Выберите, куда сохранить файл JSON. Его также можно загрузить на Диск.';

  @override
  String get restoreBackup => 'Восстановить копию';

  @override
  String get restoreBackupSubtitle => 'Выберите файл статистики RP Music.';

  @override
  String get backupIncompatible =>
      'Копия несовместима, повреждена или превышает 32 МБ.';

  @override
  String get operationFailedTryAgain =>
      'Не удалось выполнить операцию. Попробуйте снова.';

  @override
  String get backupExceeds32Mb => 'Размер копии превышает 32 МБ.';

  @override
  String get backupSaved => 'Копия статистики сохранена.';

  @override
  String get restoreStatsTitle => 'Восстановить статистику?';

  @override
  String get restoreStatsConfirm =>
      'Копия заменит историю прослушиваний на этом устройстве.';

  @override
  String get restoreAction => 'Восстановить';

  @override
  String get statsRestored => 'Статистика восстановлена.';

  @override
  String get rewindTitle => 'RP Rewind';

  @override
  String get rewindArrivesDec31 => 'Ваш Rewind выйдет 31 декабря';

  @override
  String get rewindNotAvailableYet => 'Rewind пока недоступен';

  @override
  String get rewindLocalNote =>
      'Итоги года готовятся на основе прослушиваний с этого устройства.';

  @override
  String yourRewindYear(int year) {
    return 'Ваш RP Rewind $year';
  }

  @override
  String rewindYearTitle(int year) {
    return 'RP Rewind $year';
  }

  @override
  String get rewindExportFailed => 'Не удалось экспортировать Rewind.';

  @override
  String rewindSongsAndArtists(int songs, int artists) {
    return '$songs треков · $artists исполнителей';
  }

  @override
  String rewindBestStreak(int days) {
    return 'Лучшая серия · $days дн.';
  }

  @override
  String rewindMostActiveDay(String date) {
    return 'Самый активный день · $date';
  }

  @override
  String rewindMostActiveMonth(int month, int year) {
    return 'Самый активный месяц · $month/$year';
  }

  @override
  String rewindTopGenre(String genre) {
    return 'Любимый жанр · $genre';
  }

  @override
  String rewindMinutesShort(int minutes) {
    return '$minutes мин';
  }

  @override
  String rewindArtistOfYearLabel(String artist) {
    return 'Исполнитель года · $artist';
  }

  @override
  String rewindSinceDate(String date, String name) {
    return 'С $date · $name';
  }

  @override
  String get rewindMyMusicalYear => 'Мой музыкальный год';

  @override
  String get rewindYourMusicalYear => 'Ваш музыкальный год';

  @override
  String rewindListensSince(String date) {
    return 'Прослушивания с $date';
  }

  @override
  String get rewindListeningTime => 'Время прослушивания';

  @override
  String rewindMinutesLong(int minutes) {
    return '$minutes мин.';
  }

  @override
  String get rewindYourSongOfYear => 'Ваш трек года';

  @override
  String get rewindYourArtistOfYear => 'Ваш исполнитель года';

  @override
  String get rewindHowYouListened => 'Как вы слушали';

  @override
  String get rewindFormatStory => 'История';

  @override
  String get rewindFormatSquare => 'Квадрат';

  @override
  String get rewindFormatPortrait => 'Вертикально';

  @override
  String get rewindCoverColor => 'Цвет обложки';

  @override
  String get rewindSavePng => 'Сохранить PNG';

  @override
  String get shareAction => 'Поделиться';

  @override
  String get appearLessInMix => 'Будет реже появляться в миксе';

  @override
  String get dailyMixAddSongs =>
      'Добавьте треки в библиотеку, чтобы слушать микс дня.';

  @override
  String get dailyMixUnavailable =>
      'Треки сегодняшнего микса больше не доступны в библиотеке.';

  @override
  String get regenerateMix => 'Обновить микс';

  @override
  String get dailyMixFavsOnly => 'Подборка с вашими любимыми треками.';

  @override
  String get dailyMixSelectionToday =>
      'Подборка из вашей библиотеки на сегодня.';

  @override
  String dailyMixFavsAndArtists(String artists) {
    return 'Ваше избранное и музыка $artists.';
  }

  @override
  String dailyMixTodayWithArtists(String artists) {
    return 'Подборка на сегодня с $artists.';
  }

  @override
  String todayYourMixIs(String title) {
    return 'Сегодняшний микс: $title';
  }

  @override
  String mixSongsAndDescription(int count, String description) {
    return '$count треков · $description';
  }

  @override
  String playTrackTitle(String title) {
    return 'Включить $title';
  }

  @override
  String get playMix => 'Включить микс';

  @override
  String get playMixShuffle => 'Случайный порядок';

  @override
  String get mixPreferences => 'Настройки микса';

  @override
  String mixResetDislikedPrompt(int count) {
    return 'Вы отметили $count треков как «Не интересно». Включить их снова с обычной частотой?';
  }

  @override
  String get resetAction => 'Сбросить';

  @override
  String get saveAsPlaylist => 'Сохранить как плейлист';

  @override
  String get holdSongForRecommendations =>
      'Удерживайте трек, чтобы настроить рекомендации.';

  @override
  String get notInterested => 'Не интересно';

  @override
  String get notInterestedSubtitle => 'Показывать реже и обновить микс';

  @override
  String get collageStyle => 'Стиль коллажа';

  @override
  String get collageMosaic => 'Мозаика';

  @override
  String get collageOrbit => 'Орбита';

  @override
  String get collageCutouts => 'Вырезки';

  @override
  String get collageFan => 'Веер';

  @override
  String get monthJanShort => 'янв';

  @override
  String get monthFebShort => 'фев';

  @override
  String get monthMarShort => 'мар';

  @override
  String get monthAprShort => 'апр';

  @override
  String get monthMayShort => 'май';

  @override
  String get monthJunShort => 'июн';

  @override
  String get monthJulShort => 'июл';

  @override
  String get monthAugShort => 'авг';

  @override
  String get monthSepShort => 'сен';

  @override
  String get monthOctShort => 'окт';

  @override
  String get monthNovShort => 'ноя';

  @override
  String get monthDecShort => 'дек';

  @override
  String get joinAnd => ' и ';

  @override
  String get syncedLyrics => 'Синхронизированный текст';

  @override
  String get lyricPreviewLine1 => 'Звучит ночной город';

  @override
  String get lyricPreviewLine2 => 'И я попадаю в ритм';

  @override
  String get lyricStyleOriginal => 'Original RP';

  @override
  String get lyricStyleKaraoke => 'Караоке';

  @override
  String get lyricStyleSoftFocus => 'Мягкий фокус';

  @override
  String get lyricStylePulse => 'Пульс';

  @override
  String get unlockLyrics => 'Разблокировать текст';

  @override
  String get lockLyrics => 'Заблокировать текст';

  @override
  String get followSong => 'Следовать за треком';

  @override
  String get openStage => 'На весь экран';

  @override
  String get importLrcOrTxt => 'Импорт LRC или TXT';

  @override
  String get exitStage => 'Выйти из режима';

  @override
  String get tapBackdropToHideControls => 'Коснитесь фона, чтобы скрыть кнопки';

  @override
  String get lyricsReadFailed => 'Не удалось прочитать сохранённый текст.';

  @override
  String get lyricsFileTooLargeOrUnreadable =>
      'Файл превышает 256 КБ или не читается.';

  @override
  String get lyricsFileTooLarge => 'Файл превышает 256 КБ.';

  @override
  String get lyricsFileEmpty => 'Файл пуст.';

  @override
  String get lyricsImportFailed => 'Не удалось импортировать текст.';

  @override
  String get importLyricsPrompt => 'Импортируйте текст в формате LRC или TXT.';

  @override
  String get searchingLyrics => 'Поиск текста…';

  @override
  String get noLyricsAvailable => 'Текст недоступен.';

  @override
  String get importLyrics => 'Импортировать текст';

  @override
  String get lyricsNoSyncTimes => 'В этой копии нет временных меток.';

  @override
  String get mixVolume => 'Громкость';

  @override
  String get mixEqualizer => 'Эквалайзер';

  @override
  String get mixEffects => 'Эффекты';

  @override
  String get mixPosition => 'Позиция';

  @override
  String get mixCustom => 'Свой';

  @override
  String get mixFade => 'Кроссфейд';

  @override
  String get mixPresetWave => 'Волна';

  @override
  String get mixPresetCut => 'Срез';

  @override
  String get mixPresetRhythmicCut => 'Ритмичный срез';

  @override
  String get mixVolUniform => 'Равномерно';

  @override
  String get mixVolSmooth => 'Плавно';

  @override
  String get mixVolLateIn => 'Поздний вход';

  @override
  String get mixVolQuickOut => 'Быстрый выход';

  @override
  String get mixEqFlat => 'Ровно';

  @override
  String get mixEqReduceBass => 'Убрать бас';

  @override
  String get mixEqBoostMids => 'Выделить середину';

  @override
  String get mixEqSoftenTreble => 'Смягчить высокие';

  @override
  String get mixFxNone => 'Без эффекта';

  @override
  String get mixFxSoftLowPass => 'Мягкий ФНЧ';

  @override
  String get mixFxStrongLowPass => 'Сильный ФНЧ';

  @override
  String get mixFxSoftHighPass => 'Мягкий ФВЧ';

  @override
  String get mixFxStrongHighPass => 'Сильный ФВЧ';

  @override
  String get mixPreviewInterrupted => 'Предпрослушивание прервано.';

  @override
  String get mixTransitionPlayFailed => 'Не удалось воспроизвести переход.';

  @override
  String get mixReadingAudio => 'Чтение аудио…';

  @override
  String get mixWaveUnavailable => 'Волна недоступна';

  @override
  String get mixEntry => 'Вход';

  @override
  String get mixExit => 'Выход';

  @override
  String mixStep(String lane, int step) {
    return '$lane · Шаг $step';
  }

  @override
  String get mixSilence => 'Тишина';

  @override
  String get mixCrossfadeStart => 'Начало кроссфейда';

  @override
  String get mixStopPreview => 'Стоп';

  @override
  String get mixLoopPreview => 'Повтор предпросмотра';

  @override
  String get mixSave => 'Сохранить микс';

  @override
  String get mixPrevTransition => 'Предыдущий переход';

  @override
  String get mixNextTransition => 'Следующий переход';

  @override
  String mixTransitionCounter(int current, int total) {
    return 'Переход $current из $total';
  }

  @override
  String get mixNeedsDurations =>
      'Для редактирования нужна длительность обоих треков.';

  @override
  String mixBarsCount(int count) {
    return '$count такт.';
  }

  @override
  String mixDurationSeconds(int seconds) {
    return 'Длительность · $seconds с';
  }

  @override
  String get mixFullTransition => 'Полный переход';

  @override
  String get mixVolPresetsBoth => 'Пресеты громкости · оба трека';

  @override
  String get mixVolBySteps => 'Пошаговая громкость';

  @override
  String get mixLinear => 'Линейная';

  @override
  String get mixEqualPower => 'Равная мощность';

  @override
  String get mixInCurve => 'Кривая входа';

  @override
  String get mixOutCurve => 'Кривая выхода';

  @override
  String get mixEqPresets => 'Пресеты эквалайзера';

  @override
  String get mixMids => 'Средние';

  @override
  String get mixEffectsPresets => 'Пресеты эффектов';

  @override
  String get mixNoFilter => 'Без фильтра';

  @override
  String mixLowPassPercent(int percent) {
    return 'ФНЧ · $percent%';
  }

  @override
  String mixHighPassPercent(int percent) {
    return 'ФВЧ · $percent%';
  }

  @override
  String get mixUseAuto => 'Автоматически';

  @override
  String get mixMajor => 'мажор';

  @override
  String get mixMinor => 'минор';

  @override
  String get noteC => 'До';

  @override
  String get noteCSharp => 'До♯';

  @override
  String get noteD => 'Ре';

  @override
  String get noteEFlat => 'Ми♭';

  @override
  String get noteE => 'Ми';

  @override
  String get noteF => 'Фа';

  @override
  String get noteFSharp => 'Фа♯';

  @override
  String get noteG => 'Соль';

  @override
  String get noteAFlat => 'Ля♭';

  @override
  String get noteA => 'Ля';

  @override
  String get noteBFlat => 'Си♭';

  @override
  String get noteB => 'Си';

  @override
  String get searchInSettings => 'Поиск в настройках';

  @override
  String get clearSearch => 'Очистить поиск';

  @override
  String get noSettingsFound => 'Настройки не найдены';

  @override
  String get preferencesSection => 'Предпочтения';

  @override
  String get appearance => 'Оформление';

  @override
  String get appearanceSubtitle => 'Темы, тёмный режим и вид списков';

  @override
  String get playback => 'Воспроизведение';

  @override
  String get playbackSubtitle => 'Повтор, кроссфейд и нормализация';

  @override
  String get library => 'Библиотека';

  @override
  String get librarySettingsSubtitle => 'Папка с музыкой и разрешения';

  @override
  String get language => 'Язык';

  @override
  String get languageSystem => 'Язык системы';

  @override
  String get statsBackup => 'Резервная копия статистики';

  @override
  String get statsBackupSubtitle => 'Сохранить или восстановить историю';

  @override
  String get supportProjectSection => 'Поддержать проект';

  @override
  String get starOnGitHub => 'Поставить звезду на GitHub';

  @override
  String get starOnGitHubSubtitle =>
      'Нравится RP Music? Поддержите проект звездой.';

  @override
  String get systemSection => 'Система';

  @override
  String get backgroundPlayback => 'Фоновое воспроизведение';

  @override
  String get systemControlsSubtitle => 'Системное управление';

  @override
  String get homeScreen => 'Главный экран';

  @override
  String get playbackWidgetSubtitle => 'Виджет плеера';

  @override
  String get informationSection => 'О приложении';

  @override
  String get aboutRpMusic => 'О RP Music';

  @override
  String get appVersionSubtitle => 'Версия приложения';

  @override
  String get versionAndUpdatesSubtitle => 'Версия и обновления';

  @override
  String get customizationSection => 'Персонализация';

  @override
  String get themes => 'Темы';

  @override
  String get liquidGlassBackground => 'Фон Liquid Glass';

  @override
  String get blurredCover => 'Размытая обложка';

  @override
  String get coverColorsOption => 'Цвета обложки';

  @override
  String get playlistViewSetting => 'Вид плейлистов';

  @override
  String get playlistViewList => 'Список';

  @override
  String get playlistViewCards => 'Карточки';

  @override
  String get darkTheme => 'Тёмная тема';

  @override
  String get amoledBlack => 'Чёрный AMOLED';

  @override
  String get amoledBlackSubtitle => 'Чисто чёрный фон в тёмной теме.';

  @override
  String get appColor => 'Цвет приложения';

  @override
  String get accentOriginal => 'Оригинальный';

  @override
  String get accentSlateBlue => 'Серо-синий';

  @override
  String get accentSageGreen => 'Шалфейный';

  @override
  String get accentMauve => 'Лиловый';

  @override
  String get accentClayRose => 'Пыльная роза';

  @override
  String get accentSand => 'Песочный';

  @override
  String get coverColorsSetting => 'Цвета обложки';

  @override
  String get coverColorsSubtitle =>
      'Подбирает акцент приложения под текущую обложку.';

  @override
  String get fluidAnimations => 'Плавные анимации';

  @override
  String get fluidAnimationsSubtitle =>
      'Смягчает навигацию и переключение треков.';

  @override
  String get mixCollageSection => 'Коллаж микса';

  @override
  String get rotateCollageDaily => 'Менять стиль каждый день';

  @override
  String get artistImagesSection => 'Фото исполнителей';

  @override
  String get artistPhotos => 'Фотографии исполнителей';

  @override
  String get artistPhotosSubtitle =>
      'При включении имя и трек запрашиваются на Deezer; Wikimedia используется как резерв. Фото сохраняются на устройстве.';

  @override
  String get interfaceSize => 'Масштаб интерфейса';

  @override
  String get resetSizeTooltip => 'Сбросить масштаб';

  @override
  String get appIcon => 'Значок приложения';

  @override
  String currentIcon(String name) {
    return 'Текущий значок: $name';
  }

  @override
  String get appIconChangeFailed => 'Не удалось сменить значок.';

  @override
  String get appIconAuto => 'Авто';

  @override
  String get appIconOriginal => 'Оригинальный';

  @override
  String get appIconChristmas => 'Новогодний';

  @override
  String get appIconMonochrome => 'Монохромный';

  @override
  String get queueSection => 'Очередь';

  @override
  String get repeat => 'Повтор';

  @override
  String get repeatSettingOff => 'Выключен';

  @override
  String get repeatSettingAll => 'Вся очередь';

  @override
  String get repeatSettingOne => 'Один трек';

  @override
  String get transitionsSection => 'Переходы';

  @override
  String get gaplessPlayback => 'Без пауз (Gapless)';

  @override
  String get gaplessSubtitle => 'Применяется для переходов без кроссфейда.';

  @override
  String get localMixer => 'Локальный миксер';

  @override
  String get localMixerSubtitle =>
      'Подгоняет вход под ритм предыдущего трека при совпадении темпа.';

  @override
  String get crossfadeSongs => 'Кроссфейд между треками';

  @override
  String get crossfadeSubtitle =>
      'Плавно сводит треки при автоматическом переходе.';

  @override
  String get manualCrossfade => 'Кроссфейд при переключении';

  @override
  String get manualCrossfadeSubtitle =>
      'Применяется при ручном переключении или выборе другого трека.';

  @override
  String durationSecondsLabel(int seconds) {
    return 'Длительность: $seconds с';
  }

  @override
  String secondsShortValue(int seconds) {
    return '$seconds с';
  }

  @override
  String get volumeSection => 'Громкость';

  @override
  String get replayGainTitle => 'Нормализация громкости (ReplayGain)';

  @override
  String get replayGainOff => 'Выключена';

  @override
  String get replayGainTrack => 'По треку';

  @override
  String get replayGainAlbum => 'По альбому';

  @override
  String get systemTraySection => 'Системный трей';

  @override
  String get closeToTrayTitle => 'Продолжать играть при закрытии';

  @override
  String get closeToTraySubtitle =>
      'Чтобы полностью закрыть RP Music, выберите Выход в трее.';

  @override
  String get notificationsSection => 'Уведомления';

  @override
  String get playbackControls => 'Управление плеером';

  @override
  String get permissionGranted => 'Разрешение выдано';

  @override
  String get permissionDisabled => 'Разрешение отключено';

  @override
  String get permissionUnchecked => 'Статус не проверен';

  @override
  String get requestPermission => 'Запросить разрешение';

  @override
  String get openNotificationSettings => 'Настройки уведомлений';

  @override
  String get batteryAndDiagnostics => 'Батарея и диагностика';

  @override
  String get batteryRestrictions => 'Ограничения батареи';

  @override
  String get batteryRestrictionsSubtitle =>
      'Проверьте, не ограничивает ли Android работу в фоне.';

  @override
  String get mediaDiagnostics => 'Диагностика аудио';

  @override
  String get mediaDiagnosticsSubtitle => 'Состояние аудио и фоновой службы.';

  @override
  String get playbackWidgetSection => 'Виджет плеера';

  @override
  String get homeScreenControls => 'Управление с главного экрана';

  @override
  String get homeScreenControlsSubtitle =>
      'Обложка, пауза и переключение треков без открытия приложения.';

  @override
  String get addWidget => 'Добавить виджет';

  @override
  String get addWidgetManualHint =>
      'Удерживайте главный экран → Виджеты → RP Music.';

  @override
  String get allowDeleteTitle => 'Разрешить удаление файлов?';

  @override
  String get allowDeleteDesc =>
      'Android попросит выбрать ту же папку с музыкой для выдачи прав на запись. Вы сможете продолжить слушать при отмене.';

  @override
  String get storageSection => 'Хранилище';

  @override
  String get librarySource => 'Источник библиотеки';

  @override
  String get wholeDevice => 'Всё устройство';

  @override
  String get musicFolder => 'Папка с музыкой';

  @override
  String get includesSubfolders => 'Включает вложенные папки.';

  @override
  String get androidIndexedAudio =>
      'Аудио из медиатеки Android. Требуется доступ на чтение.';

  @override
  String get scanDrivesAudio => 'Поиск аудиофайлов на доступных дисках.';

  @override
  String get notSelected => 'Не выбрана';

  @override
  String get scanFiltersSection => 'Фильтры сканирования';

  @override
  String get minimumDuration => 'Минимальная длительность';

  @override
  String get noMinimum => 'Без минимума';

  @override
  String secondsCount(int seconds) {
    return '$seconds сек.';
  }

  @override
  String get oneMinute => '1 минута';

  @override
  String get twoMinutes => '2 минуты';

  @override
  String get excludeFolder => 'Исключить папку';

  @override
  String get excludeFolderSubtitle => 'Вложенные папки также исключаются.';

  @override
  String get removeExclusion => 'Убрать исключение';

  @override
  String get filePermissionsSection => 'Разрешения на файлы';

  @override
  String get allowDeletingFiles => 'Разрешить удаление файлов';

  @override
  String get chooseMusicFolderFirst => 'Сначала выберите папку с музыкой.';

  @override
  String get folderWriteGranted => 'Разрешение для этой папки выдано.';

  @override
  String get permissionCheckFailed => 'Не удалось проверить разрешение.';

  @override
  String get checkingPermission => 'Проверка разрешения…';

  @override
  String get permissionNotGranted => 'Разрешение не выдано.';

  @override
  String get aboutGithubLinkFailed => 'Не удалось открыть ссылку GitHub.';

  @override
  String aboutVersionBeta(String version) {
    return 'Версия $version · Бета';
  }

  @override
  String get aboutDevelopment => 'Разработка';

  @override
  String get aboutCreatorDeveloper => 'Создатель и разработчик';

  @override
  String get aboutAndroidTester => 'Тестировщик Android';

  @override
  String get aboutLinks => 'Ссылки';

  @override
  String get aboutSourceCode => 'Исходный код';

  @override
  String get aboutReportIssue => 'Сообщить о проблеме';

  @override
  String get aboutLicenses => 'Лицензии';

  @override
  String get aboutLicenseAndNotices => 'Лицензия и уведомления';

  @override
  String get aboutLicenseSubtitle => 'GPL-3.0-or-later и сторонние лицензии';

  @override
  String get aboutDocuments => 'Документы';

  @override
  String get aboutRpMusicLicense => 'Лицензия RP Music';

  @override
  String get aboutThirdPartyNotices => 'Сторонние уведомления';

  @override
  String get aboutAndroidComponents => 'Компоненты Android';

  @override
  String get aboutWindowsAudio => 'Аудио Windows';

  @override
  String get aboutLibrariesAndResources => 'Библиотеки и ресурсы';

  @override
  String get aboutLicensesByComponent => 'Лицензии по компонентам';

  @override
  String get themeBuiltInSection => 'Встроенные в RP Music';

  @override
  String get themeDownloadedSection => 'Загруженные';

  @override
  String get themeImport => 'Импортировать тему';

  @override
  String get themeRemoveTooltip => 'Удалить тему';

  @override
  String get themeCatalogSection => 'Каталог';

  @override
  String get themeAvailable => 'Доступные темы';

  @override
  String get themeRefreshCatalog => 'Обновить каталог';

  @override
  String get themeCatalogError => 'Не удалось открыть каталог';

  @override
  String get themeUpdateAvailable => 'Доступно обновление';

  @override
  String get themeInstalled => 'Установлена';

  @override
  String get themeUpdateAction => 'Обновить тему';

  @override
  String get themeDownloadAction => 'Скачать';

  @override
  String get themeLoadError =>
      'Не удалось прочитать, скачать или сохранить тему.';

  @override
  String get updateCurrent => 'Текущая';

  @override
  String get updateNew => 'Новая';

  @override
  String updateCurrentVersionLabel(String version) {
    return 'Текущая версия: $version';
  }

  @override
  String updateNewVersionLabel(String version) {
    return 'Новая версия: $version';
  }

  @override
  String get updateWhatsNew => 'Что нового';

  @override
  String updateDownloadingPercent(int percent) {
    return 'Загрузка $percent%';
  }

  @override
  String get updateManualAndroidHint =>
      'Скачайте с официальной страницы и откройте APK в «Файлах». Не удаляйте приложение.';

  @override
  String get updateExportAndroidHint =>
      'Вы можете отменить загрузку. Затем сохраните APK и откройте его через «Файлы».';

  @override
  String get updateAutoAndroidHint =>
      'Загрузка происходит здесь. Android попросит подтвердить установку.';

  @override
  String get updateWindowsHint =>
      'ZIP скачается сюда. Затем распакуйте его и закройте старую версию в трее.';

  @override
  String get updateLater => 'Позже';

  @override
  String get updateCancelDownload => 'Отменить загрузку';

  @override
  String get updateDownloadFromWeb => 'Скачать с сайта';

  @override
  String get updateAction => 'Обновить';

  @override
  String get updateSaveApk => 'Сохранить APK';

  @override
  String get updateInstallAction => 'Установить обновление';

  @override
  String get updateShowZip => 'Показать ZIP';

  @override
  String get updateAvailableTitle => 'Доступно обновление';

  @override
  String get updatesSection => 'Обновления';

  @override
  String get updateCheckOnStart => 'Проверять при запуске';

  @override
  String get updateCheckOnStartSubtitle => 'При холодном запуске RP Music.';

  @override
  String get updateIncludePreviews => 'Включать тестовые версии';

  @override
  String get updateChecking => 'Проверка…';

  @override
  String get updateCheckNow => 'Проверить обновления';

  @override
  String get updateViewAction => 'Посмотреть обновление';

  @override
  String get diagnosticsConsulting => 'Проверка…';

  @override
  String get diagnosticsUnavailable => 'Недоступно';

  @override
  String get diagnosticsActive => 'активно';

  @override
  String get diagnosticsPaused => 'на паузе';

  @override
  String get diagnosticsNoneRecorded => 'не зафиксировано';

  @override
  String diagnosticsHeader(String version) {
    return 'RP Music $version · диагностика аудио';
  }

  @override
  String diagnosticsPlaybackState(String state) {
    return 'Воспроизведение: $state';
  }

  @override
  String diagnosticsAudioLine(String state, int seconds, int queue, int index) {
    return 'Аудио: $state; позиция: $secondsс; очередь: $queue; индекс: $index';
  }

  @override
  String diagnosticsLastSystemError(String error) {
    return 'Последняя ошибка службы: $error';
  }

  @override
  String diagnosticsLastPlaybackError(String error) {
    return 'Последняя ошибка аудио: $error';
  }

  @override
  String get diagnosticsRecentEvents => 'Недавние события (текущий сеанс):';

  @override
  String get diagnosticsOperationFailed => 'Не удалось выполнить операцию.';

  @override
  String get diagnosticsCopyText => 'Копировать текст';

  @override
  String get diagnosticsTextCopied => 'Текст скопирован.';

  @override
  String get diagnosticsExportLog => 'Экспорт журнала';

  @override
  String get diagnosticsExportCancelled => 'Экспорт отменён.';

  @override
  String get diagnosticsLogExported => 'Журнал экспортирован.';

  @override
  String get diagnosticsImportLog => 'Импорт журнала';

  @override
  String get diagnosticsImportCancelled => 'Импорт отменён.';

  @override
  String get diagnosticsLogTooLarge => 'Журнал превышает 256 КБ.';

  @override
  String get diagnosticsLogImported =>
      'Журнал открыт для чтения. Он не выполняется и никуда не отправляется.';

  @override
  String get mediaToolsCreateEdit => 'Создать эдит';

  @override
  String get mediaToolsQueryFailed => 'Не удалось проверить дополнения.';

  @override
  String get mediaToolsWindowsPending =>
      'Редактор для Windows в разработке. RP Music сохраняет обычное воспроизведение.';

  @override
  String get mediaToolsInstallHint =>
      'Установите дополнение RP Edits для создания видео. Оно ставится отдельно и не меняет вашу музыку.';

  @override
  String get mediaToolsEditCopy => 'Редактировать копию этого трека';

  @override
  String get mediaToolsOpenFailed =>
      'Не удалось открыть редактор. Проверьте установку и попробуйте снова.';

  @override
  String get themeModeTitle => 'Режим темы';

  @override
  String get themeModeSystem => 'Как в системе';

  @override
  String get themeModeLight => 'Светлая тема';

  @override
  String get hapticFeedback => 'Тактильный отклик';

  @override
  String get hapticFeedbackSubtitle =>
      'Лёгкая вибрация при перетаскивании панели навигации и нажатии основных кнопок.';

  @override
  String get enabledLabel => 'Включено';

  @override
  String get disabledLabel => 'Отключено';

  @override
  String get skipSilenceTitle => 'Пропуск тишины';

  @override
  String get skipSilenceSubtitle =>
      'Пропускает длинные паузы тишины во время воспроизведения.';

  @override
  String get audioFocusSection => 'Наушники и прерывания';

  @override
  String get pauseOnDisconnectTitle => 'Пауза при отключении наушников';

  @override
  String get pauseOnDisconnectSubtitle =>
      'Автоматически ставит музыку на паузу при отключении наушников или Bluetooth.';

  @override
  String get audioInterruptionsTitle => 'При аудиопрерываниях';

  @override
  String get audioInterruptionPause => 'Пауза и возобновление';

  @override
  String get audioInterruptionDuck => 'Приглушить звук';

  @override
  String get audioInterruptionIgnore => 'Игнорировать';

  @override
  String get lyricFontSizeTitle => 'Размер текста';

  @override
  String get lyricFontSizeCompact => 'Компактный';

  @override
  String get lyricFontSizeNormal => 'Обычный';

  @override
  String get lyricFontSizeLarge => 'Крупный';

  @override
  String get keepScreenOnLyricsTitle => 'Не выключать экран';

  @override
  String get keepScreenOnLyricsSubtitle =>
      'Не даёт экрану гаснуть во время просмотра текста песни.';

  @override
  String get cacheAndMaintenanceSection => 'Кэш и обслуживание';

  @override
  String get storageCacheTitle => 'Размер кэша';

  @override
  String get storageCacheCalculating => 'Вычисление размера…';

  @override
  String storageCacheBreakdown(
    String thumbnails,
    String portraits,
    String lyrics,
  ) {
    return 'Миниатюры: $thumbnails · Портреты: $portraits · Тексты: $lyrics';
  }

  @override
  String get clearCacheAction => 'Очистить визуальный кэш';

  @override
  String get clearCacheConfirmTitle => 'Очистить визуальный кэш?';

  @override
  String get clearCacheConfirmBody =>
      'Удаляет кэшированные миниатюры обложек и портреты исполнителей для освобождения места. Плейлисты, избранное, тексты и статистика сохранятся.';

  @override
  String get cacheClearedMessage => 'Визуальный кэш очищен.';

  @override
  String get rescanMetadataTitle => 'Пересканировать метаданные';

  @override
  String get rescanMetadataSubtitle =>
      'Заново считывает названия, исполнителей, альбомы и обложки в библиотеке.';

  @override
  String get rescanMetadataDone => 'Метаданные обновлены.';

  @override
  String get backupSectionSubtitle =>
      'Статистика, локальные плейлисты и избранное';

  @override
  String get playlistsBackupSection => 'Плейлисты и избранное';

  @override
  String get exportPlaylistsTitle => 'Экспорт плейлистов и избранного';

  @override
  String get exportPlaylistsSubtitle =>
      'Сохраняет ваши плейлисты и избранное в файл JSON.';

  @override
  String get restorePlaylistsTitle => 'Восстановить плейлисты и избранное';

  @override
  String get restorePlaylistsSubtitle =>
      'Импортирует и объединяет резервную копию из JSON.';

  @override
  String get restorePlaylistsConfirm =>
      'Избранное будет добавлено, а обычные плейлисты из файла обновлены. Остальные локальные плейлисты сохранятся.';

  @override
  String get playlistsBackupSaved => 'Резервная копия плейлистов сохранена.';

  @override
  String playlistsBackupRestored(int playlists, int favorites) {
    return 'Восстановлено плейлистов: $playlists, избранного: $favorites.';
  }
}
