---
name: rp-music-release
description: Usar en RP Music para preparación de versiones, firma, licencias y publicación.
---

# Preparación de versiones, firma, licencias y publicación

Aplica AGENTS.md. Consulta el contexto local y revisa los cambios existentes antes de editar.

Mantén intacto el `README.md` de la raíz salvo que el usuario pida expresamente editarlo para esa tarea. Preparar, compilar o publicar una versión no autoriza modificarlo. Esto también se aplica a los scripts automáticos. Conserva cualquier edición previa del usuario. Registra las novedades en GitHub Releases y en los documentos de versión de `docs/`. Antes de terminar, comprueba que el README conserve el contenido que tenía al empezar.

Contrasta pubspec.yaml y lib/app/app_version.dart.

Lee THIRD_PARTY_NOTICES.md y docs/DISTRIBUCION-FUENTE.md.

Revisa cambios de dependencias, Rust y parches locales.

Verifica firma, avisos dentro de cada paquete, fuente correspondiente y SHA256SUMS sobre los archivos finales.

Distingue APK de prueba de entrega completa.

Evita incluir claves, bóveda o dist en fuentes.

Publica solo con autorización y obligaciones verificadas.

Comunica en español qué cambió, qué comprobaste y qué queda pendiente. Actualiza la bóveda cuando corresponda.
