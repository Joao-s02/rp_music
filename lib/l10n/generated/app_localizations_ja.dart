// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appName => 'RP Music';

  @override
  String get navLibrary => 'ライブラリ';

  @override
  String get navDailyMix => 'デイリーミックス';

  @override
  String get navSettings => '設定';

  @override
  String get cancel => 'キャンセル';

  @override
  String get save => '保存';

  @override
  String get apply => '適用';

  @override
  String get delete => '削除';

  @override
  String get close => '閉じる';

  @override
  String get back => '戻る';

  @override
  String get retry => '再試行';

  @override
  String get understood => '了解';

  @override
  String get undo => '元に戻す';

  @override
  String get play => '再生';

  @override
  String get pause => '一時停止';

  @override
  String get previous => '前の曲';

  @override
  String get next => '次の曲';

  @override
  String get shuffle => 'シャッフル';

  @override
  String get repeatOff => 'リピートオフ';

  @override
  String get repeatOne => '1曲リピート';

  @override
  String get repeatAll => '全曲リピート';

  @override
  String get favorite => 'お気に入り';

  @override
  String get localAudio => 'ローカルオーディオ';

  @override
  String get audioFormatFallback => 'オーディオ';

  @override
  String get chooseSongPrompt => '曲を選択';

  @override
  String get yourLocalLibrary => 'ローカルライブラリ';

  @override
  String get unknownArtist => '不明なアーティスト';

  @override
  String get noSong => '曲なし';

  @override
  String get libraryViewTitle => 'ライブラリ表示';

  @override
  String get libraryCategorySongs => '曲';

  @override
  String get libraryCategoryAlbums => 'アルバム';

  @override
  String get libraryCategoryArtists => 'アーティスト';

  @override
  String get libraryCategoryFolders => 'フォルダ';

  @override
  String get libraryCategoryFavorites => 'お気に入り';

  @override
  String get libraryCategoryPlaylists => 'プレイリスト';

  @override
  String libraryTrackCountStatus(int count) {
    return 'ライブラリ · $count 曲';
  }

  @override
  String libraryTrackCountScanningStatus(int count, int processed, int total) {
    return 'ライブラリ · $count 曲 · メタデータ $processed/$total';
  }

  @override
  String get search => '検索';

  @override
  String get searchSongs => '曲を検索';

  @override
  String get closeSearch => '検索を閉じる';

  @override
  String get searchInYourMusic => '音楽を検索';

  @override
  String get recentSearches => '最近の検索';

  @override
  String get clearHistory => '履歴を消去';

  @override
  String get searchPrompt => '曲、アーティスト、アルバム、プレイリストを検索';

  @override
  String get seeLess => '折りたたむ';

  @override
  String seeAllCount(int count) {
    return 'すべて表示 ($count)';
  }

  @override
  String get noResults => '結果がありません';

  @override
  String get noResultsDot => '結果がありません。';

  @override
  String get songOptionsTooltip => '曲のオプション';

  @override
  String goToAlbumItem(String album) {
    return 'アルバムへ · $album';
  }

  @override
  String goToArtistItem(String artist) {
    return 'アーティストへ · $artist';
  }

  @override
  String get moreOptions => 'その他のオプション';

  @override
  String get newPlaylist => '新しいプレイリスト';

  @override
  String get libraryOptionsTooltip => 'ライブラリ設定';

  @override
  String get chooseFolder => 'フォルダを選択';

  @override
  String get folderShort => 'フォルダ';

  @override
  String get openingYourLibrary => 'ライブラリを開いています…';

  @override
  String get favoritesEmpty => 'お気に入りの曲がここに表示されます。';

  @override
  String get emptyTracksFallback => '曲が見つかりません。フォルダを更新するか検索条件を変更してください。';

  @override
  String get pullToRefreshLibrary => 'ライブラリを更新';

  @override
  String get filtering => '並び替え';

  @override
  String get playNext => '次に再生';

  @override
  String get addToEndOfQueue => 'キューの最後に追加';

  @override
  String get refresh => '更新';

  @override
  String get orderTooltip => '並び替え';

  @override
  String get sortSongs => '曲を並び替え';

  @override
  String get sortPlaylists => 'プレイリストを並び替え';

  @override
  String get descending => '降順';

  @override
  String get ascending => '昇順';

  @override
  String get sortByTitle => 'タイトル';

  @override
  String get sortByArtist => 'アーティスト';

  @override
  String get sortByAlbum => 'アルバム';

  @override
  String get sortByDuration => '長さ';

  @override
  String get sortByModified => '更新日';

  @override
  String get sortBySize => 'サイズ';

  @override
  String get sortByFilename => 'ファイル名';

  @override
  String get sortByName => '名前';

  @override
  String get sortBySongCount => '曲数';

  @override
  String get rootFolder => 'ルートフォルダ';

  @override
  String songsCount(int count) {
    return '$count 曲';
  }

  @override
  String songsCountWithArtist(int count, String artist) {
    return '$count 曲 · $artist';
  }

  @override
  String tracksCount(int count) {
    return '$count 曲';
  }

  @override
  String get playAlbum => 'アルバムを再生';

  @override
  String get addAlbumToPlaylist => 'アルバムをプレイリストに追加';

  @override
  String get createNewPlaylist => '新しいプレイリストを作成';

  @override
  String get albumAddedToPlaylist => 'アルバムをプレイリストに追加しました';

  @override
  String get addedNext => '次に再生に追加しました';

  @override
  String get addedToQueue => 'キューに追加しました';

  @override
  String get removedFromPlaylist => 'プレイリストから削除しました';

  @override
  String get removeFromThisPlaylist => 'このプレイリストから削除';

  @override
  String get addToFavorites => 'お気に入りに追加';

  @override
  String get removeFromFavorites => 'お気に入りから削除';

  @override
  String get addToPlaylist => 'プレイリストに追加';

  @override
  String get songDetails => '曲の詳細';

  @override
  String get deleteFromDevice => '端末から削除';

  @override
  String get createPlaylistLabel => 'プレイリストを作成';

  @override
  String get chooseNewPlaylistName => '新しいプレイリスト名を入力してください。';

  @override
  String get addAction => '追加';

  @override
  String get playlistOptionsTooltip => 'プレイリストのオプション';

  @override
  String get changeCover => 'カバーを変更';

  @override
  String get deletePlaylist => 'プレイリストを削除';

  @override
  String playlistMissingCount(int count) {
    return 'このフォルダで $count 曲が利用できません';
  }

  @override
  String get playlistMissingSubtitle => '以前のフォルダに戻した場合に備えて保持されます。';

  @override
  String get removeAction => '削除';

  @override
  String get savedAutomaticPlaylist => '保存された自動プレイリスト';

  @override
  String get localPlaylistLabel => 'ローカルプレイリスト';

  @override
  String playlistDescription(int count, int minutes) {
    return '$count 曲 · $minutes 分';
  }

  @override
  String playlistDescriptionMissing(int count, int minutes, int missing) {
    return '$count 曲 · $minutes 分 · $missing 曲利用不可';
  }

  @override
  String get mixActive => 'ミックス有効';

  @override
  String get enableMix => 'ミックスを有効化';

  @override
  String get playlistEmptyOutsideFolder => 'このプレイリストの曲は現在のフォルダ外にあります。';

  @override
  String get playlistEmptyAddFromLibrary => 'ライブラリのメニューから曲を追加してください。';

  @override
  String get createPlaylistEmpty => 'プレイリストを作成して音楽をまとめましょう。';

  @override
  String playlistAvailableCount(int count) {
    return '$count 曲利用可能';
  }

  @override
  String playlistAvailableCountMissing(int count, int missing) {
    return '$count 曲利用可能 · $missing 曲利用不可';
  }

  @override
  String deletePlaylistConfirm(String name) {
    return '「$name」を削除しますか？曲自体は端末とライブラリに残ります。';
  }

  @override
  String get mixSavedSnack => 'ミックスを ライブラリ → プレイリスト に保存しました';

  @override
  String get viewPlaylist => 'プレイリストを見る';

  @override
  String get deleteFromDeviceTitle => '端末から削除しますか？';

  @override
  String deleteFromDeviceConfirm(String title) {
    return '「$title」のファイルが削除され、お気に入りやプレイリストからも削除されます。この操作は取り消せません。';
  }

  @override
  String get deleteFileButton => 'ファイルを削除';

  @override
  String get newPlaylistTitle => '新しいプレイリスト';

  @override
  String get nameLabel => '名前';

  @override
  String get createAction => '作成';

  @override
  String get chooseOwnImage => '自分の画像を選択';

  @override
  String get useAutomaticMosaic => '自動モザイクを使用';

  @override
  String get imageMaxSizeError => '8 MB 以下の画像を選択してください。';

  @override
  String get imageTooManyPixelsError => '画像のピクセル数が多すぎます。';

  @override
  String get imageSaveError => '画像を保存できませんでした。';

  @override
  String get backToAlbums => 'アルバム一覧に戻る';

  @override
  String get albumOptionsTooltip => 'アルバムのオプション';

  @override
  String get localAlbumLabel => 'ローカルアルバム';

  @override
  String get variousArtists => 'Various Artists';

  @override
  String albumDescriptionKnown(int count, String duration) {
    return '$count 曲 · 判明分 $duration';
  }

  @override
  String albumTrackCount(int count) {
    return '$count 曲';
  }

  @override
  String get currentQueueTab => '再生中のキュー';

  @override
  String get albumTracksTab => 'アルバムの曲';

  @override
  String get albumNoMatchingTracks => 'このアルバムに一致する曲がありません。';

  @override
  String get albumQueueEmpty => 'キューが空です。アルバムを再生して開始してください。';

  @override
  String get noIndexedMusicBadge => '● 音楽未登録 · 0 曲';

  @override
  String get emptyLibraryTitle => 'ライブラリが空です';

  @override
  String get emptyLibrarySubtitle =>
      'RP Music はインターネット接続やアカウントなしで、端末内のローカル音声ファイルを再生します。';

  @override
  String get openingFolder => 'フォルダを開いています…';

  @override
  String get scanDevice => '端末をスキャン';

  @override
  String get subfoldersIncludedNote => 'サブフォルダも含まれます。';

  @override
  String get suggestedQuickPaths => 'おすすめのパス';

  @override
  String get commonFolder => '標準フォルダ';

  @override
  String get sdCard => 'SDカード';

  @override
  String get chooseIfAvailable => '利用可能な場合に選択';

  @override
  String get welcomeTitle1 => 'あなたの音楽を、自由に';

  @override
  String get welcomeDesc1 => 'アカウントもネット接続も不要で、RP Music でローカル音楽を再生できます。';

  @override
  String get welcomeTitle2 => '音楽の場所を選択';

  @override
  String get welcomeDesc2 => '音楽フォルダを選択するか、端末内の対応オーディオをスキャンしてください。';

  @override
  String get welcomeTitle3 => '手元でかんたん操作';

  @override
  String get welcomeDesc3 => '再生通知を有効にすると Android の通知欄から操作できます。後から設定でも変更できます。';

  @override
  String get welcomeTitle4 => '再生しよう';

  @override
  String get welcomeDesc4 => 'ライブラリで曲をタップし、下部バーからプレーヤーを開くと、キューや歌詞、音質を調整できます。';

  @override
  String get changeFolder => 'フォルダを変更';

  @override
  String libraryReadyCount(int count) {
    return 'ライブラリ準備完了 · $count 曲';
  }

  @override
  String get notificationsEnabled => '通知が有効です';

  @override
  String get allowNotifications => '通知を許可';

  @override
  String stepOfTotal(int step, int total) {
    return 'ステップ $step / $total';
  }

  @override
  String get openLibrary => 'ライブラリを開く';

  @override
  String get chooseLater => '後で選ぶ';

  @override
  String get continueAction => '続ける';

  @override
  String get openPlayerTooltip => 'プレーヤーを開く';

  @override
  String get nowPlayingTitle => '再生中';

  @override
  String get minimizePlayerLabel => 'プレーヤーを最小化';

  @override
  String get showNavigationTooltip => 'ナビゲーションを表示';

  @override
  String get audioOutput => 'オーディオ出力';

  @override
  String get changeAudioOutputTooltip => 'オーディオ出力を変更';

  @override
  String get soundSettings => 'サウンド設定';

  @override
  String get bluetoothDevices => 'Bluetooth デバイス';

  @override
  String get audioOutputChangeFailed => 'オーディオ出力を変更できませんでした。';

  @override
  String get windowsSoundSettingsHint => '出力を変更するには システム > サウンド を開いてください。';

  @override
  String get lyrics => '歌詞';

  @override
  String get queue => 'キュー';

  @override
  String get volume => '音量';

  @override
  String get mute => 'ミュート';

  @override
  String get unmute => 'ミュート解除';

  @override
  String volumePercentSemantic(int percent) {
    return '音量 $percent パーセント';
  }

  @override
  String get playerOptionsTooltip => 'プレーヤーオプション';

  @override
  String get goToAlbum => 'アルバムへ移動';

  @override
  String get equalizer => 'イコライザー';

  @override
  String get shareSong => '曲を共有';

  @override
  String get shareSongFailed => '曲を共有できませんでした。';

  @override
  String get sleepTimer => 'スリープタイマー';

  @override
  String sleepTimerRemaining(int minutes) {
    return '残り $minutes 分';
  }

  @override
  String minutesShort(int minutes) {
    return '$minutes 分';
  }

  @override
  String get cancelTimer => 'タイマーを解除';

  @override
  String get timerCancelled => 'タイマーを解除しました';

  @override
  String timerPausedInMinutes(int minutes) {
    return '$minutes 分後に再生を一時停止します';
  }

  @override
  String get detailTitle => 'タイトル';

  @override
  String get detailArtists => 'アーティスト';

  @override
  String get detailAlbum => 'アルバム';

  @override
  String get detailSource => 'ソース';

  @override
  String get detailFormat => '形式';

  @override
  String get detailDuration => '長さ';

  @override
  String get detailTrack => 'トラック';

  @override
  String get detailDisc => 'ディスク';

  @override
  String get detailSize => 'サイズ';

  @override
  String get detailLocation => '場所';

  @override
  String get closeQueue => 'キューを閉じる';

  @override
  String get recentlyPlayed => '最近再生した曲';

  @override
  String get editMix => 'ミックスを編集';

  @override
  String get shuffleEnabled => 'シャッフルオン';

  @override
  String get unlockOrder => '並び順のロック解除';

  @override
  String get lockOrder => '並び順をロック';

  @override
  String get disableQueueRepeat => 'キューのリピートをオフ';

  @override
  String get repeatQueueForever => 'キューを無限リピート';

  @override
  String get shuffleQueue => 'キューをシャッフル';

  @override
  String get clearPending => '次の曲をクリア';

  @override
  String playingNowArtist(String artist) {
    return '再生中 · $artist';
  }

  @override
  String get upNext => '次の曲';

  @override
  String get noPendingSongs => '次の曲がありません';

  @override
  String get moveNext => '次に再生へ移動';

  @override
  String get moveUp => '上へ';

  @override
  String get moveDown => '下へ';

  @override
  String get removeFromQueue => 'キューから削除';

  @override
  String get songRemovedFromQueue => '曲を削除しました';

  @override
  String get dragToReorder => 'ドラッグして並び替え';

  @override
  String get removedFromFavorites => 'お気に入りから削除しました';

  @override
  String get eqBasic => 'ベーシック';

  @override
  String get eqAdvanced => '詳細';

  @override
  String get eqUnavailable => 'この端末ではイコライザーを利用できません。';

  @override
  String get eqOpenSongForBands => 'バンドを読み込むには曲を再生してください。';

  @override
  String get eqDeviceNoGain => 'この端末ではバンドゲインを調整できません。';

  @override
  String get eqPresets => 'プリセット';

  @override
  String get eqPresetFlat => 'フラット';

  @override
  String get eqPresetBass => '低音';

  @override
  String get eqPresetVocals => 'ボーカル';

  @override
  String get eqPresetTreble => '高音';

  @override
  String get eqBassLevel => '低音レベル';

  @override
  String get eqTrebleLevel => '高音レベル';

  @override
  String get eqAndroidBandsNote =>
      'カーブは Android のイコライザーバンドに合わせられます。パラメトリックフィルタと追加エフェクトは利用できません。';

  @override
  String get eqPreamp => 'プリアンプ';

  @override
  String get eqStereoBalance => 'ステレオバランス';

  @override
  String get eqBalanceCenter => '中央';

  @override
  String eqBalanceLeft(int percent) {
    return '左 $percent%';
  }

  @override
  String eqBalanceRight(int percent) {
    return '右 $percent%';
  }

  @override
  String get eqPeakLimiter => 'ピークリミッター';

  @override
  String get eqNoDynamics => 'このビルドではプリアンプ、バランス、リミッターは利用できません。';

  @override
  String get eqParametricFilters => 'パラメトリックフィルタ';

  @override
  String get eqRemoveFilter => 'フィルタを削除';

  @override
  String get eqAddFilter => 'フィルタを追加';

  @override
  String get eqSavedProfiles => '保存済みプロファイル';

  @override
  String eqProfileOptions(String name) {
    return '$name のオプション';
  }

  @override
  String get eqExport => 'エクスポート';

  @override
  String get eqSaveProfile => 'プロファイルを保存';

  @override
  String get eqImportProfile => 'プロファイルをインポート';

  @override
  String get eqProfileName => 'プロファイル名';

  @override
  String get eqProfileTooLarge => 'プロファイルファイルが大きすぎます。';

  @override
  String get eqOperationFailed => 'イコライザー操作を完了できませんでした。';

  @override
  String eqFilterValueRange(double min, double max) {
    return '$min から $max の間の値を入力してください。';
  }

  @override
  String get eqParametricFilter => 'パラメトリックフィルタ';

  @override
  String get eqFrequencyHz => '周波数 (Hz)';

  @override
  String get eqGainDb => 'ゲイン (dB)';

  @override
  String get eqQFactor => 'Q値 · 帯域幅';

  @override
  String get profile => 'プロフィール';

  @override
  String get profileCardSubtitle => 'プロフィール、統計、RP Rewind';

  @override
  String get editProfile => 'プロフィールを編集';

  @override
  String get yourProfile => 'あなたのプロフィール';

  @override
  String get addPhoto => '写真を追加';

  @override
  String get changePhoto => '写真を変更';

  @override
  String get removePhoto => '写真を削除';

  @override
  String get usernameLabel => 'ユーザー名';

  @override
  String get profileLocalNotice => 'プロフィールはこの端末に保存されます。';

  @override
  String get saveProfile => 'プロフィールを保存';

  @override
  String get profileInvalidImage => '12 MB 以下の有効な画像を選択してください。';

  @override
  String get profileSaveFailed => 'プロフィールを保存できませんでした。';

  @override
  String get noListensYet => '再生履歴はまだありません。';

  @override
  String get statsWelcome => '再生統計へようこそ';

  @override
  String statsWelcomeUser(String name) {
    return '$name さんの統計へようこそ';
  }

  @override
  String get playbackTimeSection => '再生時間';

  @override
  String get today => '今日';

  @override
  String get thisWeek => '今週';

  @override
  String get thisMonth => '今月';

  @override
  String get yourActivitySection => 'アクティビティ';

  @override
  String get period => '期間';

  @override
  String get last7Days => '過去 7 日間';

  @override
  String get last30Days => '過去 30 日間';

  @override
  String get allHistory => '全期間';

  @override
  String listensCount(int count) {
    return '$count 回再生';
  }

  @override
  String differentSongsCount(int count) {
    return '$count 曲';
  }

  @override
  String get currentStreak => '現在の連続記録';

  @override
  String get longestStreak => '最長連続記録';

  @override
  String get streakOneDay => '1 日';

  @override
  String streakManyDays(int days) {
    return '$days 日';
  }

  @override
  String get monthlyActivity => '月別アクティビティ';

  @override
  String get dailyActivity => '日別アクティビティ';

  @override
  String get noActivityYet => 'アクティビティはまだありません。';

  @override
  String listensForBucket(String label) {
    return '$label の再生数';
  }

  @override
  String get top5Songs => 'トップ 5 曲';

  @override
  String get oldListensHistoryNote => '日別の詳細がない過去の再生履歴は「全期間」ランキングに表示されます。';

  @override
  String get noListensRecorded => '再生記録はまだありません';

  @override
  String get songCountThresholdNote => '30 秒以上再生するとカウントされます。';

  @override
  String get top5Artists => 'トップ 5 アーティスト';

  @override
  String get noArtistsInPeriod => 'この期間のアーティストはまだいません。';

  @override
  String get listeningHabits => 'リスニング習慣';

  @override
  String get noListeningTimeYet => '再生時間の記録はまだありません';

  @override
  String get favoriteDay => 'お気に入りの曜日';

  @override
  String get mostIntenseDay => '最も聴いた日';

  @override
  String get averagePerListeningDay => '1日あたりの平均';

  @override
  String get weekdayMonShort => '月';

  @override
  String get weekdayTueShort => '火';

  @override
  String get weekdayWedShort => '水';

  @override
  String get weekdayThuShort => '木';

  @override
  String get weekdayFriShort => '金';

  @override
  String get weekdaySatShort => '土';

  @override
  String get weekdaySunShort => '日';

  @override
  String get weekdayMon => '月曜日';

  @override
  String get weekdayTue => '火曜日';

  @override
  String get weekdayWed => '水曜日';

  @override
  String get weekdayThu => '木曜日';

  @override
  String get weekdayFri => '金曜日';

  @override
  String get weekdaySat => '土曜日';

  @override
  String get weekdaySun => '日曜日';

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours 時間 $minutes 分';
  }

  @override
  String durationMinutesSeconds(int minutes, int seconds) {
    return '$minutes 分 $seconds 秒';
  }

  @override
  String durationSeconds(int seconds) {
    return '$seconds 秒';
  }

  @override
  String get listeningHistorySection => '再生履歴';

  @override
  String get saveBackup => 'バックアップを保存';

  @override
  String get saveBackupSubtitle => 'JSON ファイルの保存先を選択します。Drive への保存も可能です。';

  @override
  String get restoreBackup => 'バックアップを復元';

  @override
  String get restoreBackupSubtitle => 'RP Music の統計ファイルを選択してください。';

  @override
  String get backupIncompatible => 'バックアップに互換性がないか、破損しているか、32 MB を超えています。';

  @override
  String get operationFailedTryAgain => '操作を完了できませんでした。もう一度お試しください。';

  @override
  String get backupExceeds32Mb => 'バックアップが 32 MB を超えています。';

  @override
  String get backupSaved => '統計バックアップを保存しました。';

  @override
  String get restoreStatsTitle => '統計を復元しますか？';

  @override
  String get restoreStatsConfirm => 'バックアップによりこの端末の再生履歴が置き換わります。';

  @override
  String get restoreAction => '復元';

  @override
  String get statsRestored => '統計を復元しました。';

  @override
  String get rewindTitle => 'RP Rewind';

  @override
  String get rewindArrivesDec31 => 'Rewind は 12 月 31 日に届きます';

  @override
  String get rewindNotAvailableYet => '利用可能な Rewind はまだありません';

  @override
  String get rewindLocalNote => 'まとめはこの端末に保存された再生履歴から作成されます。';

  @override
  String yourRewindYear(int year) {
    return 'あなたの RP Rewind $year';
  }

  @override
  String rewindYearTitle(int year) {
    return 'RP Rewind $year';
  }

  @override
  String get rewindExportFailed => 'Rewind を書き出せませんでした。';

  @override
  String rewindSongsAndArtists(int songs, int artists) {
    return '$songs 曲 · $artists アーティスト';
  }

  @override
  String rewindBestStreak(int days) {
    return '最長連続記録 · $days 日';
  }

  @override
  String rewindMostActiveDay(String date) {
    return '最も聴いた日 · $date';
  }

  @override
  String rewindMostActiveMonth(int month, int year) {
    return '最も聴いた月 · $year/$month';
  }

  @override
  String rewindTopGenre(String genre) {
    return 'よく聴いたジャンル · $genre';
  }

  @override
  String rewindMinutesShort(int minutes) {
    return '$minutes 分';
  }

  @override
  String rewindArtistOfYearLabel(String artist) {
    return '今年のアーティスト · $artist';
  }

  @override
  String rewindSinceDate(String date, String name) {
    return '$date から · $name';
  }

  @override
  String get rewindMyMusicalYear => '私の音楽の一年';

  @override
  String get rewindYourMusicalYear => 'あなたの音楽の一年';

  @override
  String rewindListensSince(String date) {
    return '$date からの再生';
  }

  @override
  String get rewindListeningTime => '再生時間';

  @override
  String rewindMinutesLong(int minutes) {
    return '$minutes 分';
  }

  @override
  String get rewindYourSongOfYear => '今年のベストソング';

  @override
  String get rewindYourArtistOfYear => '今年のベストアーティスト';

  @override
  String get rewindHowYouListened => 'あなたの聴き方';

  @override
  String get rewindFormatStory => 'ストーリー';

  @override
  String get rewindFormatSquare => 'スクエア';

  @override
  String get rewindFormatPortrait => '縦長';

  @override
  String get rewindCoverColor => 'ジャケットの色';

  @override
  String get rewindSavePng => 'PNG を保存';

  @override
  String get shareAction => '共有';

  @override
  String get appearLessInMix => 'ミックスでの表示頻度を下げます';

  @override
  String get dailyMixAddSongs => 'デイリーミックスを聴くにはライブラリに曲を追加してください。';

  @override
  String get dailyMixUnavailable => '今日のミックスの曲はライブラリで利用できなくなりました。';

  @override
  String get regenerateMix => 'ミックスを再生成';

  @override
  String get dailyMixFavsOnly => 'お気に入りからのセレクション。';

  @override
  String get dailyMixSelectionToday => '今日のライブラリからのセレクション。';

  @override
  String dailyMixFavsAndArtists(String artists) {
    return 'お気に入りと $artists の音楽。';
  }

  @override
  String dailyMixTodayWithArtists(String artists) {
    return '今日の $artists などのセレクション。';
  }

  @override
  String todayYourMixIs(String title) {
    return '今日のミックス: $title';
  }

  @override
  String mixSongsAndDescription(int count, String description) {
    return '$count 曲 · $description';
  }

  @override
  String playTrackTitle(String title) {
    return '$title を再生';
  }

  @override
  String get playMix => 'ミックスを再生';

  @override
  String get playMixShuffle => 'ミックスをシャッフル再生';

  @override
  String get mixPreferences => 'ミックス設定';

  @override
  String mixResetDislikedPrompt(int count) {
    return '「興味なし」に設定した $count 曲を通常の頻度に戻しますか？';
  }

  @override
  String get resetAction => 'リセット';

  @override
  String get saveAsPlaylist => 'プレイリストとして保存';

  @override
  String get holdSongForRecommendations => '曲を長押しするとおすすめを調整できます。';

  @override
  String get notInterested => '興味なし';

  @override
  String get notInterestedSubtitle => 'この曲を減らしてミックスを更新';

  @override
  String get collageStyle => 'コラージュスタイル';

  @override
  String get collageMosaic => 'モザイク';

  @override
  String get collageOrbit => 'オービット';

  @override
  String get collageCutouts => 'カットアウト';

  @override
  String get collageFan => 'ファン';

  @override
  String get monthJanShort => '1月';

  @override
  String get monthFebShort => '2月';

  @override
  String get monthMarShort => '3月';

  @override
  String get monthAprShort => '4月';

  @override
  String get monthMayShort => '5月';

  @override
  String get monthJunShort => '6月';

  @override
  String get monthJulShort => '7月';

  @override
  String get monthAugShort => '8月';

  @override
  String get monthSepShort => '9月';

  @override
  String get monthOctShort => '10月';

  @override
  String get monthNovShort => '11月';

  @override
  String get monthDecShort => '12月';

  @override
  String get joinAnd => '・';

  @override
  String get syncedLyrics => '同期歌詞';

  @override
  String get lyricPreviewLine1 => '街の音が響く';

  @override
  String get lyricPreviewLine2 => 'リズムに合わせて歩く';

  @override
  String get lyricStyleOriginal => 'Original RP';

  @override
  String get lyricStyleKaraoke => 'カラオケ';

  @override
  String get lyricStyleSoftFocus => 'ソフトフォーカス';

  @override
  String get lyricStylePulse => 'パルス';

  @override
  String get unlockLyrics => '歌詞のロックを解除';

  @override
  String get lockLyrics => '歌詞をロック';

  @override
  String get followSong => '曲に追従';

  @override
  String get openStage => '全画面表示';

  @override
  String get importLrcOrTxt => 'LRC / TXT を読み込む';

  @override
  String get exitStage => '全画面を終了';

  @override
  String get tapBackdropToHideControls => '背景をタップして操作を隠す';

  @override
  String get lyricsReadFailed => '保存された歌詞を読み込めませんでした。';

  @override
  String get lyricsFileTooLargeOrUnreadable => 'ファイルが 256 KB を超えているか読み込めません。';

  @override
  String get lyricsFileTooLarge => 'ファイルが 256 KB を超えています。';

  @override
  String get lyricsFileEmpty => 'ファイルが空です。';

  @override
  String get lyricsImportFailed => '歌詞を読み込めませんでした。';

  @override
  String get importLyricsPrompt => 'LRC または TXT 形式の歌詞を読み込んでください。';

  @override
  String get searchingLyrics => '歌詞を検索中…';

  @override
  String get noLyricsAvailable => '歌詞がありません。';

  @override
  String get importLyrics => '歌詞を読み込む';

  @override
  String get lyricsNoSyncTimes => 'この歌詞には同期タイミングが含まれていません。';

  @override
  String get mixVolume => '音量';

  @override
  String get mixEqualizer => 'イコライザー';

  @override
  String get mixEffects => 'エフェクト';

  @override
  String get mixPosition => '位置';

  @override
  String get mixCustom => 'カスタム';

  @override
  String get mixFade => 'フェード';

  @override
  String get mixPresetWave => 'ウェーブ';

  @override
  String get mixPresetCut => 'カット';

  @override
  String get mixPresetRhythmicCut => 'リズミカルカット';

  @override
  String get mixVolUniform => '均一';

  @override
  String get mixVolSmooth => 'スムーズ';

  @override
  String get mixVolLateIn => '遅めに入る';

  @override
  String get mixVolQuickOut => '素早く抜ける';

  @override
  String get mixEqFlat => 'フラット';

  @override
  String get mixEqReduceBass => '低音を抑える';

  @override
  String get mixEqBoostMids => '中音を強調';

  @override
  String get mixEqSoftenTreble => '高音を和らげる';

  @override
  String get mixFxNone => 'エフェクトなし';

  @override
  String get mixFxSoftLowPass => 'ソフトローパス';

  @override
  String get mixFxStrongLowPass => 'ストロングローパス';

  @override
  String get mixFxSoftHighPass => 'ソフトハイパス';

  @override
  String get mixFxStrongHighPass => 'ストロングハイパス';

  @override
  String get mixPreviewInterrupted => 'プレビュー再生が中断されました。';

  @override
  String get mixTransitionPlayFailed => 'このトランジションを再生できませんでした。';

  @override
  String get mixReadingAudio => 'オーディオを読み込み中…';

  @override
  String get mixWaveUnavailable => '波形を利用できません';

  @override
  String get mixEntry => 'イン';

  @override
  String get mixExit => 'アウト';

  @override
  String mixStep(String lane, int step) {
    return '$lane · ステップ $step';
  }

  @override
  String get mixSilence => '無音';

  @override
  String get mixCrossfadeStart => 'クロスフェード開始';

  @override
  String get mixStopPreview => 'プレビュー停止';

  @override
  String get mixLoopPreview => 'ループ再生';

  @override
  String get mixSave => 'ミックスを保存';

  @override
  String get mixPrevTransition => '前のトランジション';

  @override
  String get mixNextTransition => '次のトランジション';

  @override
  String mixTransitionCounter(int current, int total) {
    return 'トランジション $current / $total';
  }

  @override
  String get mixNeedsDurations => 'このトランジションを編集するには両方の曲の長さが必要です。';

  @override
  String mixBarsCount(int count) {
    return '$count 小節';
  }

  @override
  String mixDurationSeconds(int seconds) {
    return '長さ · $seconds 秒';
  }

  @override
  String get mixFullTransition => '全体のトランジション';

  @override
  String get mixVolPresetsBoth => '音量プリセット · 両トラック';

  @override
  String get mixVolBySteps => 'ステップ音量';

  @override
  String get mixLinear => 'リニア';

  @override
  String get mixEqualPower => '等パワー';

  @override
  String get mixInCurve => 'インカーブ';

  @override
  String get mixOutCurve => 'アウトカーブ';

  @override
  String get mixEqPresets => 'イコライザープリセット';

  @override
  String get mixMids => '中音';

  @override
  String get mixEffectsPresets => 'エフェクトプリセット';

  @override
  String get mixNoFilter => 'フィルタなし';

  @override
  String mixLowPassPercent(int percent) {
    return 'ローパス · $percent%';
  }

  @override
  String mixHighPassPercent(int percent) {
    return 'ハイパス · $percent%';
  }

  @override
  String get mixUseAuto => '自動を使用';

  @override
  String get mixMajor => 'メジャー';

  @override
  String get mixMinor => 'マイナー';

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
  String get searchInSettings => '設定を検索';

  @override
  String get clearSearch => '検索をクリア';

  @override
  String get noSettingsFound => '設定が見つかりません';

  @override
  String get preferencesSection => '設定';

  @override
  String get appearance => '外観';

  @override
  String get appearanceSubtitle => 'テーマ、ダークモード、プレイリスト表示';

  @override
  String get playback => '再生';

  @override
  String get playbackSubtitle => 'リピート、クロスフェード、音量正規化';

  @override
  String get library => 'ライブラリ';

  @override
  String get librarySettingsSubtitle => '音楽フォルダと権限';

  @override
  String get language => '言語';

  @override
  String get languageSystem => 'システムの言語';

  @override
  String get statsBackup => '統計のバックアップ';

  @override
  String get statsBackupSubtitle => '再生履歴を保存または復元';

  @override
  String get supportProjectSection => 'プロジェクトを応援';

  @override
  String get starOnGitHub => 'GitHub でスターを付ける';

  @override
  String get starOnGitHubSubtitle => 'RP Music を気に入っていただけたら、スターで応援できます。';

  @override
  String get systemSection => 'システム';

  @override
  String get backgroundPlayback => 'バックグラウンド再生';

  @override
  String get systemControlsSubtitle => 'システムコントロール';

  @override
  String get homeScreen => 'ホーム画面';

  @override
  String get playbackWidgetSubtitle => '再生ウィジェット';

  @override
  String get informationSection => '情報';

  @override
  String get aboutRpMusic => 'RP Music について';

  @override
  String get appVersionSubtitle => 'アプリバージョン';

  @override
  String get versionAndUpdatesSubtitle => 'バージョンとアップデート';

  @override
  String get customizationSection => 'カスタマイズ';

  @override
  String get themes => 'テーマ';

  @override
  String get liquidGlassBackground => 'Liquid Glass の背景';

  @override
  String get blurredCover => 'ぼかしたジャケット';

  @override
  String get coverColorsOption => 'ジャケットの色';

  @override
  String get playlistViewSetting => 'プレイリスト表示';

  @override
  String get playlistViewList => 'リスト';

  @override
  String get playlistViewCards => 'カード';

  @override
  String get darkTheme => 'ダークテーマ';

  @override
  String get amoledBlack => 'AMOLED ブラック';

  @override
  String get amoledBlackSubtitle => 'ダークテーマで純粋な黒の背景を使用します。';

  @override
  String get appColor => 'アプリの色';

  @override
  String get accentOriginal => 'オリジナル';

  @override
  String get accentSlateBlue => 'スレートブルー';

  @override
  String get accentSageGreen => 'セージグリーン';

  @override
  String get accentMauve => 'モーブ';

  @override
  String get accentClayRose => 'クレイローズ';

  @override
  String get accentSand => 'サンド';

  @override
  String get coverColorsSetting => 'ジャケットの色';

  @override
  String get coverColorsSubtitle => '再生中の曲に合わせてアプリの色を調整します。';

  @override
  String get fluidAnimations => '滑らかなアニメーション';

  @override
  String get fluidAnimationsSubtitle => '画面遷移や曲切り替えを滑らかにします。';

  @override
  String get mixCollageSection => 'ミックスコラージュ';

  @override
  String get rotateCollageDaily => '毎日スタイルを変更';

  @override
  String get artistImagesSection => 'アーティスト画像';

  @override
  String get artistPhotos => 'アーティスト写真';

  @override
  String get artistPhotosSubtitle =>
      '有効にすると Deezer でアーティスト名と曲名を検索し、Wikimedia を予備として使用します。写真は端末内に保存されます。';

  @override
  String get interfaceSize => 'UI サイズ';

  @override
  String get resetSizeTooltip => 'サイズをリセット';

  @override
  String get appIcon => 'アプリアイコン';

  @override
  String currentIcon(String name) {
    return '現在のアイコン: $name';
  }

  @override
  String get appIconChangeFailed => 'アイコンを変更できませんでした。';

  @override
  String get appIconAuto => '自動';

  @override
  String get appIconOriginal => 'オリジナル';

  @override
  String get appIconChristmas => 'クリスマス';

  @override
  String get appIconMonochrome => 'モノクロ';

  @override
  String get queueSection => 'キュー';

  @override
  String get repeat => 'リピート';

  @override
  String get repeatSettingOff => 'オフ';

  @override
  String get repeatSettingAll => '全キュー';

  @override
  String get repeatSettingOne => '1 曲';

  @override
  String get transitionsSection => 'トランジション';

  @override
  String get gaplessPlayback => 'ギャップレス再生';

  @override
  String get gaplessSubtitle => 'クロスフェードなしの切り替えに適用されます。';

  @override
  String get localMixer => 'ローカルミキサー';

  @override
  String get localMixerSubtitle => 'リズムが合う場合、前の曲のビートに合わせて次の曲を入れます。';

  @override
  String get crossfadeSongs => '曲間クロスフェード';

  @override
  String get crossfadeSubtitle => '自動で次の曲へ移るときに滑らかに繋ぎます。';

  @override
  String get manualCrossfade => '手動切り替え時のクロスフェード';

  @override
  String get manualCrossfadeSubtitle => '再生中にスキップや別曲を選択したときに適用されます。';

  @override
  String durationSecondsLabel(int seconds) {
    return '長さ: $seconds 秒';
  }

  @override
  String secondsShortValue(int seconds) {
    return '$seconds 秒';
  }

  @override
  String get volumeSection => '音量';

  @override
  String get replayGainTitle => '音量正規化 (ReplayGain)';

  @override
  String get replayGainOff => 'オフ';

  @override
  String get replayGainTrack => 'トラック単位';

  @override
  String get replayGainAlbum => 'アルバム単位';

  @override
  String get systemTraySection => 'システムトレイ';

  @override
  String get closeToTrayTitle => 'ウィンドウを閉じても再生を続ける';

  @override
  String get closeToTraySubtitle => 'RP Music を完全に終了するにはトレイから「終了」を選択してください。';

  @override
  String get notificationsSection => '通知';

  @override
  String get playbackControls => '再生コントロール';

  @override
  String get permissionGranted => '許可済み';

  @override
  String get permissionDisabled => '無効';

  @override
  String get permissionUnchecked => '権限未確認';

  @override
  String get requestPermission => '権限をリクエスト';

  @override
  String get openNotificationSettings => '通知設定を開く';

  @override
  String get batteryAndDiagnostics => 'バッテリーと診断';

  @override
  String get batteryRestrictions => 'バッテリー制限';

  @override
  String get batteryRestrictionsSubtitle =>
      'Android がバックグラウンド動作を制限していないか確認します。';

  @override
  String get mediaDiagnostics => 'メディア診断';

  @override
  String get mediaDiagnosticsSubtitle => 'オーディオとサービスの状態を確認します。';

  @override
  String get playbackWidgetSection => '再生ウィジェット';

  @override
  String get homeScreenControls => 'ホーム画面コントロール';

  @override
  String get homeScreenControlsSubtitle => 'RP Music を開かずにジャケット表示や再生操作ができます。';

  @override
  String get addWidget => 'ウィジェットを追加';

  @override
  String get addWidgetManualHint => 'ホーム画面を長押し → ウィジェット → RP Music。';

  @override
  String get allowDeleteTitle => 'ファイル削除を許可しますか？';

  @override
  String get allowDeleteDesc =>
      '書き込み権限を付与するため、Android が同じ音楽フォルダの選択を求めます。キャンセルしても再生は可能です。';

  @override
  String get storageSection => 'ストレージ';

  @override
  String get librarySource => 'ライブラリの取得元';

  @override
  String get wholeDevice => '端末全体';

  @override
  String get musicFolder => '音楽フォルダ';

  @override
  String get includesSubfolders => 'サブフォルダも含まれます。';

  @override
  String get androidIndexedAudio => 'Android に登録された音声。読み取り権限が必要です。';

  @override
  String get scanDrivesAudio => '利用可能なドライブから音声ファイルを検索します。';

  @override
  String get notSelected => '未選択';

  @override
  String get scanFiltersSection => 'スキャンフィルタ';

  @override
  String get minimumDuration => '最小再生時間';

  @override
  String get noMinimum => '制限なし';

  @override
  String secondsCount(int seconds) {
    return '$seconds 秒';
  }

  @override
  String get oneMinute => '1 分';

  @override
  String get twoMinutes => '2 分';

  @override
  String get excludeFolder => 'フォルダを除外';

  @override
  String get excludeFolderSubtitle => 'サブフォルダも除外されます。';

  @override
  String get removeExclusion => '除外を解除';

  @override
  String get filePermissionsSection => 'ファイル権限';

  @override
  String get allowDeletingFiles => 'ファイル削除を許可';

  @override
  String get chooseMusicFolderFirst => '先に音楽フォルダを選択してください。';

  @override
  String get folderWriteGranted => 'このフォルダへの権限が許可されています。';

  @override
  String get permissionCheckFailed => '権限を確認できませんでした。';

  @override
  String get checkingPermission => '権限を確認中…';

  @override
  String get permissionNotGranted => '権限が許可されていません。';

  @override
  String get aboutGithubLinkFailed => 'GitHub のリンクを開けませんでした。';

  @override
  String aboutVersionBeta(String version) {
    return 'バージョン $version · ベータ';
  }

  @override
  String get aboutDevelopment => '開発';

  @override
  String get aboutCreatorDeveloper => '作成者・開発者';

  @override
  String get aboutAndroidTester => 'Android テスター';

  @override
  String get aboutLinks => 'リンク';

  @override
  String get aboutSourceCode => 'ソースコード';

  @override
  String get aboutReportIssue => '問題を報告';

  @override
  String get aboutLicenses => 'ライセンス';

  @override
  String get aboutLicenseAndNotices => 'ライセンスと通知';

  @override
  String get aboutLicenseSubtitle => 'GPL-3.0-or-later およびサードパーティ通知';

  @override
  String get aboutDocuments => 'ドキュメント';

  @override
  String get aboutRpMusicLicense => 'RP Music ライセンス';

  @override
  String get aboutThirdPartyNotices => 'サードパーティ通知';

  @override
  String get aboutAndroidComponents => 'Android コンポーネント';

  @override
  String get aboutWindowsAudio => 'Windows オーディオ';

  @override
  String get aboutLibrariesAndResources => 'ライブラリとリソース';

  @override
  String get aboutLicensesByComponent => 'コンポーネント別ライセンス';

  @override
  String get themeBuiltInSection => 'RP Music 内蔵テーマ';

  @override
  String get themeDownloadedSection => 'ダウンロード済み';

  @override
  String get themeImport => 'テーマをインポート';

  @override
  String get themeRemoveTooltip => 'テーマを削除';

  @override
  String get themeCatalogSection => 'カタログ';

  @override
  String get themeAvailable => '利用可能なテーマ';

  @override
  String get themeRefreshCatalog => 'カタログを更新';

  @override
  String get themeCatalogError => 'カタログを開けませんでした';

  @override
  String get themeUpdateAvailable => 'アップデートがあります';

  @override
  String get themeInstalled => 'インストール済み';

  @override
  String get themeUpdateAction => 'テーマを更新';

  @override
  String get themeDownloadAction => 'ダウンロード';

  @override
  String get themeLoadError => 'テーマを読み込み、ダウンロード、または保存できませんでした。';

  @override
  String get updateCurrent => '現在';

  @override
  String get updateNew => '最新';

  @override
  String updateCurrentVersionLabel(String version) {
    return '現在のバージョン: $version';
  }

  @override
  String updateNewVersionLabel(String version) {
    return '新しいバージョン: $version';
  }

  @override
  String get updateWhatsNew => '更新内容';

  @override
  String updateDownloadingPercent(int percent) {
    return 'ダウンロード中 $percent%';
  }

  @override
  String get updateManualAndroidHint =>
      '公式ページからダウンロードし、「ファイル」アプリで APK を開いてください。アプリをアンインストールしないでください。';

  @override
  String get updateExportAndroidHint =>
      'ダウンロードはキャンセルできます。後で APK を保存して「ファイル」から開けます。';

  @override
  String get updateAutoAndroidHint => 'ここでダウンロードします。Android がインストールの確認を求めます。';

  @override
  String get updateWindowsHint =>
      'ZIP をここにダウンロードします。後で展開し、トレイから旧バージョンを終了してください。';

  @override
  String get updateLater => '後で';

  @override
  String get updateCancelDownload => 'ダウンロードを中止';

  @override
  String get updateDownloadFromWeb => 'Web からダウンロード';

  @override
  String get updateAction => '更新';

  @override
  String get updateSaveApk => 'APK を保存';

  @override
  String get updateInstallAction => '更新をインストール';

  @override
  String get updateShowZip => 'ダウンロードした ZIP を表示';

  @override
  String get updateAvailableTitle => 'アップデートがあります';

  @override
  String get updatesSection => 'アップデート';

  @override
  String get updateCheckOnStart => '起動時に確認';

  @override
  String get updateCheckOnStartSubtitle => 'RP Music の起動時に確認します。';

  @override
  String get updateIncludePreviews => 'テスト版を含める';

  @override
  String get updateChecking => '確認中…';

  @override
  String get updateCheckNow => 'アップデートを確認';

  @override
  String get updateViewAction => 'アップデートを表示';

  @override
  String get diagnosticsConsulting => '確認中…';

  @override
  String get diagnosticsUnavailable => '利用不可';

  @override
  String get diagnosticsActive => '再生中';

  @override
  String get diagnosticsPaused => '一時停止';

  @override
  String get diagnosticsNoneRecorded => '記録なし';

  @override
  String diagnosticsHeader(String version) {
    return 'RP Music $version · メディア診断';
  }

  @override
  String diagnosticsPlaybackState(String state) {
    return '再生状態: $state';
  }

  @override
  String diagnosticsAudioLine(String state, int seconds, int queue, int index) {
    return 'オーディオ: $state; 位置: ${seconds}s; キュー: $queue; インデックス: $index';
  }

  @override
  String diagnosticsLastSystemError(String error) {
    return '最新のサービスエラー: $error';
  }

  @override
  String diagnosticsLastPlaybackError(String error) {
    return '最新のオーディオエラー: $error';
  }

  @override
  String get diagnosticsRecentEvents => '最近のイベント (現在のセッション):';

  @override
  String get diagnosticsOperationFailed => '操作を完了できませんでした。';

  @override
  String get diagnosticsCopyText => 'テキストをコピー';

  @override
  String get diagnosticsTextCopied => 'テキストをコピーしました。';

  @override
  String get diagnosticsExportLog => 'ログを書き出す';

  @override
  String get diagnosticsExportCancelled => '書き出しをキャンセルしました。';

  @override
  String get diagnosticsLogExported => 'ログを書き出しました。';

  @override
  String get diagnosticsImportLog => 'ログを読み込む';

  @override
  String get diagnosticsImportCancelled => '読み込みをキャンセルしました。';

  @override
  String get diagnosticsLogTooLarge => 'ログが 256 KB を超えています。';

  @override
  String get diagnosticsLogImported => '閲覧用にログを読み込みました。実行やサーバー送信は行われません。';

  @override
  String get mediaToolsCreateEdit => 'エディットを作成';

  @override
  String get mediaToolsQueryFailed => 'アドオンを確認できませんでした。';

  @override
  String get mediaToolsWindowsPending =>
      'Windows 版エディタは保留中です。RP Music は通常の再生を維持します。';

  @override
  String get mediaToolsInstallHint =>
      '動画を作成するには RP Edits アドオンをインストールしてください。別途インストールされ、音楽ファイルは変更しません。';

  @override
  String get mediaToolsEditCopy => 'この曲のコピーを編集';

  @override
  String get mediaToolsOpenFailed => 'エディタを開けませんでした。インストールを確認して再試行してください。';

  @override
  String get themeModeTitle => 'テーマモード';

  @override
  String get themeModeSystem => 'システムに従う';

  @override
  String get themeModeLight => 'ライトテーマ';

  @override
  String get hapticFeedback => '触覚フィードバック';

  @override
  String get hapticFeedbackSubtitle => 'ナビゲーションバーのスライドや主要コントロールの操作時に軽く振動します。';

  @override
  String get enabledLabel => '有効';

  @override
  String get disabledLabel => '無効';

  @override
  String get skipSilenceTitle => '無音部分をスキップ';

  @override
  String get skipSilenceSubtitle => '再生中の長い無音区間を自動でスキップします。';

  @override
  String get audioFocusSection => 'イヤホンと割り込み';

  @override
  String get pauseOnDisconnectTitle => 'イヤホン切断時に一時停止';

  @override
  String get pauseOnDisconnectSubtitle => '有線イヤホンやBluetoothが切断されると自動で一時停止します。';

  @override
  String get audioInterruptionsTitle => '音声の割り込み時';

  @override
  String get audioInterruptionPause => '一時停止して再開';

  @override
  String get audioInterruptionDuck => '音量を下げる';

  @override
  String get audioInterruptionIgnore => '無視する';

  @override
  String get lyricFontSizeTitle => '歌詞の文字サイズ';

  @override
  String get lyricFontSizeCompact => 'コンパクト';

  @override
  String get lyricFontSizeNormal => '標準';

  @override
  String get lyricFontSizeLarge => '大きめ';

  @override
  String get keepScreenOnLyricsTitle => '画面を常時点灯';

  @override
  String get keepScreenOnLyricsSubtitle => '歌詞を表示している間は画面が消灯しないようにします。';

  @override
  String get cacheAndMaintenanceSection => 'キャッシュとメンテナンス';

  @override
  String get storageCacheTitle => '保存済みキャッシュ';

  @override
  String get storageCacheCalculating => 'サイズを計算中…';

  @override
  String storageCacheBreakdown(
    String thumbnails,
    String portraits,
    String lyrics,
  ) {
    return 'サムネイル: $thumbnails · ポートレート: $portraits · 歌詞: $lyrics';
  }

  @override
  String get clearCacheAction => '画像キャッシュを削除';

  @override
  String get clearCacheConfirmTitle => '画像キャッシュを削除しますか？';

  @override
  String get clearCacheConfirmBody =>
      'キャッシュされたジャケットのサムネイルやアーティスト画像を削除して空き容量を増やします。プレイリスト、お気に入り、歌詞、統計は保持されます。';

  @override
  String get cacheClearedMessage => '画像キャッシュを削除しました。';

  @override
  String get rescanMetadataTitle => 'メタデータを再スキャン';

  @override
  String get rescanMetadataSubtitle => 'ライブラリの曲名、アーティスト、アルバム、ジャケットを再読み込みします。';

  @override
  String get rescanMetadataDone => 'メタデータを更新しました。';

  @override
  String get backupSectionSubtitle => '統計、ローカルプレイリスト、お気に入り';

  @override
  String get playlistsBackupSection => 'プレイリストとお気に入り';

  @override
  String get exportPlaylistsTitle => 'プレイリストとお気に入りを書き出す';

  @override
  String get exportPlaylistsSubtitle => '手動プレイリストとお気に入りをJSONファイルに保存します。';

  @override
  String get restorePlaylistsTitle => 'プレイリストとお気に入りを復元';

  @override
  String get restorePlaylistsSubtitle => '以前のJSONバックアップを読み込んで統合します。';

  @override
  String get restorePlaylistsConfirm =>
      'お気に入りが追加され、ファイル内の手動プレイリストが更新されます。他のローカルプレイリストはそのまま残ります。';

  @override
  String get playlistsBackupSaved => 'プレイリストのバックアップを保存しました。';

  @override
  String playlistsBackupRestored(int playlists, int favorites) {
    return 'プレイリスト$playlists件とお気に入り$favorites件を復元しました。';
  }
}
