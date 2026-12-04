## RP Music 0.7.1 Beta · Rendimiento y estabilidad

Esta actualización reduce el trabajo que hace RP Music mientras escuchas música y al abrir listas grandes.

- Las portadas grandes se liberan después de usarlas. Cuando falta memoria, RP vacía sus cachés de imágenes.
- Los colores dinámicos reutilizan el tema mientras sus colores y ajustes sigan iguales.
- Las listas y Mix diario reutilizan el índice de canciones. Las miniaturas se decodifican al tamaño que necesitan.
- El fundido consulta la posición con menos frecuencia cuando la transición está lejos y recupera la precisión al acercarse.
- El Mixer evita recalcular los picos de onda que ya alcanzaron el máximo.

El ahorro de memoria y batería depende del dispositivo y todavía no se ha cuantificado.

### Descargas

En Android elige el APK ARM64 si tu dispositivo es compatible o el universal si tienes dudas. Instálalo sobre la versión anterior. En Windows x64 cierra RP, extrae el ZIP completo y abre rp_music.exe.

Se incluyen las sumas SHA-256, las pruebas, la guía de uso y las fuentes correspondientes de RP Music, el Mixer y libmpv. El código propio se distribuye bajo GPL-3.0-or-later.
