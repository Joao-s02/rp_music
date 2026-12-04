# Verificación de RP Music 0.7.1

El desarrollador aprobó la prueba del APK ARM64.


Dart sin incidencias en lib y test. Pasaron tres pruebas Rust y 31 pruebas seleccionadas de Flutter sobre caché, cola, estadísticas, Mix diario y funciones de 0.7.0. Se ejecutaron directamente con flutter_tester porque el entorno bloqueó la conexión local del ejecutor habitual. Se ajustó la prueba de Mix diario para desplazar la lista antes de comprobar una fila fuera de pantalla. Falta la suite completa.

En Windows, con 10.000 pistas sintéticas y una lista de 500, preparar 100 selecciones de cuatro pistas pasó de 417,09 ms a 0,33 ms de mediana en la última ejecución (cinco rondas tras calentamiento). Solo mide selección de datos en memoria. Excluye decodificación, disco y renderizado.

## Comparación en Android pendiente

En el mismo teléfono, compara compilaciones release con la misma biblioteca y brillo. Ejecuta `./tools/diagnostics/measure-android-memory.ps1 -Samples 90 -Seconds 5` en PowerShell con RP abierto y ADB conectado. Guarda cada CSV de `dist/memory` con su versión y escenario. El lector de PSS se probó con datos simulados. ADB no pudo iniciar en el entorno de desarrollo.

Registra un minuto en reposo, cambia 30 canciones con portadas grandes, abre y cierra el Mixer diez veces y deja estabilizar la memoria dos minutos. Repite con fondo difuminado y color dinámico por separado y juntos. Compara PSS inicial, pico y final. Mide batería y fluidez por separado. Comprueba también saltos cerca del fundido, reproducción en segundo plano y reapertura de listas.
