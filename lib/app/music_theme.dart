import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../themes/theme_library.dart';

const musicAccentOptions = {
  0: 'Original',
  0xff7898ac: 'Azul grisáceo',
  0xff839781: 'Verde salvia',
  0xff9b8eaa: 'Malva',
  0xffb28a81: 'Rosa arcilla',
  0xffac986f: 'Arena',
};

Future<Color?> artworkAccent(Uint8List bytes) async {
  final codec = await ui.instantiateImageCodec(
    bytes,
    targetWidth: 32,
    targetHeight: 32,
  );
  try {
    final frame = await codec.getNextFrame();
    try {
      final data = await frame.image.toByteData(
        format: ui.ImageByteFormat.rawStraightRgba,
      );
      if (data == null) return null;
      final counts = <int, double>{};
      for (var i = 0; i < data.lengthInBytes; i += 4) {
        if (data.getUint8(i + 3) < 160) continue;
        final red = data.getUint8(i) >> 5;
        final green = data.getUint8(i + 1) >> 5;
        final blue = data.getUint8(i + 2) >> 5;
        final color = Color.fromARGB(
          255,
          red * 32 + 16,
          green * 32 + 16,
          blue * 32 + 16,
        );
        final hsl = HSLColor.fromColor(color);
        if (hsl.saturation < .16 ||
            hsl.lightness < .16 ||
            hsl.lightness > .88) {
          continue;
        }
        final key = color.toARGB32();
        counts.update(
          key,
          (score) => score + hsl.saturation,
          ifAbsent: () => hsl.saturation,
        );
      }
      if (counts.isEmpty) return null;
      final color = Color(
        counts.entries.reduce((a, b) => a.value >= b.value ? a : b).key,
      );
      return HSLColor.fromColor(color)
          .withSaturation(.36)
          .withLightness(.53)
          .toColor();
    } finally {
      frame.image.dispose();
    }
  } finally {
    codec.dispose();
  }
}

