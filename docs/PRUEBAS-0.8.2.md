# Verificación de RP Music 0.8.2+64

## Análisis estático

- `flutter analyze --no-pub`: **0 problemas** (`No issues found!`) en `lib/` y `test/`.

## Localización

- `flutter gen-l10n`: salida limpia (código `0`) y `lib/l10n/untranslated.json` vacío (`{}`) en los 8 idiomas.

## Suite de regresión automatizada (18 archivos · Android / lógica compartida)

Ejecutada en entorno local con la versión `0.8.2+64`:

```powershell
flutter test --no-pub --dart-define=RP_MUSIC_THEME_CATALOG= `
  test/settings_expansion_test.dart `
  test/expanded_player_redesign_test.dart `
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

Resultado: **110 de 110 pruebas aprobadas** (incluyendo 7 pruebas nuevas en `test/settings_expansion_test.dart` y las pruebas de rediseño y memoria de Letras en `test/lyrics_view_test.dart`).

Cobertura específica de la versión `0.8.2`:
1. Persistencia y retrocompatibilidad de `AppThemeMode`, `hapticsEnabled`, `keepScreenOnLyrics` y `lyricFontSize`.
2. Control de respuesta háptica en `SlideNavigation`, invocación del canal `rp_music/system` (`keepScreenOn`) en Android y escalado tipográfico de `LyricPhrase`.
3. Persistencia y comportamiento de `skipSilence`, `pauseOnDisconnect` (`handleBecomingNoisy`) y modos de interrupción de foco de audio (`pause`, `duck`, `ignore`) en `MusicHandler`.
4. Medición real en disco de `CacheUsage`, limpieza selectiva con `clearVisualCaches()` (conservando letras) y exportación/restauración JSON de listas manuales y favoritos con validación de esquema.
5. Navegación y visibilidad en interfaz de los nuevos bloques en `Ajustes` (`Apariencia`, `Reproducción`, `Biblioteca` y `Copia de estadísticas`).

## Paquetes, firma y verificación pendiente en dispositivo físico

- Ambos APK (`RP-Music-0.8.2-android.apk` y `RP-Music-0.8.2-android-arm64.apk`) se firman con el flujo de transición de `tools/release/build-android-signed.ps1` y se validan en ABI, versión (`versionCode='64'`, `versionName='0.8.2'`), ausencia de `REQUEST_INSTALL_PACKAGES`, archivos legales y `NOTICES.Z`.
- El archivo `RP-Music-0.8.2-source.zip` se empaqueta directamente desde el commit publicado junto con `sources/rp-mixer-crates.tar.gz`.
- **Pendiente de comprobar en dispositivo físico Android:**
  - `FLAG_KEEP_SCREEN_ON` real al abrir y cerrar Letras con el interruptor activo.
  - Comportamiento real de `skipSilence`, pausa al desconectar auriculares o Bluetooth (`AUDIO_BECOMING_NOISY`) y atenuación/pausa/ignorado ante llamadas o notificaciones de otras apps.
  - Medición en disco real tras `Limpiar caché visual`, `Reescanear metadatos` y flujo de selector de archivos Android para exportar/restaurar listas y favoritos en JSON.
