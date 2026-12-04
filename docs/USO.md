# Guía de uso

## Actualizar y usar el mixer

En Android instala el APK sobre la versión anterior para conservar tus datos. En Windows cierra RP, extrae la carpeta completa y ejecuta rp_music.exe. Puedes respaldar tus estadísticas desde Ajustes.

Abre la cola y toca el control de mezcla entre pistas. Elige un preajuste, arrastra las ondas y usa la escucha en bucle. Pulsa Guardar mezcla. RP recuerda cada par en ese orden en tu dispositivo. En Listas, Activar mix controla la mezcla de esa lista.

En Apariencia puedes probar las animaciones de letras y elegir el fondo de Liquid Glass. En Estadísticas encontrarás RP Rewind cuando esté disponible.

En **Mix diario**, toca una portada para empezar por su canción o guarda el mix como lista en **Biblioteca → Listas**. En **Ajustes → Apariencia → Collage del mix** puedes previsualizar cuatro estilos y activar la rotación diaria.

En **Ajustes → Perfil**, puedes elegir el nombre y la foto que aparecen en Estadísticas. En **Ajustes → Copia de estadísticas**, guarda tu historial en JSON en el destino que elijas o restaura una copia tras confirmar.

En la cola, toca el candado para impedir el reordenamiento manual. Activa **∞** para repetir la cola completa. Si lo apagas, la reproducción se detiene en la última canción.

En **Ajustes → Biblioteca → Origen de la biblioteca**, puedes usar una carpeta o escanear el dispositivo. En Android se usa el índice de audio compartido tras conceder permiso. En Windows se buscan archivos en las unidades accesibles. En **Filtros de escaneo** puedes definir una duración mínima y excluir carpetas con sus subcarpetas.

Al instalar RP Music por primera vez, la bienvenida te guía para elegir la carpeta de música y conocer los controles. En Android también puedes activar las notificaciones de reproducción. Puedes dejar estas opciones para más adelante.

## Compartir una canción en Android

Abre la canción en el reproductor, pulsa **⋮ → Compartir canción** y elige una aplicación en el selector de Android. RP Music entrega el archivo original de la canción local a la aplicación elegida.

## RP Music 0.5.1 Beta

En Android, descarga el APK universal o ARM64 si tu teléfono admite esa arquitectura. Instala sobre tu versión actual para conservar la biblioteca y los ajustes. En Windows, extrae el ZIP completo y abre `rp_music.exe`.

- Abre **Reproductor → ⋮ → Ecualizador** para ajustar bandas, filtros y perfiles.
- Abre **Cola → Mezclar cola** para barajar las canciones pendientes.
- **Repetir todo** viene activado por defecto. Al terminar la última pista, empieza otra vuelta con el mismo orden o con una mezcla nueva si usas **Aleatorio**. Con la repetición desactivada, la cola vuelve al inicio y queda en pausa.

Consulta [los cambios](releases/CAMBIOS-0.5.1.md) y [las pruebas](releases/PRUEBAS-0.5.1.md) de esta versión.

[Instalar y usar RP Music 0.4.0](releases/USO-0.4.0.md).

## RP Music 0.4.0

Escucha la biblioteca local desde Biblioteca, Favoritos y Listas. Letras lee las incrustadas y permite importar LRC/TXT. Las letras de la antigua búsqueda en línea identificadas por su marca de origen se eliminan del almacenamiento privado al arrancar esta versión.

En **Ajustes → Apariencia → Temas**, selecciona Liquid Glass entre los temas incluidos, importa un archivo `.rptheme` o instala Minimalista desde el catálogo de prueba. El tema se aplica a toda la app. Pulsa **RP Music** para volver al aspecto predeterminado o usa la papelera para quitar un tema instalado. [Crear un tema](TEMAS.md).

La versión tiene pruebas automatizadas y compilaciones verificadas. La actualización real y las pruebas de escucha en dispositivos siguen pendientes.

En las vistas principales de **Biblioteca**, desliza sobre el contenido hacia la izquierda para avanzar de Canciones a Álbumes, Artistas y Carpetas. Desliza hacia la derecha para retroceder. También puedes cambiar de categoría desde el selector.

En el ecualizador, abre **Perfiles guardados** y toca un nombre para aplicarlo. El menú junto al nombre permite exportarlo o eliminarlo.

En la cola, desliza hacia la izquierda una canción de **A continuación** para quitarla. Pulsa **Deshacer** en el aviso para recuperar su turno.

En **Ajustes**, abre la categoría que quieras cambiar. **Reproducción** reúne repetición, fundido y ReplayGain. **Biblioteca** reúne carpeta y permisos. **Acerca de RP Music** muestra la versión y las actualizaciones.

Con **Buscar al iniciar la app** activado, RP Music comprueba las actualizaciones cada vez que arranca desde cero. Si pospones una actualización que sigue disponible, el aviso podrá aparecer en el siguiente arranque.

Puedes desactivar las transiciones de pestañas, gestos en Biblioteca y apertura de álbumes en **Ajustes → Apariencia → Animaciones fluidas**.

En **Ajustes → Apariencia → Personalización → Tamaño de la interfaz**, elige una escala entre 85 % y 120 %. El cambio se aplica al soltar el control. Usa el icono de restablecimiento para volver al 100 %.

## Recuperación de biblioteca (A01), incluida en 0.3.18

Si el principal contiene datos incompatibles, se intenta el respaldo antes de mostrar la biblioteca. Un guardado posterior conserva el archivo rechazado junto a los originales, como `library.json.rejected` (o con sufijo numérico), y no lo coloca sobre el respaldo válido.

Si ninguna copia sirve, aparece «No se pudo recuperar la biblioteca guardada. El guardado está bloqueado para conservar los archivos originales.» Cambiar ajustes o seleccionar de nuevo la carpeta no desbloquea ese guardado: se requiere recuperar una copia válida por separado. No borres ni sustituyas esos archivos para probarlo con tu biblioteca real. Esta corrección no añade una pantalla de reparación ni modifica archivos musicales.

Comprobación reproducible con datos sintéticos:

```sh
flutter test --no-pub --reporter expanded --concurrency=1 test/library_recovery_test.dart test/core_test.dart
```

[Pruebas y límites de la entrega](releases/PRUEBAS-0.3.20.md).

En la edición Android de GitHub, **Actualizar** descarga la nueva versión. **Más tarde** cierra el aviso y **Cancelar descarga** elimina la descarga parcial. Cuando RP comprueba el SHA-256, pulsa **Guardar APK**, elige la carpeta y abre el archivo desde Archivos.
