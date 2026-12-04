---
name: rp-music-playback
description: Usar en RP Music para reproducción, cola, ecualizador, fundido y replaygain.
---

# Reproducción, cola, ecualizador, fundido y ReplayGain

Aplica AGENTS.md. Consulta el contexto local y revisa los cambios existentes antes de editar.

Parte de lib/playback/music_handler.dart y lib/playback/native_audio_player.dart.

Comprueba pausa, salto manual, búsqueda cerca del final, cambio de aleatorio, repetición y fin de cola.

Verifica que los motores liberen recursos y que el ecualizador persista al cambiar de pista.

Coordina cambios de mezcla con rp-music-mixer.

Comunica en español qué cambió, qué comprobaste y qué queda pendiente. Actualiza la bóveda cuando corresponda.
