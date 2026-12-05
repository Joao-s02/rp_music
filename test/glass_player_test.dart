import 'package:flutter/services.dart';
import 'package:rp_music/app/music_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rp_music/app/library_controller.dart';
import 'package:rp_music/app/music_app.dart';
import 'package:rp_music/data/music_files.dart';
import 'package:rp_music/domain/track.dart';
import 'package:rp_music/playback/music_handler.dart';
import 'package:rp_music/themes/theme_library.dart';

import 'playback_and_ui_test.dart' show FakePlayer, MemoryStore;

void main() {
  testWidgets('Liquid Glass muestra el formato y mueve volumen al menú', (
    tester,
  ) async {
    const route = MethodChannel('rp_music/audio_output/route');
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(route, (_) async => null);
    addTearDown(() => messenger.setMockMethodCallHandler(route, null));
    final library = LibraryController(MemoryStore(), MusicFiles())
      ..loading = false;
    library.themes.active = MusicAppearance.glass;
    final audio = MusicHandler(player: FakePlayer());
    await audio.select([
      const Track(id: '/a.flac', title: 'Tema', folder: '.'),
    ], 0);
    await tester.pumpWidget(
      MaterialApp(
        theme: musicTheme(
          Brightness.dark,
          null,
          appearance: MusicAppearance.glass,
        ),
        home: Scaffold(
          body: PlayerPanel(audio: audio, library: library),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tema').first);
    await tester.pumpAndSettle();
    expect(find.text('FLAC'), findsOneWidget);
    expect(find.byTooltip('Salida de audio'), findsOneWidget);
    expect(find.byTooltip('Volumen'), findsNothing);
    await tester.tap(find.byTooltip('Opciones del reproductor'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Volumen'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Silenciar').hitTestable(), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.runAsync(audio.close);
    library.dispose();
  });
}
