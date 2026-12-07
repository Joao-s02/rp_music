import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../themes/theme_library.dart';

const musicAccentOptions = {
  0: 'Original',
  0xff7898ac: 'Azul grisáceo',
  0xff839781: 'Verde salvia',
  0xff9b8eaa: 'Malva',
  0xffb28a81: 'Rosa arcilla',
  0xffac986f: 'Arena',
};

Map<int, String> localizedAccentOptions(AppLocalizations l10n) => {
  0: l10n.accentOriginal,
  0xff7898ac: l10n.accentSlateBlue,
  0xff839781: l10n.accentSageGreen,
  0xff9b8eaa: l10n.accentMauve,
  0xffb28a81: l10n.accentClayRose,
  0xffac986f: l10n.accentSand,
};

Future<List<Color>> artworkPalette(Uint8List bytes) async {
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
      if (data == null) return [];
      final buckets = <int, List<int>>{};
      for (var i = 0; i < data.lengthInBytes; i += 4) {
        if (data.getUint8(i + 3) < 128) continue;
        final r = data.getUint8(i);
        final g = data.getUint8(i + 1);
        final b = data.getUint8(i + 2);
        final key = (r >> 5) << 6 | (g >> 5) << 3 | (b >> 5);
        final bucket = buckets.putIfAbsent(key, () => [0, 0, 0, 0]);
        bucket[0]++;
        bucket[1] += r;
        bucket[2] += g;
        bucket[3] += b;
      }
      final ranked = buckets.values.toList()
        ..sort((a, b) => b[0].compareTo(a[0]));
      return [
        for (final group in ranked.take(3))
          Color.fromARGB(
            255,
            group[1] ~/ group[0],
            group[2] ~/ group[0],
            group[3] ~/ group[0],
          ),
      ];
    } finally {
      frame.image.dispose();
    }
  } finally {
    codec.dispose();
  }
}

Future<Color?> artworkAccent(Uint8List bytes) async =>
    (await artworkPalette(bytes)).firstOrNull;

ThemeData musicTheme(
  Brightness brightness,
  int? accent, {
  MusicAppearance? appearance,
  bool amoled = false,
  bool fromArtwork = false,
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
    final raw = Color(accent);
    final surface = appearance?.isGlass == true
        ? (dark ? Colors.black : Colors.white)
        : colors.surface;
    final l = raw.computeLuminance() + .05,
        bg = surface.computeLuminance() + .05;
    final contrast = l > bg ? l / bg : bg / l;
    final primary = fromArtwork && contrast >= 3 ? raw : seeded.primary;
    colors = colors.copyWith(
      primary: primary,
      onPrimary: primary.computeLuminance() > .179
          ? Colors.black
          : Colors.white,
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
      surfaceContainerHigh: dark
          ? const Color(0xff29292e)
          : const Color(0xfff1f1f5),
      surfaceContainerHighest: dark
          ? const Color(0xff35353a)
          : const Color(0xffe6e6eb),
      outlineVariant: dark ? const Color(0xff45454c) : const Color(0xffcdcdd3),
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
    bottomSheetTheme: glass
        ? BottomSheetThemeData(
            backgroundColor: dark
                ? const Color(0xff202024)
                : const Color(0xfffafafa),
            showDragHandle: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
            ),
          )
        : BottomSheetThemeData(
            backgroundColor: colors.surfaceContainerLow,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            showDragHandle: true,
            dragHandleSize: const Size(36, 4),
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
            ),
          ),
    dialogTheme: glass
        ? DialogThemeData(
            backgroundColor: dark
                ? const Color(0xff202024)
                : const Color(0xfffafafa),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(28),
            ),
          )
        : null,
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
        : AppBarThemeData(
            backgroundColor: colors.surface,
            foregroundColor: colors.onSurface,
            elevation: 0,
            scrolledUnderElevation: 0,
            centerTitle: false,
            iconTheme: IconThemeData(size: 23, color: colors.onSurface),
            titleTextStyle: base.textTheme.titleLarge?.copyWith(
              fontFamily: 'Plus Jakarta Sans',
              fontSize: 21,
              fontWeight: FontWeight.w700,
              letterSpacing: -.45,
              color: colors.onSurface,
            ),
          ),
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
    iconTheme: base.iconTheme.copyWith(size: glass ? 24 : 23),
    listTileTheme: ListTileThemeData(
      horizontalTitleGap: glass ? null : 14,
      minLeadingWidth: glass ? null : 28,
      minVerticalPadding: glass ? null : 6,
      titleAlignment: ListTileTitleAlignment.center,
    ),
    textTheme: base.textTheme.copyWith(
      titleMedium: base.textTheme.titleMedium?.copyWith(
        fontWeight: glass ? null : FontWeight.w600,
        letterSpacing: glass ? null : -.2,
      ),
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
