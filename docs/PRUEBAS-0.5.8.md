# Pruebas de RP Music 0.5.8 Beta

Se compiló la entrada de producción para Android universal, Android ARM64 y Windows x64 con la versión 0.5.8+54. En los APK se verificaron las arquitecturas, las firmas y los avisos legales. El análisis de Dart de los cambios de cola y estadísticas pasó. El ejecutor de Flutter no pudo establecer la conexión local para cargar las pruebas automatizadas de cola, estadísticas y biblioteca.

Comprobaciones funcionales pendientes en dispositivos:

1. Añadir nombre y foto en Ajustes → Perfil. Abrir Estadísticas y comprobar que el saludo se actualiza.
2. Revisar los tiempos de hoy, esta semana y este mes, las barras de hábitos y las dos rachas.
3. Guardar una copia de estadísticas, abrir el archivo desde otra instalación y comprobar los conteos y tiempos tras confirmar la restauración.
4. Cambiar entre carpeta y dispositivo, probar exclusiones y duración mínima y verificar que Biblioteca muestra el filtro de listas en una tarjeta inferior.
5. Activar y desactivar el candado de la cola. Reproducir hasta el final con ∞ encendido y apagado para comprobar ambos resultados.
