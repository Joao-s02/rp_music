# Cómo contribuir a RP Music

Puedes ayudar probando una versión en tu dispositivo, mejorando la documentación o proponiendo cambios de código. Lee el [código de conducta](CODE_OF_CONDUCT.md) antes de participar.

## Errores e ideas

Busca primero en los [issues](https://github.com/Joao-s02/rp_music/issues). Si ya existe un reporte, añade los datos que ayuden a reproducirlo. Para un caso nuevo, [elige una plantilla](https://github.com/Joao-s02/rp_music/issues/new/choose).

Si el problema puede exponer datos o comprometer la aplicación, sigue la [política de seguridad](SECURITY.md). Evita publicar información privada.

## Cambios de código

1. Para una función grande, comenta primero qué problema resuelve. RP Music está pensado para escuchar música local en Android y Windows sin depender de una cuenta.
2. Crea un fork y una rama descriptiva desde `main` actualizada, por ejemplo `fix/orden-de-cola`.
3. Consulta la [guía de compilación](docs/COMPILACION.md). La interfaz usa Flutter y Dart. El Mixer también usa Rust.
4. Limita el cambio a un problema y añade una prueba cuando sea posible. Conserva las preferencias, listas y estadísticas existentes.
5. Ejecuta las comprobaciones que correspondan y abre un pull request hacia `main`. Indica qué probaste, en qué plataforma y qué queda pendiente.

### Comprobaciones locales

Desde la raíz del proyecto, con Flutter instalado, ejecuta:

```sh
flutter pub get
flutter analyze
flutter test
```

Si modificas el Mixer, ejecuta también `cargo test --locked --manifest-path native/rp_mixer/Cargo.toml`. Para cambios de reproducción, prueba pausas, saltos y segundo plano. Si cambias la interfaz, comprueba la legibilidad y adjunta capturas sin datos personales cuando ayuden.

## Antes de enviar

- Excluye claves, archivos de firma, compilaciones, bibliotecas musicales personales y configuraciones locales.
- Aporta únicamente código y recursos que tengas derecho a compartir. El código propio se distribuye bajo [GPL-3.0-or-later](LICENSE).
- Si incorporas dependencias, explica por qué y revisa los [avisos de terceros](THIRD_PARTY_NOTICES.md), la [distribución de fuentes](docs/DISTRIBUCION-FUENTE.md) y las [condiciones de la marca](BRANDING.md).
- Deja la numeración, la firma y la publicación de versiones a cargo del responsable del proyecto.
