## RP Music 0.8.2 Beta

> **Enfoque exclusivo en Android:** desde `v0.8.0` la edición para Windows queda en pausa por tiempo indefinido. Si buscas la última publicación con paquete de Windows, consulta [v0.7.2](https://github.com/Joao-s02/rp_music/releases/tag/v0.7.2).

### Descargas

- [Android ARM64](https://github.com/Joao-s02/rp_music/releases/download/v0.8.2/RP-Music-0.8.2-android-arm64.apk) · recomendado para dispositivos de 64 bits compatibles
- [Android universal](https://github.com/Joao-s02/rp_music/releases/download/v0.8.2/RP-Music-0.8.2-android.apk) · elige este si tienes dudas

[Código fuente correspondiente a las descargas de Android, incluidas dependencias Rust del Mixer](https://github.com/Joao-s02/rp_music/releases/download/v0.8.2/RP-Music-0.8.2-source.zip) · [Verificación SHA-256](https://github.com/Joao-s02/rp_music/releases/download/v0.8.2/SHA256SUMS.txt)

### Novedades

- **Letras rediseñadas y optimizadas**: cabecera más limpia sin el rótulo redundante `"Letras"` y con botón para minimizar directamente, atmósfera editorial coherente con **Original RP**, **Negro AMOLED** y **Liquid Glass**, menor uso de memoria (caché LRU de 20 pistas) y actualización optimizada de progreso sin reconstruir toda la pantalla.
- **Apariencia y respuesta háptica**: nuevo selector de **Modo de tema** (`Seguir al sistema`, `Tema claro`, `Tema oscuro`) e interruptor de **Respuesta háptica** para la navegación y controles del reproductor.
- **Reproducción y foco de audio**: acceso directo al **Ecualizador** dentro de Ajustes, interruptor para **Omitir silencios**, pausa automática al **desconectar auriculares/Bluetooth** y control de comportamiento ante **interrupciones de audio** (`Pausar`, `Atenuar volumen` o `Ignorar`).
- **Ajustes para Letras**: nuevo selector de **Tamaño de letra** (`Compacto`, `Normal`, `Grande`) e interruptor para **Mantener la pantalla encendida** mientras lees letras.
- **Caché de biblioteca y respaldo completo**: desglose de uso en disco (carátulas, retratos y letras), botón para **Limpiar caché visual** sin borrar letras ni listas, **Reescanear metadatos**, y exportación/restauración JSON de **listas manuales y favoritos** junto al respaldo de estadísticas en los 8 idiomas.

Instala el APK sobre la versión anterior para conservar tu biblioteca, listas, preferencias y estadísticas locales.

[Todos los cambios](https://github.com/Joao-s02/rp_music/blob/v0.8.2/docs/CAMBIOS-0.8.2.md) · [Pruebas](https://github.com/Joao-s02/rp_music/blob/v0.8.2/docs/PRUEBAS-0.8.2.md) · [Avisos de terceros](https://github.com/Joao-s02/rp_music/blob/v0.8.2/THIRD_PARTY_NOTICES.md) · GPL-3.0-or-later
