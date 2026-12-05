# Verificación de RP Music 0.7.2+61

## Pruebas funcionales

Pasaron 60 pruebas seleccionadas en Windows. Para repetirlas desde la raíz con las dependencias resueltas:

```powershell
flutter test --no-pub test/library_navigation_test.dart test/daily_mix_test.dart test/glass_search_test.dart test/glass_player_test.dart test/player_equalizer_test.dart test/lyrics_view_test.dart test/lyrics_player_0312_test.dart test/editable_queue_test.dart test/performance_cache_test.dart test/library_recovery_test.dart test/release_072_test.dart test/release_0311_test.dart
```

Se comprobaron la persistencia de categoría e historial, la búsqueda sin tildes, la apertura de artistas y álbumes, la navegación al soltar o cancelar, el retorno al inicio, la renovación del mix y la reversión de preferencias sin cambiar la cola. También se probó la suspensión y reanudación de eventos visuales de posición.

## Memoria de navegación

El ensayo usa Flutter en modo de pruebas, audio simulado y 1.000 pistas sintéticas. Cada ciclo abre Mix diario, Ajustes y Biblioteca con Liquid Glass. RSS mide memoria residente de todo el proceso de pruebas. Incluye Flutter, la máquina virtual y el propio ensayo. No permite estimar por sí sola la RAM de la aplicación distribuida.

```powershell
flutter test --no-pub --dart-define=RP_MEMORY_CYCLES=60 test/navigation_memory_test.dart
flutter test --no-pub --dart-define=RP_MEMORY_CYCLES=120 --dart-define=RP_SKIP_ART=true test/navigation_memory_test.dart
```

El primer ensayo pasó de 234,3 a 365,0 MiB entre los ciclos 1 y 60. Al omitir las lecturas de carátulas, pasó de 231,8 a 346,9 MiB en el ciclo 60 y a 423,0 MiB en el ciclo 120. Hubo 1.943 elementos montados en cada muestra del segundo ensayo. El crecimiento también aparece sin lecturas de imágenes.

### Comprobación del buscador de Ajustes

Una prueba adicional consultó el perfil de asignaciones de la máquina virtual después de solicitar recolección de basura. Se observó una ruta de retención a través del campo editable. Ahora Ajustes crea ese campo al tocar el buscador. En este recorrido se visita la pantalla sin escribir.

```powershell
flutter test --no-pub --enable-vmservice --dart-define=RP_MEMORY_CYCLES=40 --dart-define=RP_SKIP_ART=true --dart-define=RP_HEAP=true test/navigation_memory_test.dart
```

| Medida al terminar el ciclo 40 | Antes de diferir la edición | Después |
|---|---:|---:|
| Estados de Ajustes en memoria | 10 | 0 |
| Elementos con estado en memoria | 1.509 | 439 |
| Memoria usada del montón de Dart | 125,0 MiB | 112,8 MiB |
| RSS del proceso de prueba | 335,4 MiB | 328,2 MiB |

Son dos ejecuciones individuales con diagnóstico activo. La RSS siguió creciendo durante el ensayo. Queda por comprobar el comportamiento en uso prolongado con audio, portadas y edición real.

## Pendiente en equipos reales

En Windows, abrir la compilación de prueba y ejecutar:

```powershell
./tools/diagnostics/measure-windows-memory.ps1
```

El script registra aproximadamente una hora en CSV dentro de `dist/memory`. Incluye memoria residente, memoria privada comprometida, tiempo acumulado de CPU y manejadores. Se comprobó la escritura con dos muestras de PowerShell. Para comparar versiones, mantener las mismas canciones, escala y ventana. Registrar la hora de cada cambio entre biblioteca, letras, ecualizador y ventana minimizada. Volver periódicamente a la biblioteca y comparar el consumo tras el reposo. Revisar también la memoria gráfica por separado.

En Android, probar la vibración al cruzar destinos, el selector de salida, la pantalla apagada, los controles de notificación y la sincronización de letras al volver. Para medir PSS con ADB, usar `tools/diagnostics/measure-android-memory.ps1`.

Antes de publicar siguen pendientes las comprobaciones de paquetes, firmas, atribuciones y código fuente correspondiente.
