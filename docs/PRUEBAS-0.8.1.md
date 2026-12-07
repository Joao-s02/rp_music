# Verificación de RP Music 0.8.1+63

## Análisis estático

- `flutter analyze --no-pub`: **0 problemas** (`No issues found!`) en `lib/` y `test/`.

## Suite de regresión automatizada (17 archivos · Android / lógica compartida)

Ejecutada en entorno local tras el cambio de versión (`0.8.1+63`) con:

```powershell
flutter test --no-pub --dart-define=RP_MUSIC_THEME_CATALOG= `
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

Resultado: **97 de 97 pruebas aprobadas**.

Cobertura específica del rediseño del reproductor expandido (`test/expanded_player_redesign_test.dart` y `test/next_version_improvements_test.dart`):
1. Renderizado editorial en los cuatro estilos (**Original oscuro**, **Original claro**, **Negro AMOLED** y **Liquid Glass**) sin excepciones de diseño.
2. Cabecera unificada con minimizar a la izquierda, `Ahora suena` + nombre del álbum tocable para abrir el álbum en el centro, `PlayerOptions` a la derecha y **Favorito** alineado horizontalmente junto al título.
3. Interacciones de **Aleatorio**, **Repetir** (`all` → `one` → `none`), micro-escala de carátula al pausar/reproducir (`0.94` / `1.0`) y respeto a `disableAnimations: true`.
4. Responsividad sin desbordes en `320×568`, `360×640`, `390×820` (`textScaler: 1.8x`) y `800×360` (`textScaler` hasta `2.0x` en `lyrics_player_0312_test.dart`).

## Paquetes, firma y verificación pendiente en dispositivo físico

- Ambos APK (`RP-Music-0.8.1-android.apk` y `RP-Music-0.8.1-android-arm64.apk`) se firman con el flujo de transición de `tools/release/build-android-signed.ps1` y se validan en ABI, versión (`versionCode='63'`, `versionName='0.8.1'`), ausencia de `REQUEST_INSTALL_PACKAGES`, archivos legales y `NOTICES.Z`.
- El archivo `RP-Music-0.8.1-source.zip` se empaqueta directamente desde el commit publicado junto con `sources/rp-mixer-crates.tar.gz`.
- **Pendiente de comprobar en dispositivo físico Android:** contraste del halo ambiental con portadas muy claras u oscuras, y tacto de la cabecera y del dock inferior en Original, Negro AMOLED y Liquid Glass.
