# Compilar RP Music

## Mixer de la versión 0.7.0

Instala Rust estable y Cargo. En Windows usa el destino x86_64-pc-windows-msvc con las herramientas de C++ de Visual Studio. CMake compila e instala rp_mixer.dll junto al ejecutable.

Para Android instala el NDK indicado en android/app/build.gradle.kts y ejecuta los siguientes comandos antes de compilar con Flutter.

```sh
cargo install cargo-ndk
rustup target add aarch64-linux-android armv7-linux-androideabi x86_64-linux-android
cargo test --locked --manifest-path native/rp_mixer/Cargo.toml
```

Gradle genera las bibliotecas para las tres arquitecturas. Cargo.lock fija las versiones. Al cambiarlas revisa assets/licenses/rust-mixer.json. Las fuentes de cada dependencia se pueden descargar en https://crates.io/crates/ usando su nombre y versión.

Desarrollo local0.3.10: Windows usa just_audio_media_kit/libmpv mediante createNativeAudioPlayer; Android conserva su backend. El paquete media_kit_libs_windows_audio descarga una DLL nativa en compilación; incluirla, su plugin y third_party/windows_audio (avisos/licencias) en el ZIP completo. No reutilizar la antigua DLL just_audio_windows_plus_plugin.dll como motor activo. Pruebas/artefactos y límites en [[39 Audio Windows M4A OPUS y YouTube]] y docs/PROBAR-WINDOWS-0.3.10.md.

Guía de desarrollo actual. Versión de app en pubspec.yaml y lib/app/app_version.dart; contrastar ambas antes de empaquetar. [Índice de documentación](README.md).

## Java para Android

La compilación necesita un **JDK 17 completo** (incluye `bin/javac`), no solo un JRE. Algunas dependencias Android requieren esa versión aunque Flutter ejecute Gradle con el Java de Android Studio.

