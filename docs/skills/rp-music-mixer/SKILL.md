---
name: rp-music-mixer
description: Usar en RP Music para mixer rust, ondas, bpm, tonalidad y transiciones entre pistas.
---

# Mixer Rust, ondas, BPM, tonalidad y transiciones entre pistas

Aplica AGENTS.md. Consulta el contexto local y revisa los cambios existentes antes de editar.

Traza native/rp_mixer/src/lib.rs, lib/data/beat_grid.dart y lib/app/mix_editor.dart.

Comprueba contratos FFI, propiedad de buffers y cancelación al cambiar de pista.

Compara FLAC, MP3 y M4A en frío y con caché.

Verifica la alternativa sin pulso fiable y la liberación de la previa.

Ejecuta cargo test --manifest-path native/rp_mixer/Cargo.toml y prueba la integración nativa afectada.

Comunica en español qué cambió, qué comprobaste y qué queda pendiente. Actualiza la bóveda cuando corresponda.
