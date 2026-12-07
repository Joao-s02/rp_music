// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'RP Music';

  @override
  String get navLibrary => 'Biblioteca';

  @override
  String get navDailyMix => 'Mix diário';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Salvar';

  @override
  String get apply => 'Aplicar';

  @override
  String get delete => 'Excluir';

  @override
  String get close => 'Fechar';

  @override
  String get back => 'Voltar';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get understood => 'Entendi';

  @override
  String get undo => 'Desfazer';

  @override
  String get play => 'Reproduzir';

  @override
  String get pause => 'Pausar';

  @override
  String get previous => 'Anterior';

  @override
  String get next => 'Próxima';

  @override
  String get shuffle => 'Aleatório';

  @override
  String get repeatOff => 'Repetição desativada';

  @override
  String get repeatOne => 'Repetir música';

  @override
  String get repeatAll => 'Repetir tudo';

  @override
  String get favorite => 'Favorito';

  @override
  String get localAudio => 'Áudio local';

  @override
  String get audioFormatFallback => 'Áudio';

  @override
  String get chooseSongPrompt => 'Escolha uma música';

  @override
  String get yourLocalLibrary => 'Sua biblioteca local';

  @override
  String get unknownArtist => 'Artista desconhecido';

  @override
  String get noSong => 'Sem música';

  @override
  String get libraryViewTitle => 'Visualização da biblioteca';

  @override
  String get libraryCategorySongs => 'Músicas';

  @override
  String get libraryCategoryAlbums => 'Álbuns';

  @override
  String get libraryCategoryArtists => 'Artistas';

  @override
  String get libraryCategoryFolders => 'Pastas';

  @override
  String get libraryCategoryFavorites => 'Favoritas';

  @override
  String get libraryCategoryPlaylists => 'Listas';

  @override
  String libraryTrackCountStatus(int count) {
    return 'Biblioteca · $count faixas';
  }

  @override
  String libraryTrackCountScanningStatus(int count, int processed, int total) {
    return 'Biblioteca · $count faixas · Metadados $processed/$total';
  }

  @override
  String get search => 'Buscar';

  @override
  String get searchSongs => 'Buscar músicas';

  @override
  String get closeSearch => 'Fechar busca';

  @override
  String get searchInYourMusic => 'Buscar na sua música';

  @override
  String get recentSearches => 'Buscas recentes';

  @override
  String get clearHistory => 'Limpar histórico';

  @override
  String get searchPrompt => 'Busque músicas, artistas, álbuns ou listas';

  @override
  String get seeLess => 'Ver menos';

  @override
  String seeAllCount(int count) {
    return 'Ver tudo ($count)';
  }

  @override
  String get noResults => 'Sem resultados';

  @override
  String get noResultsDot => 'Sem resultados.';

  @override
  String get songOptionsTooltip => 'Opções da música';

  @override
  String goToAlbumItem(String album) {
    return 'Ir ao álbum · $album';
  }

  @override
  String goToArtistItem(String artist) {
    return 'Ir ao artista · $artist';
  }

  @override
  String get moreOptions => 'Mais opções';

  @override
  String get newPlaylist => 'Nova lista';

  @override
  String get libraryOptionsTooltip => 'Opções da biblioteca';

  @override
  String get chooseFolder => 'Escolher pasta';

  @override
  String get folderShort => 'Pasta';

  @override
  String get openingYourLibrary => 'Abrindo sua biblioteca…';

  @override
  String get favoritesEmpty => 'Suas músicas favoritas aparecerão aqui.';

  @override
  String get emptyTracksFallback =>
      'Nenhuma música. Atualize a pasta ou altere sua busca.';

  @override
  String get pullToRefreshLibrary => 'Atualizar biblioteca';

  @override
  String get filtering => 'Ordenação';

  @override
  String get playNext => 'Reproduzir a seguir';

  @override
  String get addToEndOfQueue => 'Adicionar ao fim da fila';

  @override
  String get refresh => 'Atualizar';

  @override
  String get orderTooltip => 'Ordenar';

  @override
  String get sortSongs => 'Ordenar músicas';

  @override
  String get sortPlaylists => 'Ordenar listas';

  @override
  String get descending => 'Decrescente';

  @override
  String get ascending => 'Crescente';

  @override
  String get sortByTitle => 'Título';

  @override
  String get sortByArtist => 'Artista';

  @override
  String get sortByAlbum => 'Álbum';

  @override
  String get sortByDuration => 'Duração';

  @override
  String get sortByModified => 'Data de modificação';

  @override
  String get sortBySize => 'Tamanho';

  @override
  String get sortByFilename => 'Nome do arquivo';

  @override
  String get sortByName => 'Nome';

  @override
  String get sortBySongCount => 'Quantidade de músicas';

  @override
  String get rootFolder => 'Pasta raiz';

  @override
  String songsCount(int count) {
    return '$count músicas';
  }

  @override
  String songsCountWithArtist(int count, String artist) {
    return '$count músicas · $artist';
  }

  @override
  String tracksCount(int count) {
    return '$count faixas';
  }

  @override
  String get playAlbum => 'Reproduzir álbum';

  @override
  String get addAlbumToPlaylist => 'Adicionar álbum a uma lista';

  @override
  String get createNewPlaylist => 'Criar nova lista';

  @override
  String get albumAddedToPlaylist => 'Álbum adicionado à lista';

  @override
  String get addedNext => 'Adicionado a seguir';

  @override
  String get addedToQueue => 'Adicionado à fila';

  @override
  String get removedFromPlaylist => 'Removida da lista';

  @override
  String get removeFromThisPlaylist => 'Remover desta lista';

  @override
  String get addToFavorites => 'Adicionar aos favoritos';

  @override
  String get removeFromFavorites => 'Remover dos favoritos';

  @override
  String get addToPlaylist => 'Adicionar a uma lista';

  @override
  String get songDetails => 'Detalhes da música';

  @override
  String get deleteFromDevice => 'Excluir do dispositivo';

  @override
  String get createPlaylistLabel => 'Criar lista';

  @override
  String get chooseNewPlaylistName => 'Escolha um novo nome para a lista.';

  @override
  String get addAction => 'Adicionar';

  @override
  String get playlistOptionsTooltip => 'Opções da lista';

  @override
  String get changeCover => 'Alterar capa';

  @override
  String get deletePlaylist => 'Excluir lista';

  @override
  String playlistMissingCount(int count) {
    return '$count músicas indisponíveis nesta pasta';
  }

  @override
  String get playlistMissingSubtitle =>
      'Elas são mantidas caso você volte à pasta anterior.';

  @override
  String get removeAction => 'Remover';

  @override
  String get savedAutomaticPlaylist => 'Lista automática salva';

  @override
  String get localPlaylistLabel => 'LISTA LOCAL';

  @override
  String playlistDescription(int count, int minutes) {
    return '$count músicas · $minutes min';
  }

  @override
  String playlistDescriptionMissing(int count, int minutes, int missing) {
    return '$count músicas · $minutes min · $missing indisponíveis';
  }

  @override
  String get mixActive => 'Mix ativo';

  @override
  String get enableMix => 'Ativar mix';

  @override
  String get playlistEmptyOutsideFolder =>
      'As músicas desta lista estão fora da pasta atual.';

  @override
  String get playlistEmptyAddFromLibrary =>
      'Adicione músicas pelo menu da biblioteca.';

  @override
  String get createPlaylistEmpty => 'Crie uma lista para reunir sua música.';

  @override
  String playlistAvailableCount(int count) {
    return '$count disponíveis';
  }

  @override
  String playlistAvailableCountMissing(int count, int missing) {
    return '$count disponíveis · $missing indisponíveis';
  }

  @override
  String deletePlaylistConfirm(String name) {
    return 'Excluir «$name»? As músicas continuarão no dispositivo e na biblioteca.';
  }

  @override
  String get mixSavedSnack => 'Mix salvo em Biblioteca → Listas';

  @override
  String get viewPlaylist => 'Ver lista';

  @override
  String get deleteFromDeviceTitle => 'Excluir do dispositivo?';

  @override
  String deleteFromDeviceConfirm(String title) {
    return 'O arquivo de «$title» será apagado e removido dos favoritos e listas. Esta ação não pode ser desfeita.';
  }

  @override
  String get deleteFileButton => 'Excluir arquivo';

  @override
  String get newPlaylistTitle => 'Nova lista';

  @override
  String get nameLabel => 'Nome';

  @override
  String get createAction => 'Criar';

  @override
  String get chooseOwnImage => 'Escolher imagem própria';

  @override
  String get useAutomaticMosaic => 'Usar mosaico automático';

  @override
  String get imageMaxSizeError => 'Escolha uma imagem de até 8 MB.';

  @override
  String get imageTooManyPixelsError => 'A imagem tem pixels demais.';

  @override
  String get imageSaveError => 'Não foi possível salvar a imagem.';

  @override
  String get backToAlbums => 'Voltar aos álbuns';

  @override
  String get albumOptionsTooltip => 'Opções do álbum';

  @override
  String get localAlbumLabel => 'ÁLBUM LOCAL';

  @override
  String get variousArtists => 'Vários artistas';

  @override
  String albumDescriptionKnown(int count, String duration) {
    return '$count músicas · $duration conhecidos';
  }

  @override
  String albumTrackCount(int count) {
    return '$count músicas';
  }

  @override
  String get currentQueueTab => 'Fila atual';

  @override
  String get albumTracksTab => 'Faixas do álbum';

  @override
  String get albumNoMatchingTracks =>
      'Nenhuma música correspondente neste álbum.';

  @override
  String get albumQueueEmpty =>
      'A fila está vazia. Reproduza o álbum para começar.';

  @override
  String get noIndexedMusicBadge => '● Sem música indexada · 0 faixas';

  @override
  String get emptyLibraryTitle => 'Sua biblioteca está em silêncio';

  @override
  String get emptyLibrarySubtitle =>
      'O RP Music reproduz arquivos de áudio locais armazenados no dispositivo sem precisar de conexão ou contas.';

  @override
  String get openingFolder => 'Abrindo pasta…';

  @override
  String get scanDevice => 'Escanear dispositivo';

  @override
  String get subfoldersIncludedNote => 'Incluiremos também as subpastas.';

  @override
  String get suggestedQuickPaths => 'CAMINHOS RÁPIDOS SUGERIDOS';

  @override
  String get commonFolder => 'Pasta comum';

  @override
  String get sdCard => 'Cartão SD';

  @override
  String get chooseIfAvailable => 'Escolher se disponível';

  @override
  String get welcomeTitle1 => 'Sua música, do seu jeito';

  @override
  String get welcomeDesc1 =>
      'Ouça seus arquivos no RP Music sem conta nem conexão.';

  @override
  String get welcomeTitle2 => 'Escolha onde buscar música';

  @override
  String get welcomeDesc2 =>
      'Escolha uma pasta de música ou busque o áudio compatível no dispositivo.';

  @override
  String get welcomeTitle3 => 'Controles à mão';

  @override
  String get welcomeDesc3 =>
      'Ative as notificações de reprodução para acessar os controles pelo Android. Você pode decidir depois em Ajustes.';

  @override
  String get welcomeTitle4 => 'Dê o play';

  @override
  String get welcomeDesc4 =>
      'Toque em uma música na Biblioteca e abra o reprodutor pela barra inferior. De lá você pode ver a fila, acompanhar a letra ou ajustar o som.';

  @override
  String get changeFolder => 'Alterar pasta';

  @override
  String libraryReadyCount(int count) {
    return 'Biblioteca pronta · $count músicas';
  }

  @override
  String get notificationsEnabled => 'Notificações ativadas';

  @override
  String get allowNotifications => 'Permitir notificações';

  @override
  String stepOfTotal(int step, int total) {
    return 'Passo $step de $total';
  }

  @override
  String get openLibrary => 'Abrir biblioteca';

  @override
  String get chooseLater => 'Escolher depois';

  @override
  String get continueAction => 'Continuar';

  @override
  String get openPlayerTooltip => 'Abrir reprodutor';

  @override
  String get nowPlayingTitle => 'Tocando agora';

  @override
  String get minimizePlayerLabel => 'Minimizar reprodutor';

  @override
  String get showNavigationTooltip => 'Mostrar navegação';

  @override
  String get audioOutput => 'Saída de áudio';

  @override
  String get changeAudioOutputTooltip => 'Alterar saída de áudio';

  @override
  String get soundSettings => 'Ajustes de som';

  @override
  String get bluetoothDevices => 'Dispositivos Bluetooth';

  @override
  String get audioOutputChangeFailed =>
      'Não foi possível alterar a saída de áudio.';

  @override
  String get windowsSoundSettingsHint =>
      'Abra Sistema > Som para alterar a saída.';

  @override
  String get lyrics => 'Letras';

  @override
  String get queue => 'Fila';

  @override
  String get volume => 'Volume';

  @override
  String get mute => 'Silenciar';

  @override
  String get unmute => 'Ativar som';

  @override
  String volumePercentSemantic(int percent) {
    return 'Volume $percent por cento';
  }

  @override
  String get playerOptionsTooltip => 'Opções do reprodutor';

  @override
  String get goToAlbum => 'Ir ao álbum';

  @override
  String get equalizer => 'Equalizador';

  @override
  String get shareSong => 'Compartilhar música';

  @override
  String get shareSongFailed => 'Não foi possível compartilhar a música.';

  @override
  String get sleepTimer => 'Temporizador';

  @override
  String sleepTimerRemaining(int minutes) {
    return 'Restam $minutes min';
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
    return 'A música pausará em $minutes min';
  }

  @override
  String get detailTitle => 'Título';

  @override
  String get detailArtists => 'Artistas';

  @override
  String get detailAlbum => 'Álbum';

  @override
  String get detailSource => 'Fonte';

  @override
  String get detailFormat => 'Formato';

  @override
  String get detailDuration => 'Duração';

  @override
  String get detailTrack => 'Faixa';

  @override
  String get detailDisc => 'Disco';

  @override
  String get detailSize => 'Tamanho';

  @override
  String get detailLocation => 'Localização';

  @override
  String get closeQueue => 'Fechar fila';

  @override
  String get recentlyPlayed => 'Ouvidas recentemente';

  @override
  String get editMix => 'Editar mix';

  @override
  String get shuffleEnabled => 'Aleatório ativado';

  @override
  String get unlockOrder => 'Desbloquear ordem';

  @override
  String get lockOrder => 'Bloquear ordem';

  @override
  String get disableQueueRepeat => 'Desativar repetição da fila';

  @override
  String get repeatQueueForever => 'Repetir fila infinitamente';

  @override
  String get shuffleQueue => 'Misturar fila';

  @override
  String get clearPending => 'Limpar pendentes';

  @override
  String playingNowArtist(String artist) {
    return 'Tocando agora · $artist';
  }

  @override
  String get upNext => 'A seguir';

  @override
  String get noPendingSongs => 'Nenhuma música pendente';

  @override
  String get moveNext => 'Mover para tocar a seguir';

  @override
  String get moveUp => 'Subir';

  @override
  String get moveDown => 'Descer';

  @override
  String get removeFromQueue => 'Remover da fila';

  @override
  String get songRemovedFromQueue => 'Música removida';

  @override
  String get dragToReorder => 'Arraste para reordenar';

  @override
  String get removedFromFavorites => 'Removida dos favoritos';

  @override
  String get eqBasic => 'Básico';

  @override
  String get eqAdvanced => 'Avançado';

  @override
  String get eqUnavailable =>
      'O equalizador não está disponível neste dispositivo.';

  @override
  String get eqOpenSongForBands => 'Abra uma música para carregar as bandas.';

  @override
  String get eqDeviceNoGain =>
      'O dispositivo não permite ajustar o ganho das bandas.';

  @override
  String get eqPresets => 'Predefinições';

  @override
  String get eqPresetFlat => 'Plano';

  @override
  String get eqPresetBass => 'Graves';

  @override
  String get eqPresetVocals => 'Vozes';

  @override
  String get eqPresetTreble => 'Agudos';

  @override
  String get eqBassLevel => 'Nível de graves';

  @override
  String get eqTrebleLevel => 'Nível de agudos';

  @override
  String get eqAndroidBandsNote =>
      'A curva adapta-se às bandas do equalizador do Android. Filtros paramétricos e efeitos adicionais não estão disponíveis.';

  @override
  String get eqPreamp => 'Pré-amplificação';

  @override
  String get eqStereoBalance => 'Balanço estéreo';

  @override
  String get eqBalanceCenter => 'Centro';

  @override
  String eqBalanceLeft(int percent) {
    return '$percent% esq.';
  }

  @override
  String eqBalanceRight(int percent) {
    return '$percent% dir.';
  }

  @override
  String get eqPeakLimiter => 'Limitador de picos';

  @override
  String get eqNoDynamics =>
      'Esta compilação não possui pré-amplificação, balanço nem limitador.';

  @override
  String get eqParametricFilters => 'Filtros paramétricos';

  @override
  String get eqRemoveFilter => 'Remover filtro';

  @override
  String get eqAddFilter => 'Adicionar filtro';

  @override
  String get eqSavedProfiles => 'Perfis salvos';

  @override
  String eqProfileOptions(String name) {
    return 'Opções de $name';
  }

  @override
  String get eqExport => 'Exportar';

  @override
  String get eqSaveProfile => 'Salvar perfil';

  @override
  String get eqImportProfile => 'Importar perfil';

  @override
  String get eqProfileName => 'Nome do perfil';

  @override
  String get eqProfileTooLarge => 'O arquivo do perfil é grande demais.';

  @override
  String get eqOperationFailed =>
      'Não foi possível concluir a operação do equalizador.';

  @override
  String eqFilterValueRange(double min, double max) {
    return 'Digite um valor entre $min e $max.';
  }

  @override
  String get eqParametricFilter => 'Filtro paramétrico';

  @override
  String get eqFrequencyHz => 'Frequência (Hz)';

  @override
  String get eqGainDb => 'Ganho (dB)';

  @override
  String get eqQFactor => 'Fator Q · largura de banda';

  @override
  String get profile => 'Perfil';

  @override
  String get profileCardSubtitle => 'Seu perfil, estatísticas e RP Rewind';

  @override
  String get editProfile => 'Editar perfil';

  @override
  String get yourProfile => 'Seu perfil';

  @override
  String get addPhoto => 'Adicionar foto';

  @override
  String get changePhoto => 'Alterar foto';

  @override
  String get removePhoto => 'Remover foto';

  @override
  String get usernameLabel => 'Nome de usuário';

  @override
  String get profileLocalNotice => 'Seu perfil é salvo neste dispositivo.';

  @override
  String get saveProfile => 'Salvar perfil';

  @override
  String get profileInvalidImage => 'Escolha uma imagem válida de até 12 MB.';

  @override
  String get profileSaveFailed => 'Não foi possível salvar o perfil.';

  @override
  String get noListensYet => 'Nenhuma reprodução registrada ainda.';

  @override
  String get statsWelcome => 'Bem-vindo às suas estatísticas';

  @override
  String statsWelcomeUser(String name) {
    return 'Bem-vindo às suas estatísticas, $name';
  }

  @override
  String get playbackTimeSection => 'Tempo de reprodução';

  @override
  String get today => 'Hoje';

  @override
  String get thisWeek => 'Esta semana';

  @override
  String get thisMonth => 'Este mês';

  @override
  String get yourActivitySection => 'Sua atividade';

  @override
  String get period => 'Período';

  @override
  String get last7Days => 'Últimos 7 dias';

  @override
  String get last30Days => 'Últimos 30 dias';

  @override
  String get allHistory => 'Todo o histórico';

  @override
  String listensCount(int count) {
    return '$count reproduções';
  }

  @override
  String differentSongsCount(int count) {
    return '$count músicas diferentes';
  }

  @override
  String get currentStreak => 'Sequência atual';

  @override
  String get longestStreak => 'Maior sequência';

  @override
  String get streakOneDay => '1 dia';

  @override
  String streakManyDays(int days) {
    return '$days dias';
  }

  @override
  String get monthlyActivity => 'Atividade por mês';

  @override
  String get dailyActivity => 'Atividade diária';

  @override
  String get noActivityYet => 'Nenhuma atividade registrada ainda.';

  @override
  String listensForBucket(String label) {
    return 'Reproduções em $label';
  }

  @override
  String get top5Songs => 'Top 5 músicas';

  @override
  String get oldListensHistoryNote =>
      'Reproduções antigas sem detalhe diário aparecem no ranking de Todo o histórico.';

  @override
  String get noListensRecorded => 'Nenhuma reprodução registrada ainda';

  @override
  String get songCountThresholdNote =>
      'Uma música conta ao ouvir mais de 30 segundos.';

  @override
  String get top5Artists => 'Top 5 artistas';

  @override
  String get noArtistsInPeriod => 'Ainda não há artistas neste período.';

  @override
  String get listeningHabits => 'Hábitos de escuta';

  @override
  String get noListeningTimeYet =>
      'Nenhum tempo de reprodução registrado ainda';

  @override
  String get favoriteDay => 'Dia favorito';

  @override
  String get mostIntenseDay => 'Seu dia mais intenso';

  @override
  String get averagePerListeningDay => 'Média por dia de escuta';

  @override
  String get weekdayMonShort => 'seg';

  @override
  String get weekdayTueShort => 'ter';

  @override
  String get weekdayWedShort => 'qua';

  @override
  String get weekdayThuShort => 'qui';

  @override
  String get weekdayFriShort => 'sex';

  @override
  String get weekdaySatShort => 'sáb';

  @override
  String get weekdaySunShort => 'dom';

  @override
  String get weekdayMon => 'Segunda-feira';

  @override
  String get weekdayTue => 'Terça-feira';

  @override
  String get weekdayWed => 'Quarta-feira';

  @override
  String get weekdayThu => 'Quinta-feira';

  @override
  String get weekdayFri => 'Sexta-feira';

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
  String get listeningHistorySection => 'Histórico de escuta';

  @override
  String get saveBackup => 'Salvar cópia';

  @override
  String get saveBackupSubtitle =>
      'Escolha onde salvar o arquivo JSON. Também pode enviá-lo ao Drive.';

  @override
  String get restoreBackup => 'Restaurar cópia';

  @override
  String get restoreBackupSubtitle =>
      'Selecione um arquivo de estatísticas do RP Music.';

  @override
  String get backupIncompatible =>
      'A cópia é incompatível, está danificada ou passa de 32 MB.';

  @override
  String get operationFailedTryAgain =>
      'Não foi possível concluir a operação. Tente novamente.';

  @override
  String get backupExceeds32Mb => 'A cópia ultrapassa 32 MB.';

  @override
  String get backupSaved => 'Cópia de estatísticas salva.';

  @override
  String get restoreStatsTitle => 'Restaurar estatísticas?';

  @override
  String get restoreStatsConfirm =>
      'A cópia substituirá o histórico de escuta deste dispositivo.';

  @override
  String get restoreAction => 'Restaurar';

  @override
  String get statsRestored => 'Estatísticas restauradas.';

  @override
  String get rewindTitle => 'RP Rewind';

  @override
  String get rewindArrivesDec31 => 'Seu Rewind chega em 31 de dezembro';

  @override
  String get rewindNotAvailableYet => 'Nenhum Rewind disponível ainda';

  @override
  String get rewindLocalNote =>
      'Seu resumo é preparado com as reproduções salvas neste dispositivo.';

  @override
  String yourRewindYear(int year) {
    return 'Seu RP Rewind $year';
  }

  @override
  String rewindYearTitle(int year) {
    return 'RP Rewind $year';
  }

  @override
  String get rewindExportFailed => 'Não foi possível exportar o Rewind.';

  @override
  String rewindSongsAndArtists(int songs, int artists) {
    return '$songs músicas · $artists artistas';
  }

  @override
  String rewindBestStreak(int days) {
    return 'Melhor sequência · $days dias';
  }

  @override
  String rewindMostActiveDay(String date) {
    return 'Dia mais ativo · $date';
  }

  @override
  String rewindMostActiveMonth(int month, int year) {
    return 'Mês mais ativo · $month/$year';
  }

  @override
  String rewindTopGenre(String genre) {
    return 'Gênero mais ouvido · $genre';
  }

  @override
  String rewindMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String rewindArtistOfYearLabel(String artist) {
    return 'Artista do ano · $artist';
  }

  @override
  String rewindSinceDate(String date, String name) {
    return 'Desde $date · $name';
  }

  @override
  String get rewindMyMusicalYear => 'Meu ano musical';

  @override
  String get rewindYourMusicalYear => 'Seu ano musical';

  @override
  String rewindListensSince(String date) {
    return 'Reproduções desde $date';
  }

  @override
  String get rewindListeningTime => 'Tempo de escuta';

  @override
  String rewindMinutesLong(int minutes) {
    return '$minutes minutos';
  }

  @override
  String get rewindYourSongOfYear => 'Sua música do ano';

  @override
  String get rewindYourArtistOfYear => 'Seu artista do ano';

  @override
  String get rewindHowYouListened => 'Como você ouviu';

  @override
  String get rewindFormatStory => 'Story';

  @override
  String get rewindFormatSquare => 'Quadrado';

  @override
  String get rewindFormatPortrait => 'Vertical';

  @override
  String get rewindCoverColor => 'Cor da capa';

  @override
  String get rewindSavePng => 'Salvar PNG';

  @override
  String get shareAction => 'Compartilhar';

  @override
  String get appearLessInMix => 'Aparecerá menos no seu mix';

  @override
  String get dailyMixAddSongs =>
      'Adicione músicas à biblioteca para ouvir seu mix diário.';

  @override
  String get dailyMixUnavailable =>
      'As músicas do mix de hoje não estão mais disponíveis na sua biblioteca.';

  @override
  String get regenerateMix => 'Gerar novo mix';

  @override
  String get dailyMixFavsOnly => 'Uma seleção com suas favoritas.';

  @override
  String get dailyMixSelectionToday =>
      'Uma seleção da sua biblioteca para hoje.';

  @override
  String dailyMixFavsAndArtists(String artists) {
    return 'Suas favoritas e músicas de $artists.';
  }

  @override
  String dailyMixTodayWithArtists(String artists) {
    return 'Uma seleção para hoje com $artists.';
  }

  @override
  String todayYourMixIs(String title) {
    return 'Hoje seu mix é $title';
  }

  @override
  String mixSongsAndDescription(int count, String description) {
    return '$count músicas · $description';
  }

  @override
  String playTrackTitle(String title) {
    return 'Reproduzir $title';
  }

  @override
  String get playMix => 'Reproduzir mix';

  @override
  String get playMixShuffle => 'Reproduzir mix aleatório';

  @override
  String get mixPreferences => 'Preferências do mix';

  @override
  String mixResetDislikedPrompt(int count) {
    return 'Você marcou $count músicas com «Não tenho interesse». Deseja incluí-las novamente na frequência normal?';
  }

  @override
  String get resetAction => 'Redefinir';

  @override
  String get saveAsPlaylist => 'Salvar como lista';

  @override
  String get holdSongForRecommendations =>
      'Pressione e segure uma música para ajustar suas recomendações.';

  @override
  String get notInterested => 'Não tenho interesse';

  @override
  String get notInterestedSubtitle =>
      'Mostrar menos esta música e renovar o mix';

  @override
  String get collageStyle => 'Estilo da colagem';

  @override
  String get collageMosaic => 'Mosaico';

  @override
  String get collageOrbit => 'Órbita';

  @override
  String get collageCutouts => 'Recortes';

  @override
  String get collageFan => 'Leque';

  @override
  String get monthJanShort => 'jan';

  @override
  String get monthFebShort => 'fev';

  @override
  String get monthMarShort => 'mar';

  @override
  String get monthAprShort => 'abr';

  @override
  String get monthMayShort => 'mai';

  @override
  String get monthJunShort => 'jun';

  @override
  String get monthJulShort => 'jul';

  @override
  String get monthAugShort => 'ago';

  @override
  String get monthSepShort => 'set';

  @override
  String get monthOctShort => 'out';

  @override
  String get monthNovShort => 'nov';

  @override
  String get monthDecShort => 'dez';

  @override
  String get joinAnd => ' e ';

  @override
  String get syncedLyrics => 'Letras sincronizadas';

  @override
  String get lyricPreviewLine1 => 'A cidade soa';

  @override
  String get lyricPreviewLine2 => 'E eu sigo o compasso';

  @override
  String get lyricStyleOriginal => 'Original RP';

  @override
  String get lyricStyleKaraoke => 'Karaokê';

  @override
  String get lyricStyleSoftFocus => 'Foco suave';

  @override
  String get lyricStylePulse => 'Pulso';

  @override
  String get unlockLyrics => 'Desbloquear letra';

  @override
  String get lockLyrics => 'Bloquear letra';

  @override
  String get followSong => 'Seguir música';

  @override
  String get openStage => 'Abrir palco';

  @override
  String get importLrcOrTxt => 'Importar LRC ou TXT';

  @override
  String get exitStage => 'Sair do palco';

  @override
  String get tapBackdropToHideControls =>
      'Toque no fundo para ocultar controles';

  @override
  String get lyricsReadFailed => 'Não foi possível ler a letra salva.';

  @override
  String get lyricsFileTooLargeOrUnreadable =>
      'O arquivo passa de 256 KB ou não pôde ser lido.';

  @override
  String get lyricsFileTooLarge => 'O arquivo passa de 256 KB.';

  @override
  String get lyricsFileEmpty => 'O arquivo está vazio.';

  @override
  String get lyricsImportFailed => 'Não foi possível importar a letra.';

  @override
  String get importLyricsPrompt => 'Importe uma letra em formato LRC ou TXT.';

  @override
  String get searchingLyrics => 'Buscando letra…';

  @override
  String get noLyricsAvailable => 'Nenhuma letra disponível.';

  @override
  String get importLyrics => 'Importar letra';

  @override
  String get lyricsNoSyncTimes =>
      'Esta cópia não inclui tempos de sincronização.';

  @override
  String get mixVolume => 'Volume';

  @override
  String get mixEqualizer => 'Equalizador';

  @override
  String get mixEffects => 'Efeitos';

  @override
  String get mixPosition => 'Posição';

  @override
  String get mixCustom => 'Personalizado';

  @override
  String get mixFade => 'Crossfade';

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
  String get mixVolLateIn => 'Entrada tardia';

  @override
  String get mixVolQuickOut => 'Saída rápida';

  @override
  String get mixEqFlat => 'Plano';

  @override
  String get mixEqReduceBass => 'Reduzir graves';

  @override
  String get mixEqBoostMids => 'Realçar médios';

  @override
  String get mixEqSoftenTreble => 'Suavizar agudos';

  @override
  String get mixFxNone => 'Sem efeito';

  @override
  String get mixFxSoftLowPass => 'Passa-baixa suave';

  @override
  String get mixFxStrongLowPass => 'Passa-baixa intenso';

  @override
  String get mixFxSoftHighPass => 'Passa-alta suave';

  @override
  String get mixFxStrongHighPass => 'Passa-alta intenso';

  @override
  String get mixPreviewInterrupted => 'A pré-escuta foi interrompida.';

  @override
  String get mixTransitionPlayFailed =>
      'Não foi possível reproduzir esta transição.';

  @override
  String get mixReadingAudio => 'Lendo áudio…';

  @override
  String get mixWaveUnavailable => 'Onda indisponível';

  @override
  String get mixEntry => 'Entrada';

  @override
  String get mixExit => 'Saída';

  @override
  String mixStep(String lane, int step) {
    return '$lane · Passo $step';
  }

  @override
  String get mixSilence => 'Silêncio';

  @override
  String get mixCrossfadeStart => 'Início da transição';

  @override
  String get mixStopPreview => 'Parar prévia';

  @override
  String get mixLoopPreview => 'Ouvir em loop';

  @override
  String get mixSave => 'Salvar mix';

  @override
  String get mixPrevTransition => 'Transição anterior';

  @override
  String get mixNextTransition => 'Próxima transição';

  @override
  String mixTransitionCounter(int current, int total) {
    return 'Transição $current de $total';
  }

  @override
  String get mixNeedsDurations =>
      'A duração de ambas as músicas é necessária para editar esta transição.';

  @override
  String mixBarsCount(int count) {
    return '$count comp.';
  }

  @override
  String mixDurationSeconds(int seconds) {
    return 'Duração · $seconds s';
  }

  @override
  String get mixFullTransition => 'Transição completa';

  @override
  String get mixVolPresetsBoth => 'Predefinições de volume · ambas as faixas';

  @override
  String get mixVolBySteps => 'Volume por passos';

  @override
  String get mixLinear => 'Linear';

  @override
  String get mixEqualPower => 'Potência constante';

  @override
  String get mixInCurve => 'Curva de entrada';

  @override
  String get mixOutCurve => 'Curva de saída';

  @override
  String get mixEqPresets => 'Predefinições de equalizador';

  @override
  String get mixMids => 'Médios';

  @override
  String get mixEffectsPresets => 'Predefinições de efeitos';

  @override
  String get mixNoFilter => 'Sem filtro';

  @override
  String mixLowPassPercent(int percent) {
    return 'Passa-baixa · $percent%';
  }

  @override
  String mixHighPassPercent(int percent) {
    return 'Passa-alta · $percent%';
  }

  @override
  String get mixUseAuto => 'Usar automático';

  @override
  String get mixMajor => 'maior';

  @override
  String get mixMinor => 'menor';

  @override
  String get noteC => 'Dó';

  @override
  String get noteCSharp => 'Dó♯';

  @override
  String get noteD => 'Ré';

  @override
  String get noteEFlat => 'Mi♭';

  @override
  String get noteE => 'Mi';

  @override
  String get noteF => 'Fá';

  @override
  String get noteFSharp => 'Fá♯';

  @override
  String get noteG => 'Sol';

  @override
  String get noteAFlat => 'Lá♭';

  @override
  String get noteA => 'Lá';

  @override
  String get noteBFlat => 'Si♭';

  @override
  String get noteB => 'Si';

  @override
  String get searchInSettings => 'Buscar nos ajustes';

  @override
  String get clearSearch => 'Limpar busca';

  @override
  String get noSettingsFound => 'Nenhum ajuste encontrado';

  @override
  String get preferencesSection => 'Preferências';

  @override
  String get appearance => 'Aparência';

  @override
  String get appearanceSubtitle =>
      'Temas, modo escuro e visualização de listas';

  @override
  String get playback => 'Reprodução';

  @override
  String get playbackSubtitle => 'Repetição, crossfade e normalização';

  @override
  String get library => 'Biblioteca';

  @override
  String get librarySettingsSubtitle => 'Pasta de música e permissões';

  @override
  String get language => 'Idioma';

  @override
  String get languageSystem => 'Idioma do sistema';

  @override
  String get statsBackup => 'Cópia de estatísticas';

  @override
  String get statsBackupSubtitle =>
      'Salvar ou restaurar seu histórico de escuta';

  @override
  String get supportProjectSection => 'Apoiar o projeto';

  @override
  String get starOnGitHub => 'Dar uma estrela no GitHub';

  @override
  String get starOnGitHubSubtitle =>
      'Gosta do RP Music? Você pode apoiar o projeto com uma estrela.';

  @override
  String get systemSection => 'Sistema';

  @override
  String get backgroundPlayback => 'Reprodução em segundo plano';

  @override
  String get systemControlsSubtitle => 'Controles do sistema';

  @override
  String get homeScreen => 'Tela inicial';

  @override
  String get playbackWidgetSubtitle => 'Widget de reprodução';

  @override
  String get informationSection => 'Informações';

  @override
  String get aboutRpMusic => 'Sobre o RP Music';

  @override
  String get appVersionSubtitle => 'Versão do app';

  @override
  String get versionAndUpdatesSubtitle => 'Versão e atualizações';

  @override
  String get customizationSection => 'Personalização';

  @override
  String get themes => 'Temas';

  @override
  String get liquidGlassBackground => 'Fundo Liquid Glass';

  @override
  String get blurredCover => 'Capa desfocada';

  @override
  String get coverColorsOption => 'Cores da capa';

  @override
  String get playlistViewSetting => 'Visualização de listas';

  @override
  String get playlistViewList => 'Lista';

  @override
  String get playlistViewCards => 'Cartões';

  @override
  String get darkTheme => 'Tema escuro';

  @override
  String get amoledBlack => 'Preto AMOLED';

  @override
  String get amoledBlackSubtitle =>
      'Usa um fundo preto puro com o tema escuro.';

  @override
  String get appColor => 'Cor do app';

  @override
  String get accentOriginal => 'Original';

  @override
  String get accentSlateBlue => 'Azul acinzentado';

  @override
  String get accentSageGreen => 'Verde sálvia';

  @override
  String get accentMauve => 'Malva';

  @override
  String get accentClayRose => 'Rosa argila';

  @override
  String get accentSand => 'Areia';

  @override
  String get coverColorsSetting => 'Cores da capa';

  @override
  String get coverColorsSubtitle =>
      'Adapta a cor do app à música que está tocando.';

  @override
  String get fluidAnimations => 'Animações fluidas';

  @override
  String get fluidAnimationsSubtitle =>
      'Suaviza a navegação e as trocas de música no reprodutor.';

  @override
  String get mixCollageSection => 'Colagem do mix';

  @override
  String get rotateCollageDaily => 'Trocar o estilo todo dia';

  @override
  String get artistImagesSection => 'Imagens de artistas';

  @override
  String get artistPhotos => 'Fotos de artistas';

  @override
  String get artistPhotosSubtitle =>
      'Ao ativar, o nome e uma música são consultados na Deezer; a Wikimedia serve de alternativa por nome. As fotos ficam salvas neste dispositivo.';

  @override
  String get interfaceSize => 'Tamanho da interface';

  @override
  String get resetSizeTooltip => 'Redefinir tamanho';

  @override
  String get appIcon => 'Ícone do app';

  @override
  String currentIcon(String name) {
    return 'Ícone atual: $name';
  }

  @override
  String get appIconChangeFailed => 'Não foi possível alterar o ícone.';

  @override
  String get appIconAuto => 'Automático';

  @override
  String get appIconOriginal => 'Original';

  @override
  String get appIconChristmas => 'Natal';

  @override
  String get appIconMonochrome => 'Monocromático';

  @override
  String get queueSection => 'Fila';

  @override
  String get repeat => 'Repetição';

  @override
  String get repeatSettingOff => 'Desativada';

  @override
  String get repeatSettingAll => 'Toda a fila';

  @override
  String get repeatSettingOne => 'Uma música';

  @override
  String get transitionsSection => 'Transições';

  @override
  String get gaplessPlayback => 'Reprodução sem pausas';

  @override
  String get gaplessSubtitle => 'Aplica-se a transições sem crossfade.';

  @override
  String get localMixer => 'Mixer local';

  @override
  String get localMixerSubtitle =>
      'Alinha a entrada com a batida da faixa anterior quando os ritmos são compatíveis.';

  @override
  String get crossfadeSongs => 'Crossfade entre músicas';

  @override
  String get crossfadeSubtitle =>
      'Mistura as faixas quando avançam automaticamente.';

  @override
  String get manualCrossfade => 'Crossfade ao trocar manualmente';

  @override
  String get manualCrossfadeSubtitle =>
      'Aplica-se ao pular ou escolher outra música enquanto toca.';

  @override
  String durationSecondsLabel(int seconds) {
    return 'Duração: $seconds s';
  }

  @override
  String secondsShortValue(int seconds) {
    return '$seconds s';
  }

  @override
  String get volumeSection => 'Volume';

  @override
  String get replayGainTitle => 'Normalização de volume (ReplayGain)';

  @override
  String get replayGainOff => 'Desativada';

  @override
  String get replayGainTrack => 'Por faixa';

  @override
  String get replayGainAlbum => 'Por álbum';

  @override
  String get systemTraySection => 'Bandeja do sistema';

  @override
  String get closeToTrayTitle => 'Continuar tocando ao fechar a janela';

  @override
  String get closeToTraySubtitle =>
      'Para fechar o RP Music por completo, escolha Sair na bandeja.';

  @override
  String get notificationsSection => 'Notificações';

  @override
  String get playbackControls => 'Controles de reprodução';

  @override
  String get permissionGranted => 'Permissão concedida';

  @override
  String get permissionDisabled => 'Permissão desativada';

  @override
  String get permissionUnchecked => 'Status da permissão não verificado';

  @override
  String get requestPermission => 'Solicitar permissão';

  @override
  String get openNotificationSettings => 'Abrir ajustes de notificações';

  @override
  String get batteryAndDiagnostics => 'Bateria e diagnóstico';

  @override
  String get batteryRestrictions => 'Restrições de bateria';

  @override
  String get batteryRestrictionsSubtitle =>
      'Verifique se o Android limita o app em segundo plano.';

  @override
  String get mediaDiagnostics => 'Diagnóstico de mídia';

  @override
  String get mediaDiagnosticsSubtitle =>
      'Consulte o status do áudio e do serviço.';

  @override
  String get playbackWidgetSection => 'Widget de reprodução';

  @override
  String get homeScreenControls => 'Controles na tela inicial';

  @override
  String get homeScreenControlsSubtitle =>
      'Capa, pausa e troca de música sem abrir o RP Music.';

  @override
  String get addWidget => 'Adicionar widget';

  @override
  String get addWidgetManualHint =>
      'Mantenha pressionada a tela inicial → Widgets → RP Music.';

  @override
  String get allowDeleteTitle => 'Permitir excluir arquivos?';

  @override
  String get allowDeleteDesc =>
      'O Android pedirá que você selecione a mesma pasta de música para conceder permissão de gravação. Você poderá continuar ouvindo se cancelar.';

  @override
  String get storageSection => 'Armazenamento';

  @override
  String get librarySource => 'Origem da biblioteca';

  @override
  String get wholeDevice => 'Todo o dispositivo';

  @override
  String get musicFolder => 'Pasta de música';

  @override
  String get includesSubfolders => 'Inclui as subpastas.';

  @override
  String get androidIndexedAudio =>
      'Áudio indexado pelo Android. Requer permissão de leitura.';

  @override
  String get scanDrivesAudio =>
      'Busca arquivos de áudio nas unidades disponíveis.';

  @override
  String get notSelected => 'Não selecionada';

  @override
  String get scanFiltersSection => 'Filtros de busca';

  @override
  String get minimumDuration => 'Duração mínima';

  @override
  String get noMinimum => 'Sem mínimo';

  @override
  String secondsCount(int seconds) {
    return '$seconds segundos';
  }

  @override
  String get oneMinute => '1 minuto';

  @override
  String get twoMinutes => '2 minutos';

  @override
  String get excludeFolder => 'Excluir pasta';

  @override
  String get excludeFolderSubtitle => 'As subpastas também são excluídas.';

  @override
  String get removeExclusion => 'Remover exclusão';

  @override
  String get filePermissionsSection => 'Permissões de arquivos';

  @override
  String get allowDeletingFiles => 'Permitir excluir arquivos';

  @override
  String get chooseMusicFolderFirst => 'Escolha primeiro uma pasta de música.';

  @override
  String get folderWriteGranted => 'Permissão concedida para esta pasta.';

  @override
  String get permissionCheckFailed => 'Não foi possível verificar a permissão.';

  @override
  String get checkingPermission => 'Verificando permissão…';

  @override
  String get permissionNotGranted => 'Permissão não concedida.';

  @override
  String get aboutGithubLinkFailed =>
      'Não foi possível abrir o link do GitHub.';

  @override
  String aboutVersionBeta(String version) {
    return 'Versão $version · Beta';
  }

  @override
  String get aboutDevelopment => 'Desenvolvimento';

  @override
  String get aboutCreatorDeveloper => 'Criador e desenvolvedor';

  @override
  String get aboutAndroidTester => 'Testador de Android';

  @override
  String get aboutLinks => 'Links';

  @override
  String get aboutSourceCode => 'Código-fonte';

  @override
  String get aboutReportIssue => 'Relatar um problema';

  @override
  String get aboutLicenses => 'Licenças';

  @override
  String get aboutLicenseAndNotices => 'Licença e avisos';

  @override
  String get aboutLicenseSubtitle => 'GPL-3.0-or-later e avisos de terceiros';

  @override
  String get aboutDocuments => 'Documentos';

  @override
  String get aboutRpMusicLicense => 'Licença do RP Music';

  @override
  String get aboutThirdPartyNotices => 'Avisos de terceiros';

  @override
  String get aboutAndroidComponents => 'Componentes do Android';

  @override
  String get aboutWindowsAudio => 'Áudio do Windows';

  @override
  String get aboutLibrariesAndResources => 'Bibliotecas e recursos';

  @override
  String get aboutLicensesByComponent => 'Licenças por componente';

  @override
  String get themeBuiltInSection => 'Incluídos no RP Music';

  @override
  String get themeDownloadedSection => 'Baixados';

  @override
  String get themeImport => 'Importar tema';

  @override
  String get themeRemoveTooltip => 'Remover tema';

  @override
  String get themeCatalogSection => 'Catálogo';

  @override
  String get themeAvailable => 'Temas disponíveis';

  @override
  String get themeRefreshCatalog => 'Atualizar catálogo';

  @override
  String get themeCatalogError => 'Não foi possível abrir o catálogo';

  @override
  String get themeUpdateAvailable => 'Atualização disponível';

  @override
  String get themeInstalled => 'Instalado';

  @override
  String get themeUpdateAction => 'Atualizar tema';

  @override
  String get themeDownloadAction => 'Baixar';

  @override
  String get themeLoadError => 'Não foi possível ler, baixar ou salvar o tema.';

  @override
  String get updateCurrent => 'Atual';

  @override
  String get updateNew => 'Nova';

  @override
  String updateCurrentVersionLabel(String version) {
    return 'Versão atual: $version';
  }

  @override
  String updateNewVersionLabel(String version) {
    return 'Nova versão: $version';
  }

  @override
  String get updateWhatsNew => 'Novidades';

  @override
  String updateDownloadingPercent(int percent) {
    return 'Baixando $percent%';
  }

  @override
  String get updateManualAndroidHint =>
      'Baixe pela página oficial e abra o APK em Arquivos. Não desinstale o app.';

  @override
  String get updateExportAndroidHint =>
      'Você pode cancelar o download. Depois poderá salvar o APK e abri-lo em Arquivos.';

  @override
  String get updateAutoAndroidHint =>
      'O download é feito aqui. O Android pedirá confirmação para instalar.';

  @override
  String get updateWindowsHint =>
      'O ZIP é baixado aqui. Depois extraia e feche a versão anterior pela bandeja.';

  @override
  String get updateLater => 'Mais tarde';

  @override
  String get updateCancelDownload => 'Cancelar download';

  @override
  String get updateDownloadFromWeb => 'Baixar da web';

  @override
  String get updateAction => 'Atualizar';

  @override
  String get updateSaveApk => 'Salvar APK';

  @override
  String get updateInstallAction => 'Instalar atualização';

  @override
  String get updateShowZip => 'Mostrar ZIP baixado';

  @override
  String get updateAvailableTitle => 'Atualização disponível';

  @override
  String get updatesSection => 'Atualizações';

  @override
  String get updateCheckOnStart => 'Verificar ao abrir o app';

  @override
  String get updateCheckOnStartSubtitle => 'Ao iniciar o RP Music do zero.';

  @override
  String get updateIncludePreviews => 'Incluir versões de teste';

  @override
  String get updateChecking => 'Verificando…';

  @override
  String get updateCheckNow => 'Verificar atualizações';

  @override
  String get updateViewAction => 'Ver atualização';

  @override
  String get diagnosticsConsulting => 'Verificando…';

  @override
  String get diagnosticsUnavailable => 'Indisponível';

  @override
  String get diagnosticsActive => 'ativa';

  @override
  String get diagnosticsPaused => 'pausada';

  @override
  String get diagnosticsNoneRecorded => 'nenhum registrado';

  @override
  String diagnosticsHeader(String version) {
    return 'RP Music $version · diagnóstico de mídia';
  }

  @override
  String diagnosticsPlaybackState(String state) {
    return 'Reprodução: $state';
  }

  @override
  String diagnosticsAudioLine(String state, int seconds, int queue, int index) {
    return 'Áudio: $state; posição: ${seconds}s; fila: $queue; índice: $index';
  }

  @override
  String diagnosticsLastSystemError(String error) {
    return 'Último erro do serviço: $error';
  }

  @override
  String diagnosticsLastPlaybackError(String error) {
    return 'Último erro de áudio: $error';
  }

  @override
  String get diagnosticsRecentEvents => 'Eventos recentes (sessão atual):';

  @override
  String get diagnosticsOperationFailed =>
      'Não foi possível concluir a operação.';

  @override
  String get diagnosticsCopyText => 'Copiar texto';

  @override
  String get diagnosticsTextCopied => 'Texto copiado.';

  @override
  String get diagnosticsExportLog => 'Exportar log';

  @override
  String get diagnosticsExportCancelled => 'Exportação cancelada.';

  @override
  String get diagnosticsLogExported => 'Log exportado.';

  @override
  String get diagnosticsImportLog => 'Importar log';

  @override
  String get diagnosticsImportCancelled => 'Importação cancelada.';

  @override
  String get diagnosticsLogTooLarge => 'O log ultrapassa 256 KB.';

  @override
  String get diagnosticsLogImported =>
      'Log importado para leitura. Não é executado nem enviado a nenhum servidor.';

  @override
  String get mediaToolsCreateEdit => 'Criar um edit';

  @override
  String get mediaToolsQueryFailed =>
      'Não foi possível consultar os complementos.';

  @override
  String get mediaToolsWindowsPending =>
      'O editor para Windows está pendente. O RP Music mantém a reprodução normal.';

  @override
  String get mediaToolsInstallHint =>
      'Instale o complemento RP Edits para criar vídeos. É instalado separadamente e não altera suas músicas.';

  @override
  String get mediaToolsEditCopy => 'Editar uma cópia desta música';

  @override
  String get mediaToolsOpenFailed =>
      'Não foi possível abrir o editor. Verifique a instalação e tente novamente.';

  @override
  String get themeModeTitle => 'Modo de tema';

  @override
  String get themeModeSystem => 'Seguir o sistema';

  @override
  String get themeModeLight => 'Tema claro';

  @override
  String get hapticFeedback => 'Resposta tátil';

  @override
  String get hapticFeedbackSubtitle =>
      'Vibração suave ao arrastar a barra de navegação ou tocar nos controles principais.';

  @override
  String get enabledLabel => 'Ativado';

  @override
  String get disabledLabel => 'Desativado';

  @override
  String get skipSilenceTitle => 'Pular silêncios';

  @override
  String get skipSilenceSubtitle =>
      'Avança trechos longos em silêncio durante a reprodução.';

  @override
  String get audioFocusSection => 'Fones e interrupções';

  @override
  String get pauseOnDisconnectTitle => 'Pausar ao desconectar fones';

  @override
  String get pauseOnDisconnectSubtitle =>
      'Pausa automaticamente a música se desconectar fones ou Bluetooth.';

  @override
  String get audioInterruptionsTitle => 'Ao receber interrupções';

  @override
  String get audioInterruptionPause => 'Pausar e retomar';

  @override
  String get audioInterruptionDuck => 'Reduzir volume';

  @override
  String get audioInterruptionIgnore => 'Ignorar';

  @override
  String get lyricFontSizeTitle => 'Tamanho da letra';

  @override
  String get lyricFontSizeCompact => 'Compacto';

  @override
  String get lyricFontSizeNormal => 'Normal';

  @override
  String get lyricFontSizeLarge => 'Grande';

  @override
  String get keepScreenOnLyricsTitle => 'Manter tela ligada';

  @override
  String get keepScreenOnLyricsSubtitle =>
      'Evita que a tela desligue enquanto você vê as letras.';

  @override
  String get cacheAndMaintenanceSection => 'Cache e manutenção';

  @override
  String get storageCacheTitle => 'Cache armazenado';

  @override
  String get storageCacheCalculating => 'Calculando tamanho…';

  @override
  String storageCacheBreakdown(
    String thumbnails,
    String portraits,
    String lyrics,
  ) {
    return 'Miniaturas: $thumbnails · Retratos: $portraits · Letras: $lyrics';
  }

  @override
  String get clearCacheAction => 'Limpar cache visual';

  @override
  String get clearCacheConfirmTitle => 'Limpar cache visual?';

  @override
  String get clearCacheConfirmBody =>
      'Remove miniaturas de capas e retratos em cache para liberar espaço. Suas playlists, favoritos, letras e estatísticas são mantidos.';

  @override
  String get cacheClearedMessage => 'Cache visual limpo.';

  @override
  String get rescanMetadataTitle => 'Reescanear metadados';

  @override
  String get rescanMetadataSubtitle =>
      'Relê título, artista, álbum e capas da sua biblioteca.';

  @override
  String get rescanMetadataDone => 'Metadados atualizados.';

  @override
  String get backupSectionSubtitle =>
      'Estatísticas, playlists locais e favoritos';

  @override
  String get playlistsBackupSection => 'Playlists e favoritos';

  @override
  String get exportPlaylistsTitle => 'Exportar playlists e favoritos';

  @override
  String get exportPlaylistsSubtitle =>
      'Salva suas playlists manuais e favoritos em um arquivo JSON.';

  @override
  String get restorePlaylistsTitle => 'Restaurar playlists e favoritos';

  @override
  String get restorePlaylistsSubtitle =>
      'Importa e mescla um backup anterior em JSON.';

  @override
  String get restorePlaylistsConfirm =>
      'Os favoritos serão adicionados e as playlists manuais do arquivo serão atualizadas. Suas outras playlists locais serão mantidas.';

  @override
  String get playlistsBackupSaved => 'Backup das playlists salvo.';

  @override
  String playlistsBackupRestored(int playlists, int favorites) {
    return 'Restauradas $playlists playlists e $favorites favoritos.';
  }
}
