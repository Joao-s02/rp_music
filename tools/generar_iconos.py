"""Deriva iconos de plataforma de la variante A aprobada. Requiere Pillow.

Ejecutar desde cualquier carpeta: python tools/generar_iconos.py
Para sustituir la marca, pasar la ruta de un PNG cuadrado como argumento.
Para regenerar una variante del selector, usar --alternate christmas o monochrome.
No regenera ni redibuja el diseño original.
"""
import argparse
from pathlib import Path
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
MASTER = ROOT / 'assets/branding/rp-music-variant-a.png'
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('source', nargs='?', type=Path)
parser.add_argument('--alternate', choices=['christmas', 'monochrome'])
options = parser.parse_args()
master = (
    MASTER.with_name(f'rp-music-{options.alternate}.png')
    if options.alternate else MASTER
)
source_path = options.source or master
with Image.open(source_path) as original:
    source = original.convert('RGB')
if source.width != source.height:
    parser.error('La imagen debe ser cuadrada.')
if source_path.resolve() != master:
    source.save(master)
resample = Image.Resampling.LANCZOS
suffix = f'_{options.alternate}' if options.alternate else ''
launcher = f'ic_launcher{suffix}'
background = source.getpixel((0, 0)) if options.alternate else '#10131a'

def save_icon(relative, size, safe=False):
    target = ROOT / relative
    target.parent.mkdir(parents=True, exist_ok=True)
    if safe:
        image = Image.new('RGB', (size, size), background)
        inner = round(size * 2 / 3)
        image.paste(source.resize((inner, inner), resample),
                    ((size - inner) // 2, (size - inner) // 2))
    else:
        image = source.resize((size, size), resample)
    image.save(target)
    with Image.open(target) as check:
        assert check.size == (size, size)
    return image

for density, size in [('mdpi', 48), ('hdpi', 72), ('xhdpi', 96),
                      ('xxhdpi', 144), ('xxxhdpi', 192)]:
    save_icon(f'android/app/src/main/res/mipmap-{density}/{launcher}.png', size)

# Android adaptive layers: extra margin protects RP and bars against mask crops.
save_icon(f'android/app/src/main/res/drawable-nodpi/{launcher}_foreground.png', 432, True)
ico = ROOT / f'windows/runner/resources/app_icon{suffix}.ico'
source.resize((256, 256), resample).save(
    ico, sizes=[(n, n) for n in [16, 24, 32, 48, 64, 128, 256]])
with Image.open(ico) as check:
    assert check.ico.sizes() == {(n, n) for n in [16, 24, 32, 48, 64, 128, 256]}
if options.alternate:
    res = ROOT / 'android/app/src/main/res'
    color = '#%02x%02x%02x' % background
    background_resource = res / 'values' / f'{launcher}_background.xml'
    background_resource.write_text(
        f'<resources>\n'
        f'    <color name="{launcher}_background">{color}</color>\n'
        f'</resources>\n',
        encoding='utf-8',
    )
    adaptive_icon = res / 'mipmap-anydpi-v26' / f'{launcher}.xml'
    adaptive_icon.write_text(
        '<?xml version="1.0" encoding="utf-8"?>\n'
        '<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">\n'
        f'    <background android:drawable="@color/{launcher}_background" />\n'
        f'    <foreground android:drawable="@drawable/{launcher}_foreground" />\n'
        '</adaptive-icon>\n',
        encoding='utf-8',
    )
else:
    for size in [192, 512]:
        save_icon(f'web/icons/Icon-{size}.png', size)
        save_icon(f'web/icons/Icon-maskable-{size}.png', size, True)
    save_icon('web/favicon.png', 32)
print(f'Iconos de {launcher} generados y verificados.')
