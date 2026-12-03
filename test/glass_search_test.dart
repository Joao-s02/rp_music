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
  testWidgets(
    'Liquid Glass conserva la búsqueda sobre la navegación al ocultar el teclado',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 820);
      addTearDown(tester.view.reset);
      final library = LibraryController(MemoryStore(), MusicFiles())
        ..loading = false
        ..root = '/Music'
        ..tracks = [const Track(id: '/uno', title: 'Uno', folder: '.')];
      library.themes.active = MusicAppearance.glass;
      final audio = MusicHandler(player: FakePlayer());
      await tester.pumpWidget(MusicApp(library: library, audio: audio));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Buscar canciones'));
      await tester.pumpAndSettle();
      final field = find.byKey(const ValueKey('library-search-field'));
      await tester.enterText(field, 'Uno');
      tester.view.viewInsets = const FakeViewPadding(bottom: 300);
      await tester.pumpAndSettle();
      tester.view.resetViewInsets();
      await tester.pumpAndSettle();
      expect(tester.widget<TextField>(field).controller!.text, 'Uno');
      expect(
        tester.getBottomLeft(field).dy,
        lessThan(tester.getTopLeft(find.byType(NavigationBar)).dy),
      );
      expect(find.byTooltip('Cerrar búsqueda').hitTestable(), findsOneWidget);
      await tester.tap(field);
      await tester.pump();
      expect(tester.testTextInput.isVisible, isTrue);
      await tester.tap(find.byTooltip('Cerrar búsqueda'));
      await tester.pumpAndSettle();
      expect(field, findsNothing);
      expect(find.byTooltip('Buscar canciones').hitTestable(), findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.runAsync(audio.close);
      library.dispose();
    },
  );
}
