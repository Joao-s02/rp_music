# Política de marca de RP Music

Esta política cubre el nombre RP Music y los iconos Original, Navidad y Monocromo, incluidas sus imágenes maestras en `assets/branding/` y sus derivados de plataforma. El icono Original se generó con IA a partir de un boceto dibujado a mano por el autor. El autor proporcionó las imágenes de Navidad y Monocromo para el selector.

Puedes usar el nombre y el logotipo para identificar, compilar y redistribuir una versión oficial sin modificaciones. También puedes mencionar RP Music de forma descriptiva para indicar la procedencia de tu versión.

Si distribuyes una versión modificada, usa un nombre e icono propios y preséntala como una versión independiente. Evita sugerir que el proyecto la publica, avala o mantiene. Esta política se aplica a la identidad visual y respeta los derechos que concede la licencia del código.

Para cambiar el icono Original y sus derivados, ejecuta `python tools/branding/generar_iconos.py ruta/al/icono.png` con Pillow y un PNG cuadrado propio. Para sustituir Navidad y Monocromo en tu copia, ejecuta el mismo comando con `--alternate christmas` y `--alternate monochrome` respectivamente, usando tus propias imágenes. Ajusta también el nombre visible de la aplicación y el identificador de Android si quieres instalar tu versión junto a la oficial.
