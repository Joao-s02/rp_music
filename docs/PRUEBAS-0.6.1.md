# Pruebas de RP Music 0.6.1 Beta

El análisis Dart de la aplicación y de la prueba de recuperación de biblioteca pasó. Una prueba con el motor de Flutter simuló tres respuestas del proveedor de música durante el arranque. Con acceso inmediato se hizo una consulta. Con fallo temporal se recuperó la biblioteca en el segundo intento sin emitir el aviso. Con dos fallos se conservó la biblioteca anterior y se notificó el error.

Durante el desarrollo se comprobó con el motor Flutter la navegación de Liquid Glass, el minirreproductor, el menú de Biblioteca, la pantalla de Apariencia y el aviso de actualización. La descarga, cancelación y exportación del APK se probaron con transporte y plataforma simulados.

Pendiente en el Redmi Note 10S: instalar sobre la versión anterior, abrir por primera vez con el mismo origen de música y comprobar el escaneo y los gestos de Liquid Glass. Falta medir tiempos de fotograma en ese dispositivo y completar una actualización real guardando el APK desde Archivos.
