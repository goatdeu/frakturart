#!/usr/bin/env bash
# Rebuilds the subset WOFF fonts in fonts/ from the Google Fonts sources.
# Needs: curl, python3 with fonttools  (pip install fonttools brotli)
set -euo pipefail
cd "$(dirname "$0")/.."
TMP=$(mktemp -d)
G=https://raw.githubusercontent.com/google/fonts/main/ofl
fetch(){ curl -sfL -o "$TMP/$2.ttf" "$G/$1"; }
fetch unifrakturmaguntia/UnifrakturMaguntia-Book.ttf UnifrakturMaguntia-Book
fetch unifrakturcook/UnifrakturCook-Bold.ttf        UnifrakturCook-Bold
fetch pirataone/PirataOne-Regular.ttf               PirataOne-Regular
fetch newrocker/NewRocker-Regular.ttf               NewRocker-Regular
fetch fruktur/Fruktur-Regular.ttf                   Fruktur-Regular
fetch germaniaone/GermaniaOne-Regular.ttf           GermaniaOne-Regular
fetch jacquard24/Jacquard24-Regular.ttf             Jacquard24-Regular
fetch jacquardabastarda9/JacquardaBastarda9-Regular.ttf JacquardaBastarda9-Regular
fetch "grenzegotisch/GrenzeGotisch%5Bwght%5D.ttf"   GrenzeGotisch.var
fetch "texturina/Texturina%5Bopsz,wght%5D.ttf"      Texturina.var
# variable fonts -> one static instance each
fonttools varLib.instancer "$TMP/GrenzeGotisch.var.ttf" wght=600 -o "$TMP/GrenzeGotisch.ttf" -q
fonttools varLib.instancer "$TMP/Texturina.var.ttf" wght=500 opsz=72 -o "$TMP/Texturina.ttf" -q
rm "$TMP"/*.var.ttf
# subset to Latin + Latin Extended-A (long s, umlauts) and keep all OpenType features (ligatures)
for f in "$TMP"/*.ttf; do
  pyftsubset "$f" --unicodes="U+0020-007E,U+00A0-017F,U+2010-2027,U+2030-203A,U+20AC,U+2E17,U+A75B" \
    --layout-features='*' --flavor=woff --output-file="fonts/$(basename "${f%.ttf}").woff"
done
rm -rf "$TMP"
echo "Fonts rebuilt in fonts/"
