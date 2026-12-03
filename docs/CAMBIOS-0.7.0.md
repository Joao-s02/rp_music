# Cambios de RP Music 0.7.0 Beta

## Mixer local

En la cola puedes escuchar y ajustar la transición entre dos canciones. Elige un preajuste como Crescendo, Fusión, Onda, Fundido o Corte. Mueve las ondas para elegir dónde se cruzan las pistas y ajusta volumen, ecualización y efectos por separado. Guarda la mezcla para volver a escucharla cuando coincidan las canciones en ese orden y el mixer esté activo.

El análisis local usa Rust. En Android, si la onda tarda, RP puede mostrar primero el tramo visible y completar el análisis en segundo plano. El decodificador alternativo también estima la tonalidad.

## Reproductor y biblioteca

- Cuatro estilos de letras sincronizadas con vista previa.
- Colores extraídos de la portada y dos fondos para el reproductor Liquid Glass.
- Pantalla completa en Android. Desliza hacia abajo para volver al minirreproductor.
- Búsqueda inferior en Liquid Glass y controles diferenciados para filtros, ajustes y mezcla.
- Estadísticas reutiliza las imágenes de artistas de Biblioteca y muestra los cinco artistas y las cinco canciones más escuchados.
- El primer RP Rewind se habilita el 31 de diciembre de 2026 con el historial local disponible.
- Ajustes incorpora el enlace para apoyar el proyecto con una estrella en GitHub y un lector de licencias por componente.

## Límites de la beta

La primera lectura de una pista puede tardar. Los BPM y la tonalidad son estimaciones y pueden faltar. El mixer conserva el tempo de cada canción. Windows aproxima los barridos de filtro mediante el ecualizador de libmpv.
