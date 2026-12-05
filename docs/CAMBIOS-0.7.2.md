# RP Music 0.7.2 · Beta 61

## Biblioteca y navegación

La biblioteca recuerda la última categoría. El selector y los gestos siguen el orden Canciones, Favoritos, Listas, Álbumes, Artistas y Carpetas. La cabecera prescinde del logo. El tema original usa títulos más destacados, filas más compactas y hojas inferiores redondeadas.

Arrastra por la barra inferior para previsualizar una sección. En Android hay respuesta háptica al cambiar de destino si el dispositivo la permite. Suelta para entrar o cancela el gesto para quedarte donde estabas. Tocar la sección activa devuelve la lista al inicio.

## Búsqueda y ajustes

La búsqueda musical agrupa canciones, artistas, álbumes y listas. Admite consultas sin tildes. Desde los tres puntos de una canción puedes abrir su álbum o artista. El historial conserva hasta diez consultas locales y se puede borrar.

En Ajustes, busca una opción para localizar su sección. Los iconos de las secciones ya no tienen fondo individual.

## Mix diario

La selección combina favoritos, escuchas acumuladas y actividad de los últimos 14 días. Reduce las repeticiones de los últimos tres días y de un mismo artista. La cantidad puede ser menor de 20 para dar margen a la rotación en bibliotecas pequeñas.

El botón de renovación genera otra selección sin cambiar la cola ni las listas guardadas. Mantén pulsada una canción y elige «No me interesa» para reducir su presencia. Puedes deshacer el cambio o restablecer estas preferencias desde el mix. El primer acceso recalcula una selección de la versión anterior.

## Reproductor y rendimiento

En Liquid Glass, el formato aparece entre los tiempos. La salida de audio ocupa el antiguo lugar del volumen, que pasa al menú de tres puntos. Windows abre los ajustes de sonido. Los controles usan blanco en oscuro y un tono oscuro en claro.

También puedes deshacer la retirada de favoritos. Se conservan las acciones de deshacer de cola y listas. Borrar un archivo del dispositivo sigue siendo irreversible desde RP Music.

La app suspende animaciones y actualizaciones visuales de posición cuando Flutter informa que está oculta o en pausa. Tras 20 segundos libera cachés reutilizables. El audio y las estadísticas continúan. Las portadas se decodifican por tamaños y se evita precargar la versión grande para cada canción. La caché de imágenes de Flutter tiene un límite de 64 MiB en Windows y 48 MiB en Android. La memoria total incluye otros recursos.

Se reducen las máscaras de karaoke, los repintados de la curva del ecualizador y las capas del fondo de colores.
