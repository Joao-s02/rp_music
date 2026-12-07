# Verificación de RP Music 0.8.0+62

## Análisis estático y generación de idiomas

- `flutter gen-l10n`: **0 claves sin traducir** en los 8 idiomas (`lib/l10n/untranslated.json` en `{}`).
- `flutter analyze`: **0 problemas** en `lib/` y `test/`.

## Suite de regresión automatizada (Android / lógica compartida)

Ejecutada en entorno local tras los últimos cambios de código con:

```powershell
flutter test --no-pub --dart-define=RP_MUSIC_THEME_CATALOG= `
  test/next_version_improvements_test.dart `
  test/library_navigation_test.dart `
  test/daily_mix_test.dart `
  test/glass_search_test.dart `
  test/glass_player_test.dart `
  test/player_equalizer_test.dart `
  test/lyrics_view_test.dart `
  test/lyrics_player_0312_test.dart `
  test/editable_queue_test.dart `
  test/performance_cache_test.dart `
  test/library_recovery_test.dart `
  test/release_072_test.dart `
  test/release_0311_test.dart `
  test/listening_stats_test.dart `
  test/core_test.dart `
  test/update_070_test.dart
```

Resultado: **88 de 88 pruebas aprobadas**.

Cobertura añadida en `test/next_version_improvements_test.dart` (6 pruebas):
1. Reproductor expandido del tema original alineado con Liquid Glass (formato bajo progreso, acciones inferiores solo icono, sin botón de regresar en `AppBar` y botón compacto de tres puntos directamente encima de Favorito con Volumen e Ir al álbum).
2. Barra de navegación de 3 pestañas y acceso a `StatisticsView` / `RP Rewind` dentro de **Ajustes → Perfil**.
3. Buscador en Liquid Glass con `extendBody: true` y barra flotante sobre `NavigationBar` sin franja opaca negra.
4. Resultados de artistas en el buscador mostrando `ArtistPhoto` cuando están activadas las fotos de artistas y el icono de respaldo cuando están desactivadas.
5. Regreso al buscador conservando la consulta al cerrar un álbum, un artista o una lista abiertos desde los resultados.
6. Carga de los 8 locales (`es`, `en`, `pt`, `fr`, `de`, `it`, `ru`, `ja`), cambio de idioma en caliente, respaldo automático a inglés para locales no soportados y persistencia de `languageCode`.

*(Nota: la suite completa de la carpeta `test/` incluyó 177 aprobadas, 1 omitida y 20 fallos previos en archivos históricos de hitos anteriores por deriva heredada, p. ej. referencias a `PulseSurface` o mocks de canal nativo en pruebas antiguas.)*

## Paquetes, firma y verificación pendiente en dispositivo físico

- Ambos APK (`RP-Music-0.8.0-android.apk` y `RP-Music-0.8.0-android-arm64.apk`) se firman con el flujo de transición de `tools/release/build-android-signed.ps1` y se validan en ABI, versión (`versionCode='62'`, `versionName='0.8.0'`), ausencia de `REQUEST_INSTALL_PACKAGES`, archivos legales y `NOTICES.Z`.
- El archivo `RP-Music-0.8.0-source.zip` se empaqueta directamente desde el commit publicado junto con `sources/rp-mixer-crates.tar.gz`.
- **Pendiente de comprobar en dispositivo físico Android:** espaciado visual del reproductor unificado (original y Liquid Glass), blur/fondo del buscador Liquid Glass con teclado abierto y cerrado, carga real en dispositivo de retratos de artistas dentro del buscador y revisión visual de textos en los 8 idiomas en pantallas compactas.
