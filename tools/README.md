# Herramientas de RP Music

Ejecuta los ejemplos en PowerShell desde la raíz del proyecto. Estas utilidades son manuales. La aplicación instalada no las ejecuta.

## Publicación · release

Consulta la [guía de firma](../docs/ANDROID-SIGNING.md) antes de compilar. Necesitas Flutter, el SDK de Android, un JDK y la configuración de firma existente.

```powershell
# APK universal firmado
.\tools\release\build-android-signed.ps1 -OutputDirectory dist\signed

# Solo ARM64
.\tools\release\build-android-signed.ps1 -Arm64 -OutputDirectory dist\signed
```

Para respaldar la firma, sustituye la ruta por una carpeta nueva fuera del repositorio. Conserva el respaldo y su contraseña por separado. Nunca los adjuntes a una publicación.

```powershell
.\tools\release\backup-android-signing.ps1 -BackupDirectory E:\Respaldos\RP-Music
```

## Diagnóstico · diagnostics

Sustituye los nombres de ejemplo por tus APK. Para medir memoria o diagnosticar una instalación, conecta el dispositivo de prueba y comprueba que aparezca en `adb devices`.

```powershell
# Registrar memoria PSS de RP abierto. Guarda el CSV en dist/memory.
.\tools\diagnostics\measure-android-memory.ps1 -Samples 30 -Seconds 5

# Intenta instalar o actualizar el APK con adb install -r. Revisa el informe antes de compartirlo.
.\tools\diagnostics\diagnosticar-instalacion.ps1 -ApkPath .\dist\actual.apk

# Comprobar los recursos de notificaciones incluidos en el APK.
.\tools\diagnostics\verificar-notificaciones-apk.ps1 -ApkPath .\dist\actual.apk -SdkPath "$env:LOCALAPPDATA\Android\Sdk"

# Comparar archivos y hashes de dos APK con Python.
python tools/diagnostics/audit_android_apks.py dist/anterior.apk dist/actual.apk --output dist/comparacion.json
```

Para investigar la reproducción en segundo plano, compila la sonda en un entorno de pruebas con la firma configurada. Usa una entrada alternativa y puede reemplazar la salida habitual de compilación. No distribuyas ese APK. Vuelve a compilar la aplicación normal antes de publicar.

```powershell
flutter build apk --release -t tools/diagnostics/android_notification_probe.dart
```

Al ejecutar la sonda, espera `RP_PROBE_READY`, vuelve al inicio de Android y busca `RP_RELEASE_PROBE` en Logcat.

## Identidad visual · branding

Necesitas Python y Pillow. Estos comandos regeneran los iconos de Android y Windows a partir de las imágenes existentes. Consulta la [guía de marca](../BRANDING.md) antes de sustituir los originales.

```powershell
python tools/branding/generar_iconos.py
python tools/branding/generar_iconos.py --alternate christmas
python tools/branding/generar_iconos.py --alternate monochrome
```

## Mantenimiento · maintenance

Después de editar las [guías del proyecto](../docs/skills/), sincroniza las copias locales de los agentes. El script conserva un respaldo en `dist/archivo/`.

```powershell
.\tools\maintenance\sync-guides.ps1
```
