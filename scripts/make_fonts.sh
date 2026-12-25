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
# UnifrakturCook, Germania One and Pirata One contain ligature glyphs that no OpenType feature points to,
# so the subsetter would drop them. Keep them by name; the app finds them through their glyph names.
LIGS=c_h,c_k,t_z,t_t,f_f,f_i,f_l,f_t,f_j,f_f_i,f_f_t,longs_t,longs_longs,longs_i,longs_l,longs_k,longs_h,longs_c_h,longs_longs_i,longs_longs_l,longs_longs_k,longs_longs_t
# subset to Latin + Latin Extended-A (long s, umlauts) and keep all OpenType features (ligatures)
for f in "$TMP"/*.ttf; do
  pyftsubset "$f" --unicodes="U+0020-007E,U+00A0-017F,U+2010-2027,U+2030-203A,U+20AC,U+2E17,U+A75B" \
    --glyphs="$LIGS" --ignore-missing-glyphs --glyph-names \
    --layout-features='*' --flavor=woff --output-file="fonts/$(basename "${f%.ttf}").woff"
done
# interface fonts (Alegreya for reading, Alegreya Sans for controls)
mkdir -p "$TMP/ui" fonts/ui
ui(){ curl -sfL -o "$TMP/ui/$2.ttf" "$G/$1"; }
ui alegreyasans/AlegreyaSans-Regular.ttf  AlegreyaSans-400
ui alegreyasans/AlegreyaSans-Medium.ttf   AlegreyaSans-500
ui alegreyasans/AlegreyaSans-Bold.ttf     AlegreyaSans-700
ui "alegreya/Alegreya%5Bwght%5D.ttf"        Alegreya.var
ui "alegreya/Alegreya-Italic%5Bwght%5D.ttf" AlegreyaItalic.var
fonttools varLib.instancer "$TMP/ui/Alegreya.var.ttf" wght=400 -o "$TMP/ui/Alegreya-400.ttf" -q
fonttools varLib.instancer "$TMP/ui/Alegreya.var.ttf" wght=700 -o "$TMP/ui/Alegreya-700.ttf" -q
fonttools varLib.instancer "$TMP/ui/AlegreyaItalic.var.ttf" wght=400 -o "$TMP/ui/Alegreya-400i.ttf" -q
rm "$TMP"/ui/*.var.ttf
for f in "$TMP"/ui/*.ttf; do
  pyftsubset "$f" --unicodes="U+0020-007E,U+00A0-017F,U+2010-2027,U+2030-203A,U+20AC,U+2212,U+2248" \
    --layout-features='kern,mark,mkmk,ccmp,locl,liga,lnum,pnum,tnum,onum' --flavor=woff2 --output-file="fonts/ui/$(basename "${f%.ttf}").woff2"
done
curl -sfL -o fonts/licenses/alegreya-OFL.txt "$G/alegreya/OFL.txt"
curl -sfL -o fonts/licenses/alegreyasans-OFL.txt "$G/alegreyasans/OFL.txt"
rm -rf "$TMP"
echo "Fonts rebuilt in fonts/"
