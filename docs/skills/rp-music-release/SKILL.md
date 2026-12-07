---
name: rp-music-release
description: Usar en RP Music para preparación de versiones, firma, licencias y publicación.
---

# Preparación de versiones, firma, licencias y publicación

Aplica AGENTS.md. Consulta el contexto local y revisa los cambios existentes antes de editar.

Mantén intacto el `README.md` de la raíz salvo que el usuario pida expresamente editarlo para esa tarea. Preparar, compilar o publicar una versión no autoriza modificarlo. Esto también se aplica a los scripts automáticos. Conserva cualquier edición previa del usuario. Registra las novedades en GitHub Releases y en los documentos de versión de `docs/`. Antes de terminar, comprueba que el README conserve el contenido que tenía al empezar.

## Adjuntos de GitHub Releases

Con la versión de Windows en pausa por tiempo indefinido (después de `0.7.2`), sube **exactamente estos cuatro archivos** en cada release enfocada en Android. Sustituye `<version>` por la versión sin la `v` del tag ni el número de compilación.

1. `RP-Music-<version>-android.apk`
2. `RP-Music-<version>-android-arm64.apk`
3. `RP-Music-<version>-source.zip`
4. `SHA256SUMS.txt`

*(La compilación `RP-Music-<version>-windows-x64.zip` queda omitida mientras Windows esté en pausa; la última release con Windows es `v0.7.2`.)*

Solo añade otro adjunto si el usuario lo pide expresamente para esa versión concreta. Registra la excepción y su alcance. En la siguiente release vuelve a los cuatro archivos. Los dos enlaces de código que genera GitHub automáticamente quedan fuera del recuento.

- Presenta las descargas de la app y las novedades en la descripción. Conserva las guías de uso, cambios, pruebas y notas de publicación en `docs/`. Puedes enlazarlas desde la descripción.
- Integra en el ZIP de fuentes el código correspondiente a los binarios distribuidos (Android), incluidas las dependencias Rust del mixer, sus licencias, parches e instrucciones de compilación. Comprueba el contenido extraído y enlaza ese ZIP junto a las descargas. Si falta alguna obligación de distribución, resuélvela antes de publicar.
- Genera el manifiesto SHA-256 al final sobre los otros tres archivos y cualquier extra autorizado. Excluye el propio manifiesto.
- Aplica la misma lista explícita en los scripts y comandos. Evita subir una carpeta por comodín. Antes de publicar, comprueba que los nombres del borrador coincidan exactamente con los permitidos y verifica los archivos subidos. Si sobran o faltan adjuntos, corrige la preparación sin modificar releases anteriores.

## Verificación y publicación

Contrasta pubspec.yaml y lib/app/app_version.dart.

Lee THIRD_PARTY_NOTICES.md y docs/DISTRIBUCION-FUENTE.md.

Revisa cambios de dependencias, Rust y parches locales.

Verifica firma, avisos dentro de cada paquete, fuente correspondiente y SHA256SUMS sobre los archivos finales.

Distingue APK de prueba de entrega completa.

Evita incluir claves, bóveda o dist en fuentes.

Publica solo con autorización y obligaciones verificadas.

Comunica en español qué cambió, qué comprobaste y qué queda pendiente. Actualiza la bóveda cuando corresponda.