ThemeData musicTheme(
  Brightness brightness,
  int? accent, {
  MusicAppearance? appearance,
  bool amoled = false,
}) {
  final dark = brightness == Brightness.dark;
  final pureBlack = dark && amoled;
  var colors = ColorScheme.fromSeed(
    seedColor: Color(accent ?? appearance?.accent ?? 0xff47efe0),
    brightness: brightness,
  );
  final seeded = colors;
  if (dark && appearance == null) {
    colors = colors.copyWith(
      primary: const Color(0xff47efe0),
      onPrimary: const Color(0xff003733),
      secondary: const Color(0xffd0bcff),
      surface: const Color(0xff10131a),
      surfaceContainerLowest: const Color(0xff0b0e15),
      surfaceContainerLow: const Color(0xff191b23),
      surfaceContainer: const Color(0xff1d1f27),
      surfaceContainerHigh: const Color(0xff272a32),
      surfaceContainerHighest: const Color(0xff32353d),
      onSurface: const Color(0xffe1e2ec),
      onSurfaceVariant: const Color(0xffbacac7),
      outlineVariant: const Color(0xff3b4a47),
    );
  }
  final palette = appearance?.colors ?? const <String, Color>{};
  colors = colors.copyWith(
    primary: palette['primary'],
    onPrimary: palette['onPrimary'],
    secondary: palette['secondary'],
    onSecondary: palette['onSecondary'],
    surface: palette['surface'],
    onSurface: palette['onSurface'],
    onSurfaceVariant: palette['onSurfaceVariant'],
    outline: palette['outline'],
    surfaceContainer: palette['surfaceContainer'],
    surfaceContainerLow: palette['surfaceContainerLow'],
    surfaceContainerLowest: palette['surfaceContainerLowest'],
  );
  if (accent != null) {
    colors = colors.copyWith(
      primary: seeded.primary,
      onPrimary: seeded.onPrimary,
      secondary: seeded.secondary,
      onSecondary: seeded.onSecondary,
    );
  }
  final glass = appearance?.isGlass == true;
  if (glass) {
    colors = colors.copyWith(
      surface: dark ? Colors.black : const Color(0xfffafafa),
      primary: accent == null
          ? (dark ? const Color(0xff409cff) : const Color(0xff0066cd))
          : colors.primary,
      surfaceContainerLow: colors.surface.withValues(alpha: .66),
      surfaceContainer: colors.surface.withValues(alpha: .74),
      surfaceContainerLowest: colors.surface.withValues(alpha: .83),
    );
  }
  if (pureBlack) {
    colors = colors.copyWith(
      surface: Colors.black,
      surfaceDim: Colors.black,
      surfaceContainerLowest: Colors.black,
      surfaceContainerLow: const Color(0xff101114),
      surfaceContainer: const Color(0xff17191e),
      surfaceContainerHigh: const Color(0xff22252b),
      surfaceContainerHighest: const Color(0xff2c3037),
    );
  }
  final base = ThemeData(
    colorScheme: colors,
    fontFamily: 'Inter',
    useMaterial3: true,
  );
  return base.copyWith(
    extensions: [?appearance],
    appBarTheme: glass
        ? AppBarThemeData(
            backgroundColor: colors.surface,
            foregroundColor: colors.onSurface,
            elevation: 0,
            scrolledUnderElevation: 0,
            centerTitle: false,
            titleSpacing: 4,
            iconTheme: IconThemeData(color: colors.primary, size: 23),
            titleTextStyle: base.textTheme.titleLarge?.copyWith(
              color: colors.onSurface,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          )
        : null,
    actionIconTheme: glass
        ? ActionIconThemeData(
            backButtonIconBuilder: (_) =>
                const Icon(Icons.arrow_back_ios_new_rounded),
          )
        : null,
    scaffoldBackgroundColor:
        !pureBlack && appearance?.images.containsKey('background') == true
        ? Colors.transparent
        : colors.surface,
    listTileTheme: const ListTileThemeData(
      titleAlignment: ListTileTitleAlignment.center,
    ),
    textTheme: base.textTheme.copyWith(
      headlineMedium: base.textTheme.headlineMedium?.copyWith(
        fontFamily: 'Plus Jakarta Sans',
        fontWeight: FontWeight.w700,
        letterSpacing: -0.8,
      ),
      titleLarge: base.textTheme.titleLarge?.copyWith(
        fontFamily: 'Plus Jakarta Sans',
        fontWeight: FontWeight.w700,
      ),
    ),
    cardTheme: CardThemeData(
      color: glass
          ? (dark ? const Color(0xff1c1c1e) : Colors.white)
          : colors.surfaceContainer,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(glass ? 24 : 16),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: colors.surfaceContainerLow,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    ),
    chipTheme: base.chipTheme.copyWith(
      side: BorderSide.none,
      showCheckmark: false,
      backgroundColor: colors.surfaceContainer,
      selectedColor: colors.primary.withValues(alpha: 0.16),
      shape: const StadiumBorder(),
    ),
    navigationRailTheme: NavigationRailThemeData(
      backgroundColor: glass
          ? Colors.transparent
          : colors.surfaceContainerLowest,
      indicatorColor: colors.primary.withValues(alpha: 0.12),
      selectedIconTheme: IconThemeData(color: colors.primary),
      selectedLabelTextStyle: TextStyle(
        color: colors.primary,
        fontFamily: 'Plus Jakarta Sans',
        fontWeight: FontWeight.w700,
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: glass
          ? Colors.transparent
          : colors.surfaceContainerLowest,
      indicatorColor: colors.primary.withValues(alpha: 0.12),
      labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
      labelTextStyle: const WidgetStatePropertyAll(TextStyle(fontSize: 11)),
      height: glass ? 60 : 72,
    ),
    sliderTheme: base.sliderTheme.copyWith(
      trackHeight: 4,
      thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
    ),
  );
}