En Windows se puede extraer Eclipse Temurin JDK 17 en `%USERPROFILE%\.jdks\`. Gradle reconoce esta ubicación automáticamente. Además hay que seleccionar el JDK como Java activo: detectar el JDK no basta si Gradle sigue usando un JRE como JVM actual. No es necesario modificar el código de las dependencias ni añadir rutas personales al repositorio.

Seleccionar la carpeta extraída (ajustar la versión instalada):

```powershell
$jdkPath = Join-Path $env:USERPROFILE '.jdks\jdk-17.0.20.1+1'
& (Join-Path $jdkPath 'bin\javac.exe') -version
[Environment]::SetEnvironmentVariable('JAVA_HOME', $jdkPath, 'User')
$env:JAVA_HOME = $jdkPath
flutter config --jdk-dir $jdkPath
```

Reiniciar terminales/editores abiertos para que reciban JAVA_HOME actualizado. La selección de Flutter queda guardada en su configuración de usuario.

Comprobar desde la carpeta `android`:

```powershell
.\gradlew.bat javaToolchains --offline --console=plain
```

La lista debe mostrar Java 17 con `Is JDK: true`. Si aparece únicamente `Is JDK: false`, se ha encontrado un entorno de ejecución sin compilador. Tras instalar el JDK, repetir la comprobación antes de compilar.

Desde la raíz del proyecto:

```powershell
flutter build apk --release
```

El APK resultante está en `build/app/outputs/flutter-apk/app-release.apk`. Es un archivo de compilación local; no sustituye por sí solo paquetes de `dist` ni releases publicadas. La firma release actual requiere credenciales de producción y transición compatible; usar tools/release/build-android-signed.ps1 y consultar ANDROID-SIGNING.md. No distribuir el APK intermedio de Gradle antes de la firma final validada.

Usar el flujo completo de Flutter para que regenere el registro de plugins correspondiente a release. Omitir ese paso con `--no-pub` o invocar Gradle directamente después de una compilación debug puede dejar un registro que incluye `integration_test`, aunque esa dependencia de pruebas no se enlace en release.

Si Gradle espera comprobaciones de red, todas las dependencias están en caché y Flutter **ya generó los archivos para release**, se puede verificar desde `android` con `.\gradlew.bat assembleRelease --offline --console=plain`. Esta alternativa produce el APK en `build/app/outputs/apk/release/` y no sustituye la preparación de Flutter.

Descargar desde [Adoptium](https://adoptium.net/temurin/releases/?version=17), elegir Windows x64 **JDK** y verificar el SHA-256 oficial. Referencias: [API oficial de descarga y verificación](https://adoptium.net/installation/ci-scripts) y [detección de herramientas Java de Gradle](https://docs.gradle.org/current/userguide/toolchains.html).


## audio_service local en 0.2.4

El proyecto incluye third_party/audio_service 0.18.19 con dos ajustes Android de foreground/wake lock descritos en su RP-MUSIC-PATCH.md; se selecciona mediante dependency_overrides. No sustituir por Pub sin revisar la corrección y repetir las pruebas nativas. No se modifica la caché global. La copia incluye licencia MIT y fuentes de las plataformas declaradas.

Para probar segundo plano: `flutter test integration_test/android_notification_test.dart -d <emulador>`. La sonda release de tools/diagnostics/android_notification_probe.dart es independiente de la entrada normal; no distribuirla. Se puede enviar la actividad a Inicio después de RP_PROBE_READY y leer RP_RELEASE_PROBE en logcat.

La prueba integration_test/update_install_test.dart necesita preparar antes un APK real del mismo certificado con código superior. El escenario usado fue una sonda local con --build-number 7, mientras la app de prueba era código 6. Guardar la sonda en build/update-check, instalar manualmente la APK debug de integración, transferir la muestra con `adb push` a /data/local/tmp/rp-update-fixture.apk y copiarla con `adb shell run-as com.example.rp_music` a files/updates/rp-music-update.apk. Crear primero files/updates con run-as. Con REQUEST_INSTALL_PACKAGES deshabilitado para la fuente, la prueba espera que se abra autorización después de validar hash/versión/firma. Ejecutar la prueba sobre la app debug ya preparada; su limpieza automática puede desinstalarla al terminar. No requiere root. No se confirmó instalación ni se distribuyó esa sonda de código 7.

Después de pruebas, compilar siempre la entrada normal `flutter build apk --release`; comprobar la versión/número actuales de pubspec y app_version.dart, firma y recursos antes de copiar a dist (referencia publicada al revisar: 0.3.3/código 12). Para ARM64: `flutter build apk --release --split-per-abi --target-platform android-arm64`. La versión de pubspec y lib/app/app_version.dart deben avanzar juntas en futuras entregas, incluyendo el canal/tag y un código superior para cada actualización instalable.

En esta máquina, la regeneración de plugins requirió restaurar enlaces temporales Windows mediante junctions locales dentro de windows/flutter/ephemeral/.plugin_symlinks. No se modificó la configuración global del sistema. Esos enlaces generados no forman parte de la distribución ni del repositorio; en otros entornos Flutter puede requerir soporte de enlaces o Modo de desarrollador.

No ejecutar pruebas y compilaciones Flutter al mismo tiempo: comparten registros generados de plugins. Para Windows ejecutar primero la prueba nativa y después `flutter build windows --release`; distribuir la carpeta Release completa en ZIP y preparar las guías de la versión. Las extensiones se entregan desde su repositorio separado, no dentro del ZIP ni como adjuntos de la app.


## Flujo normal de verificación y distribución

Ejecutar secuencialmente en la raíz, ajustando dispositivo y herramientas del entorno:

```powershell
flutter pub get
flutter analyze --no-pub
flutter test --no-pub --dart-define=RP_MUSIC_THEME_CATALOG=
flutter build apk --release
# Conservar/copiar el universal antes de generar la variante:
flutter build apk --release --split-per-abi --target-platform android-arm64
flutter build windows --release
```

Para pruebas nativas consultar integration_test; Android de fuente recibe un paquete externo según el contrato API 2. No incluirlo como fixture específico del principal. Las pruebas nativas, sus permisos/fixture y su alcance se documentan en la nota de cada versión. Las sondas de tools no son la entrada distribuible; después reconstruir lib/main.dart mediante el flujo completo de Flutter.

Universal: build/app/outputs/flutter-apk/app-release.apk. ARM64: app-arm64-v8a-release.apk en la misma carpeta. Windows: build/windows/x64/runner/Release completo. No distribuir solo el EXE ni sobrescribir una copia de pruebas que se deba conservar. Comprobar firmas, ABI/versión, recursos, ZIP y hashes después de cerrar las guías. La firma actual es de desarrollo, no una firma definitiva de tienda.

Publicar exige autorización y preparar Android universal, Android ARM64, Windows completo, USO, PRUEBAS, CAMBIOS y SHA256SUMS. Los comandos de build no publican nada por sí solos. La sonda con código 7 descrita antes es un antecedente del actualizador de 0.2.4, no el número que deba usarse hoy.


## Trabajo local0.3.11+20

Tras pruebas de integración recompilar siempre la entrada normal antes de entregar binarios. No ejecutar Flutter build y Flutter test concurrentemente. Los tests de QuickJS Windows requieren las DLL del build Windows en PATH. Widget compacto/horizontal/carátula y exportación SAF pertenecen a Android; pruebas físicas de launcher/selector se distinguen de compilación y tests de widgets Flutter. Paquetes de proveedores candidatos en rp-music-extensions/previews/0.3.11; no regenerar ni sustituir paquetes publicados anteriores.

## Firma Android de distribución

Desde 0.6.1, el script de firma para las releases de GitHub activa `RP_GITHUB_UPDATES=true` durante la compilación. El perfil de distribución omite `REQUEST_INSTALL_PACKAGES`. RP descarga el archivo con consentimiento, verifica su SHA-256 y permite guardarlo mediante el selector de documentos. La persona abre el APK desde Archivos. Para una distribución por tienda, compila sin esa variable. La app remite a la tienda y omite las consultas de releases de GitHub. El perfil con instalador directo sigue reservado al control histórico. [Antecedente de Play Protect](releases/PROBAR-PLAY-PROTECT-0.3.15.md).

Desde el candidato0.3.15, release utiliza por defecto actualizaciones desde web/Archivos y retira REQUEST_INSTALL_PACKAGES mediante el manifiesto de release. La herramienta de firma adopta el mismo valor predeterminado. `-NoDirectInstaller:$false` reproduce exclusivamente el control de diagnóstico; no distribuirlo. Comparación de Play Protect y límites: [prueba local](releases/PROBAR-PLAY-PROTECT-0.3.15.md).
## Motor de audio de Windows x64

La copia local de `media_kit_libs_windows_audio` descarga el paquete Immuch360 fijado y verifica por SHA-256 el 7z y la DLL. Para una compilación sin red, descarga el archivo `mpv-dev-x86_64-20261110-git-0b7ed67.7z` desde la versión enlazada en el [aviso de audio Windows](../third_party/windows_audio/NOTICE.md) y define `RP_MUSIC_LIBMPV_ARCHIVE` con su ruta absoluta antes de ejecutar `flutter build windows --release`.

La compilación instala las licencias y el informe upstream en `licenses/libmpv` junto al ejecutable. Conserva esa carpeta al preparar el ZIP.

Para habilitar preamplificación, balance y limitador en Windows, reconstruye la receta de libmpv con [estos filtros adicionales](../third_party/windows_audio/libmpv-enable-dynamics.patch) aplicados a `builds/windows/ffmpeg.cmake` del código fuente entregado con libmpv. Comprueba la cadena con un archivo estéreo y conserva el código fuente modificado, los scripts, las licencias y el informe de compilación correspondientes.

Define `RP_MUSIC_LIBMPV_DSP_DIR` con la ruta absoluta de la carpeta que contiene `libmpv-2.dll`, `BUILDINFO.txt` y `licenses/`. Define `RP_MUSIC_LIBMPV_DSP_SHA256` con el hash verificado de esa DLL y reconfigura la compilación Windows. El paquete fijado de 0.5.0 admite las bandas gráficas y los filtros paramétricos. Los otros tres controles aparecen solo en la compilación con la DLL extendida.

## Mixer local (desarrollo 0.7.0)

El módulo `native/rp_mixer` requiere Rust estable y Cargo. Para Windows usar el toolchain MSVC x64. Para Android instalar los destinos con `rustup target add aarch64-linux-android armv7-linux-androideabi x86_64-linux-android` y el subcomando con `cargo install cargo-ndk`. Gradle utiliza el NDK configurado en el proyecto. CMake y Gradle compilan e incluyen el módulo automáticamente. La primera compilación descarga las dependencias de Cargo. Las pruebas del detector se ejecutan con `cargo test --manifest-path native/rp_mixer/Cargo.toml`.

## Fuentes incluidas desde 0.7.2

Descarga el adjunto `RP-Music-<version>-source.zip` para obtener también las fuentes externas. GitHub genera otros dos archivos del repositorio sin estos complementos.

Desde la raíz extraída, ejecuta `tar -xf sources/rp-mixer-crates.tar.gz -C sources`. Cada archivo .crate es un tar comprimido con gzip. Comprueba su SHA-256 con native/rp_mixer/Cargo.lock. Cargo puede descargarlos automáticamente o leerlos desde su caché del índice crates.io en CARGO_HOME/registry/cache. Para inspeccionar una dependencia, extrae su .crate con tar -xf.

Ejecuta `tar -xf sources/libmpv-windows-20261110-1-sources.tar.xz -C sources` para consultar la receta y las fuentes del motor de Windows. Sigue también third_party/windows_audio/NOTICE.md. El ZIP contiene el código de la aplicación y estos complementos. Los SDK y las herramientas de compilación se instalan por separado.
