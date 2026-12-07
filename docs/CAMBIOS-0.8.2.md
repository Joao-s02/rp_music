# RP Music 0.8.2 · Beta 64

Versión enfocada exclusivamente en **Android**. La edición para Windows permanece en pausa por tiempo indefinido (su última publicación disponible es `v0.7.2`).

## Rediseño editorial y optimización de Letras

- **Cabecera unificada y acceso rápido**: se elimina el título redundante `"Letras"` en la barra superior y se añade el botón de minimizar en cabecera (`Icons.keyboard_arrow_down_rounded`) coherente con el reproductor expandido.
- **Atmósfera Nocturnal Pulse / Negro AMOLED / Liquid Glass**: `LyricStage` adapta fondo ambiental, contraste tipográfico y superposición conservando `#000000` en AMOLED y las superficies translúcidas en Liquid Glass.
- **Menor consumo de CPU, GPU y memoria**:
  - Desacoplamiento de `positionStream` mediante `ValueListenableBuilder` en lugar de reconstruir toda la pantalla en cada fotograma de progreso.
  - Caché LRU en memoria de letras (`LyricsController`) acotada a un máximo de 20 pistas.
  - Omisión del bloque duplicado de texto plano (`plain`) cuando existen versos sincronizados (`timed`).

## Ampliación completa de Ajustes

- **Apariencia y respuesta háptica (`lib/app/library_controller.dart`, `lib/app/slide_navigation.dart`, `lib/app/expanded_player.dart`)**:
  - Nuevo selector **Modo de tema** (`Seguir al sistema`, `Tema claro`, `Tema oscuro`) conectado a `MaterialApp.themeMode`, conservando el respaldo de **Negro AMOLED** salvo en modo claro explícito.
  - Nuevo interruptor **Respuesta háptica** para activar o desactivar la vibración táctil en la navegación lateral y los controles del reproductor expandido en Android.
- **Reproducción y foco de audio (`lib/playback/music_handler.dart`, `lib/playback/native_audio_player.dart`)**:
  - Acceso directo al **Ecualizador** desde la sección de Reproducción.
  - Interruptor **Omitir silencios** (`skipSilence`).
  - Interruptor **Pausar al desconectar auriculares** (`AUDIO_BECOMING_NOISY` mediante `AudioSession`).
  - Selector **Al recibir interrupciones** (`Pausar`, `Atenuar volumen` o `Ignorar`), delegando la gestión de foco de audio de Android en `MusicHandler`.
- **Personalización de Letras (`lib/app/lyrics_view.dart`, `MainActivity.kt`)**:
  - Subsección agrupada en **Apariencia** -> **Letras** con `Letras sincronizadas`, **Tamaño de letra** (`Compacto`, `Normal`, `Grande`) y **Mantener pantalla encendida** mediante `WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON` en Android.
- **Caché de biblioteca y mantenimiento (`lib/app/library_controller.dart`, `lib/app/music_app.dart`)**:
  - Medición de uso en disco con desglose de carátulas miniaturas, retratos de artistas y letras cacheadas.
  - Acción **Limpiar caché visual** (elimina miniaturas y retratos sin borrar letras guardadas, listas ni estadísticas) y botón **Reescanear metadatos**.
- **Respaldo de listas y favoritos (`lib/app/statistics_backup_settings.dart`)**:
  - Exportación e importación en formato JSON (`rp-music-listas-YYYY-MM-DD.json`) de listas manuales y favoritos con validación de esquema, junto al respaldo de estadísticas.
- **Localización completa**: 42 claves nuevas traducidas y regeneradas para los 8 idiomas soportados (`es`, `en`, `pt`, `fr`, `de`, `it`, `ru`, `ja`).
