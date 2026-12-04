# RP Music 0.7.1 · Rendimiento

Versión beta 0.7.1+60.

- Android limita a 48 MiB la caché de imágenes decodificadas de Flutter. Las imágenes visibles, la GPU y el resto de la aplicación pueden consumir memoria adicional.
- Las portadas mayores de 8 MiB dejan de quedar retenidas por solicitudes completadas. Ante presión de memoria se vacían las cachés de biblioteca y se ignoran resultados antiguos para repoblarlas.
- Los temas claro y oscuro se reutilizan mientras sus entradas sigan iguales. Las listas ajustan la resolución de sus portadas y comparten el índice de pistas con Mix diario.
- Lejos de la transición el fundido comprueba la posición cada 500 ms. Vuelve a 50 ms antes de precargar y al iniciar una transición manual. Adelantar la pista provoca una comprobación inmediata.
- Rust omite muestras de bloques cuya onda ya alcanzó el máximo. Se descartó otra reducción por bloques porque no mejoró de forma consistente en Windows.
