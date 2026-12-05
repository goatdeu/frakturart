#!/usr/bin/env python3
"""Build FRAKTURART into one self-contained file: dist/index.html

Inlines the vendor libraries (opentype.js, Clipper) and all fonts (as base64)
into src/index.html, so the result works offline and needs no server-side code.

Usage:  python3 build.py
"""
import base64, glob, json, os

ROOT = os.path.dirname(os.path.abspath(__file__))
p = lambda *a: os.path.join(ROOT, *a)

html = open(p('src', 'index.html'), encoding='utf-8').read()
ot = open(p('vendor', 'opentype.min.js'), encoding='utf-8').read()
cl = open(p('vendor', 'clipper.min.js'), encoding='utf-8').read()
for name, code in (('opentype', ot), ('clipper', cl)):
    assert '</script' not in code.lower(), f'{name} contains </script>'

fonts = {os.path.basename(f)[:-5]: base64.b64encode(open(f, 'rb').read()).decode()
         for f in sorted(glob.glob(p('fonts', '*.woff')))}

for marker in ('/*CLIPPER*/', '/*OPENTYPE*/', '/*FONTDATA*/'):
    assert html.count(marker) == 1, f'marker {marker} missing in src/index.html'
html = (html.replace('/*CLIPPER*/', cl, 1)
            .replace('/*OPENTYPE*/', ot, 1)
            .replace('/*FONTDATA*/', json.dumps(fonts), 1))

os.makedirs(p('dist'), exist_ok=True)
open(p('dist', 'index.html'), 'w', encoding='utf-8').write(html)
print(f'dist/index.html written ({len(html)//1024} KB, {len(fonts)} fonts)')
