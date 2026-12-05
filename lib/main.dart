import 'playback/listening_stats.dart';

import 'dart:io';
import 'dart:async';

import 'package:audio_service/audio_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

import 'app/library_controller.dart';
import 'app/app_icon.dart';
import 'app/license_documents.dart';
import 'app/music_app.dart';
import 'data/local_store.dart';
import 'data/music_files.dart';
import 'playback/music_handler.dart';
import 'playback/playback_config.dart';
import 'platform/android_notifications.dart';
import 'platform/desktop_lifecycle.dart';
import 'updates/update_controller.dart';
import 'lyrics/lyrics_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Bound decoded images separately from the compressed artwork cache.
  PaintingBinding.instance.imageCache.maximumSizeBytes =
      (Platform.isAndroid ? 48 : 64) * 1024 * 1024;
  registerResourceLicenses();
  try {
    final directory = await getApplicationSupportDirectory();
    final controller = LibraryController(
      LocalStore(Directory('${directory.path}/v2')),
      MusicFiles(),
      navigationStore: LocalStore(
        Directory('${directory.path}/v2'),
        baseName: 'navigation',
      ),
      applyNativeAppIcon: Platform.isAndroid || Platform.isWindows
          ? setNativeAppIcon
          : null,
    );
    final stats = ListeningStats(
      LocalStore(
        Directory('${directory.path}/v2'),
        baseName: 'listening_stats',
      ),
    );
    await stats.load();
    final playbackReady = Completer<void>();
    late final MusicHandler handler;
    handler = Platform.isAndroid
        ? await AudioService.init(
            builder: () => MusicHandler(
              listeningStats: stats,
              replayGainLoader: controller.files.replayGain,
              artworkLoader: controller.files.notificationArtwork,
              onEmptyPlay: () async {
                await playbackReady.future;
                if (handler.index < 0 && controller.tracks.isNotEmpty) {
                  await handler.select(
                    controller.ordered(controller.tracks),
                    0,
                    autoplay: false,
                  );
                }
              },
              sessionStore: LocalStore(
                Directory('${directory.path}/v2'),
                baseName: 'session',
              ),
            ),
            config: playbackServiceConfig,
          )
        : MusicHandler(
            listeningStats: stats,
            replayGainLoader: controller.files.replayGain,
            sessionStore: LocalStore(
              Directory('${directory.path}/v2'),
              baseName: 'session',
            ),
          );
    if (Platform.isAndroid) {
      handler.observeSystemErrors(AudioService.asyncError);
    }
    await handler.configureSession();
    await handler.loadPlaybackSettings();
    final notifications = Platform.isAndroid ? AndroidNotifications() : null;
    final updates = UpdateController(
      LocalStore(Directory('${directory.path}/v2'), baseName: 'updates'),
    );
    await controller.initialize();
    await controller.syncAppIcon();
    runApp(
      MusicApp(
        library: controller,
        audio: handler,
        notifications: notifications,
        updates: updates,
      ),
    );
    unawaited(notifications?.refresh());
    unawaited(updates.initialize());
    for (final name in [
      'extensions.json',
      'extensions.backup.json',
      'extensions.pending.json',
    ]) {
      final oldRegistry = File('${directory.path}/v3/$name');
      try {
        if (await oldRegistry.exists()) await oldRegistry.delete();
      } on FileSystemException {
        // Playback remains available and cleanup is retried on the next launch.
      }
    }
    final lyrics = LyricsController(directory, controller.files);
    await lyrics.purgeOnlineCache();
    controller.lyrics = lyrics..follow(handler);
    unawaited(controller.themes.initialize().catchError((Object _) {}));
    await handler.setAppVolume(controller.volume);
    if (Platform.isWindows) {
      await DesktopLifecycle(
        NativeDesktopWindow(),
        controller,
        handler,
      ).initialize();
    }
    await handler.restoreSession(controller.tracks);
    playbackReady.complete();
    unawaited(controller.warmLibraryThumbnails());
    if (Platform.isAndroid &&
        WidgetsBinding.instance.lifecycleState != AppLifecycleState.resumed) {
      // A widget or the media service can start the engine before an Activity
      // attaches the library channel. Scan when the player first has a UI.
      late final AppLifecycleListener listener;
      listener = AppLifecycleListener(
        onResume: () {
          listener.dispose();
          unawaited(controller.refreshOnStartup());
        },
      );
    } else {
      unawaited(controller.refreshOnStartup());
    }
    if (Platform.isAndroid) {
      try {
        await const MethodChannel('rp_music/system')
            .invokeMethod<void>('connectWidget');
      } on PlatformException catch (_) {
        /* A launcher can still connect directly to the media service. */
      } on MissingPluginException catch (_) {
        /* Headless startup has no activity channel. */
      }
    }
  } catch (_) {
    runApp(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text(
                'No se pudo iniciar RP Music. Cierra la aplicación y vuelve a intentarlo.',
              ),
            ),
          ),
        ),
      ),
    );
  }
}
