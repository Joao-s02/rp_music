<div align="center">

# RP Music

🌐 [English](README.md) | **Español**

**Tu música. Tus reglas.**

Reproductor de música local, gratuito y de código abierto para **Android** *(versión para Windows en pausa indefinida)*.

[![Última versión Android](https://img.shields.io/github/v/release/Joao-s02/rp_music?style=for-the-badge&logo=android&logoColor=white&label=Android&color=3DDC84)](https://github.com/Joao-s02/rp_music/releases/latest)
[![Última versión Windows (En pausa)](https://img.shields.io/badge/Windows-v0.7.2%20(En%20pausa)-0078D6?style=for-the-badge&logo=windows&logoColor=white)](https://github.com/Joao-s02/rp_music/releases/tag/v0.7.2)
[![Ver el tráiler](https://img.shields.io/badge/Tr%C3%A1iler-YouTube-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://youtu.be/lobwRKtXv-M)

[Guía de uso](docs/USO.md) · [Todas las versiones](https://github.com/Joao-s02/rp_music/releases)

<br>

<img src="docs/screenshots/rp-ES.webp" alt="RP Music en escritorio y móvil" width="820">

</div>

---

RP Music reproduce las canciones que ya tienes en tu teléfono o PC. Puedes preparar la transición entre dos pistas, seguir la letra mientras suena la música y descubrir qué artistas te acompañaron durante el año. Todo desde tu propia biblioteca, sin crear una cuenta ni depender de una conexión para escuchar.

## Capturas

| Reproductor y letras | Mixer y Mix diario | Estadísticas y RP Rewind |
| :---: | :---: | :---: |
| <img src="docs/screenshots/reproductor_letras_ES.webp" alt="Reproductor inmersivo y letras en vivo" width="260"> | <img src="docs/screenshots/mixer-mix-diario-ES.webp" alt="Mezclas suaves y Mix diario" width="260"> | <img src="docs/screenshots/estadisticas-RP-Rewind-ES.webp" alt="Estadísticas y RP Rewind" width="260"> |

## Descarga e instalación

> [!NOTE]
> **Versión de Windows en pausa indefinida:** El desarrollo y las próximas entregas se centran exclusivamente en **Android**. A partir de la siguiente versión después de `v0.7.2`, las nuevas publicaciones incluirán únicamente los paquetes de Android.

### Android (Última versión)

[![Última versión Android](https://img.shields.io/github/v/release/Joao-s02/rp_music?style=for-the-badge&logo=android&logoColor=white&label=%C3%9Altima%20Android&color=3DDC84)](https://github.com/Joao-s02/rp_music/releases/latest)

Elige tu APK en la **[última versión de Android disponible](https://github.com/Joao-s02/rp_music/releases/latest)**. RP Music está en beta.

| Plataforma | Archivo | Cómo instalar |
| --- | --- | --- |
| Android ARM64 | `*-android-arm64.apk` | Elige esta descarga más pequeña si tu dispositivo es ARM64. Abre el APK para instalarlo. |
| Android universal | `*-android.apk` | Si tienes dudas sobre la arquitectura de tu teléfono, usa este APK. |

Para actualizar en Android, instala el APK sobre la versión anterior.

### Windows (En pausa — Última versión disponible: `v0.7.2`)

[![Última versión Windows (En pausa)](https://img.shields.io/badge/Windows-v0.7.2%20(En%20pausa)-0078D6?style=for-the-badge&logo=windows&logoColor=white)](https://github.com/Joao-s02/rp_music/releases/tag/v0.7.2)

| Plataforma | Archivo | Cómo instalar |
| --- | --- | --- |
| Windows x64 | `RP-Music-0.7.2-windows-x64.zip` | Descarga desde **[v0.7.2](https://github.com/Joao-s02/rp_music/releases/tag/v0.7.2)**, extrae toda la carpeta y abre `rp_music.exe`. |

Puedes comprobar la integridad de cada descarga comparando su hash SHA-256 con el archivo `SHA256SUMS.txt` de la publicación correspondiente.

## Explora tu colección

- **Biblioteca.** Navega por canciones, álbumes, artistas, carpetas y listas. Elige qué carpetas incluir y filtra las pistas demasiado cortas.
- **Mix diario.** Redescubre canciones de tu colección. Toca una portada del collage para empezar por esa pista o guarda la selección como lista antes de que cambie.
- **Cola editable.** Mira qué viene después incluso en modo aleatorio. Reordena las canciones, mezcla la cola o bloquéala para evitar movimientos accidentales.

## Decide cómo suena cada transición

Con el **Mixer** puedes preparar el paso de una canción a la siguiente. Abre la cola, toca el control entre dos pistas y desplaza las ondas para elegir dónde entra la segunda canción. Ajusta el fundido y escucha el resultado en bucle antes de guardarlo.

RP recuerda la mezcla para ese par de canciones en ese orden. También puedes ajustar el sonido con el ecualizador básico o avanzado y usar ReplayGain para reducir las diferencias de volumen entre pistas compatibles.

## Personaliza el reproductor

- **Letras sincronizadas** con cuatro estilos y resaltado progresivo cuando la letra incluye tiempos por palabra.
- **Temas y colores** con Liquid Glass, modo AMOLED y tonos que se adaptan a la portada.
- **Controles de apariencia** para ajustar la escala de la interfaz y desactivar las animaciones.
- **Widgets en Android** para controlar la reproducción *(y **atajos de teclado en Windows** en la versión `v0.7.2` de Windows)*.

## Tu historia musical

Consulta tu tiempo de escucha por día, semana o mes, tus canciones y artistas más escuchados y tus rachas. Desde Ajustes puedes exportar tus estadísticas y restaurarlas en otro dispositivo.

**RP Rewind** reúne lo más escuchado del año en un resumen que puedes compartir. Cuando esté disponible, reflejará el historial que RP haya registrado en tu dispositivo.

## Privacidad y funcionamiento sin conexión

La reproducción, el análisis del Mixer y las estadísticas funcionan en tu dispositivo. RP Music no incluye un catálogo de streaming. Las funciones opcionales como consultar actualizaciones o abrir enlaces externos requieren conexión.

## Participa en el proyecto

¿Encontraste un error o tienes una idea? [Abre un issue](https://github.com/Joao-s02/rp_music/issues). Si reportas un fallo, incluye la versión de RP Music, tu sistema operativo y los pasos para reproducirlo.

Si quieres colaborar con código, RP Music utiliza **Flutter y Dart**, con **Rust** para el análisis de audio del Mixer. Puedes empezar por la [guía de compilación](docs/COMPILACION.md) y consultar la [documentación del proyecto](docs/README.md).

Desarrollado por [Joao-s02](https://github.com/Joao-s02). Gracias a [Santander2023](https://github.com/Santander2023) y [jhon-mvp25X](https://github.com/jhon-mvp25X) por probar RP Music en Android.

## Licencia

El código propio de RP Music se distribuye bajo la [GNU GPL versión 3 o posterior](LICENSE) (`GPL-3.0-or-later`). Las dependencias y los recursos de terceros conservan sus respectivas licencias.

[Avisos de terceros](THIRD_PARTY_NOTICES.md) · [Uso de la marca](BRANDING.md) · [Distribución del código fuente](docs/DISTRIBUCION-FUENTE.md)
