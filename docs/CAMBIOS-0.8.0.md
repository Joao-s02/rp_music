# RP Music 0.8.0 · Beta 62

Versión enfocada exclusivamente en **Android**. La edición para Windows permanece en pausa por tiempo indefinido (su última publicación disponible es `v0.7.2`).

## Reproductor unificado

- El tema original adopta ahora la misma distribución del reproductor expandido que **Liquid Glass**, tanto en orientación vertical como apaisada.
- Se elimina la barra superior de origen junto con el botón superior izquierdo de regreso en el `AppBar` del reproductor (`Cerrar reproductor`); el cierre sigue disponible mediante la manija superior, el gesto vertical o el botón Atrás del sistema.
- El formato de audio (`FLAC`, `MP3`, etc.) se muestra centrado entre los tiempos debajo de la barra de progreso.
- La fila inferior de acciones (`Letras`, `Cola`, `Salida de audio`) pasa a mostrar únicamente iconos con tooltip accesible, sin etiquetas de texto debajo.
- El control de volumen permanece dentro del menú de tres puntos (`PlayerOptions`), cuyo botón compacto (`18 px`, `VisualDensity.compact`) se ubica ahora justo encima del botón de favorito.

## Estadísticas y perfil

- La navegación principal pasa de cuatro pestañas a tres: **Biblioteca**, **Mix diario** y **Ajustes**.
- La tarjeta **Perfil** dentro de Ajustes abre `ProfileView`, donde se muestran el saludo personalizado, tus estadísticas de escucha (`StatisticsView`) y **RP Rewind**.
- El editor de nombre y foto (`ProfileEditorView`) permanece accesible desde el icono de edición del encabezado y de la tarjeta superior de bienvenida.

## Internacionalización en 8 idiomas

- RP Music amplía su interfaz traducida mediante `flutter_localizations` / `gen-l10n` a **8 idiomas**: español (`es`), inglés (`en`), portugués (`pt`), francés (`fr`), alemán (`de`), italiano (`it`), ruso (`ru`) y japonés (`ja`).
- Por defecto detecta automáticamente el idioma del dispositivo y usa inglés (`en`) como respaldo para idiomas aún no cubiertos.
- Puedes fijar cualquier idioma manualmente en **Ajustes → Preferencias → Idioma**; la preferencia se conserva entre reinicios.

## Buscador en biblioteca y Liquid Glass

- En móvil con **Liquid Glass**, al abrir el buscador se mantiene `Scaffold.extendBody` activo y se posiciona la barra flotante sobre el minirreproductor y la barra de navegación, corrigiendo la franja negra opaca que aparecía detrás de los controles flotantes.
- Los resultados de artistas en el buscador reutilizan las fotos cacheadas y en línea (`ArtistPhoto`) cuando la opción de fotos de artistas está habilitada.
- Al abrir un álbum, un artista o una lista desde los resultados de búsqueda y cerrarlos, la app regresa al buscador conservando intactos el texto de la consulta y la vista previa.
