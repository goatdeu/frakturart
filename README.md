# FRAKTURART

**Blackletter & Fraktur studio in the browser.** You can type or hand-write calligraphy, print practice sheets measured in nib widths, and build interlaced blackletter logos. Everything exports as high-resolution PNG, print-ready PDF or clean vector SVG.

The app is a single HTML file. It has no server, no account and no tracking, and it works offline.

---

## Features

### Studio
- **Text blocks** in 10 free blackletter fonts: Fraktur, Koch's bold Fraktur, Textura and display faces.
  - Size, line height, letter spacing (Sperrsatz), word spacing and justified text.
  - Rotation and curved text along an arc.
  - Ink colour, gold, gradient, outline and drop shadow.
- **Authentic Fraktur typesetting**:
  - automatic long **ſ**;
  - ch / ck / tz / ſt ligatures (where the font has them), which stay joined in letter-spaced text as tradition requires;
  - `|` marks a compound boundary (`Haus|tür`), which forces a round s and stops letters joining across it.
- **Initials (Versalien):** a coloured first letter, or a 2–6-line drop initial that can be plain, gold, framed or reversed out of a filled square.
- **Starter designs:** a manuscript page, certificate, beer label and newspaper masthead to open and change.
- **Backgrounds:** parchment, aged parchment, vellum, cotton paper, slate, leather, plain colour or transparent.
- **Ink simulation:** rough edges, bleed and uneven ink texture.
- **Frames and ornaments:** single, double, rubric and Gothic frames; lozenge, cross, square and rosette corners; manuscript ruling lines.
- **Pen tool:** broad, pointed, brush and marker nibs.
  - The broad nib behaves like a real one: hairlines and thick strokes depend on direction and the nib angle.
  - Uses stylus pressure when available.
- **Stabiliser:** smoothing, lazy rope and post-smoothing.
- **Line tool:** straight broad-nib strokes. Shift snaps to 15° steps, and line ends snap to the guide lines.
- **Editable strokes:** select any stroke to change its nib, width, angle, colour or wobble afterwards, move it, or drag line ends.
- **Writing guides** in nib widths: x-height, ascender and descender rows, nib ladder, slant lines and pen-angle marks.

### Practice sheets
- A builder for printable sheets. Choose the style, nib (1.5–10 mm), pen angle, proportions, paper (A4, A5, US Letter) and layout.
- Drills drawn by the nib engine: zigzag, lozenge, minim, arches, broken o, i‑n‑o rhythm, ascenders and descenders.
- Letters, capitals, numerals, ligatures, words, pangrams or your own text as grey models that sit exactly on the guides.
- 31 ready-made sheets. Export as a 300 dpi **PDF at true size**, or open a sheet in the Studio and write on it with the digital pen.

### Logo & monogram
- Overlapping letters are **cut apart by a gap**, so they read as lying on top of each other.
- **Weaving:** *Auto-weave* finds every crossing and alternates over/under. In Weave mode, click a crossing to flip it.
- Per letter: font, size, position, rotation, stretch, slant, letter spacing, and colour / gold / outline.
- Solid or ring contour, badges (circle, oval, shield, square, diamond, banner) and text around a circle.
- **SVG export as real cut-out outlines.** It uses no masks or filters, so it opens cleanly in Affinity and Illustrator and works on cutters, engravers and embroidery software.

### References & history
- Font specimens you can try with your own words, and alphabet charts.
- A long-ſ converter (copy the result into Affinity or InDesign).
- Nib proportion tables and a Textura stroke primer.
- Fraktur typesetting rules, tools and materials, and a glossary.
- The four blackletter families compared by one letter, and a chart of when each was in use.
- A history from 12th-century Textualis to today.

---

## Use it

**Quickest way:** download [`dist/index.html`](dist/index.html) and open it in Chrome, Edge, Firefox or Safari. That's all.

Your work is saved automatically in the browser (localStorage). Use *Save project (.json)* to keep a copy or move it to another computer.

### Printing practice sheets
1. Open **Practice sheets**, choose or customise a sheet and click **Download PDF**.
2. In the print dialog choose **Actual size / 100%**, *not* "Fit to page". Otherwise the nib-width guides no longer match your pen.

---

## Project structure

```
src/index.html        the app source (HTML, CSS and JS in one file, with placeholders)
fonts/*.woff          subset fonts (Latin + long ſ + umlauts, all ligatures kept)
fonts/ui/*.woff2      interface fonts (Alegreya, Alegreya Sans)
fonts/licenses/       SIL Open Font License text for each font family
vendor/               opentype.js (MIT) and Clipper (Boost) with their licences
build.py              inlines vendor libraries and fonts into dist/index.html
scripts/make_fonts.sh rebuilds fonts/ from the Google Fonts sources
dist/index.html       the built, self-contained app (commit this after building)
index.html            forwards to dist/ (for GitHub Pages)
nginx.conf            compression and headers for the container
Dockerfile            nginx container for static hosting (e.g. Coolify)
```

## Edit and build

You need **Python 3** (no extra packages for the build).

```bash
# 1. edit the app
#    -> src/index.html

# 2. build the self-contained file
python3 build.py
#    -> dist/index.html

# 3. open dist/index.html in your browser to test
```

Do not edit `dist/index.html` by hand. It is overwritten on every build.

### Rebuilding the fonts (only if you add or change a font)
```bash
pip install fonttools brotli
./scripts/make_fonts.sh
python3 build.py
```
To add a font: add it to `scripts/make_fonts.sh`, add an entry to `FONT_META` in `src/index.html` (the `file` value is the WOFF file name without `.woff`), and put its OFL text in `fonts/licenses/`.

---

## Deploy

### Coolify (or any Docker host)
1. In Coolify: **+ New → Public/Private Repository** → choose `goatdeu/frakturart`.
2. Build pack: **Dockerfile** (it's in the repo root). Exposed port: **80**.
3. Add your domain and deploy.

The container is plain nginx serving `dist/index.html`, so remember to run `python3 build.py` and commit `dist/` before you deploy.

### GitHub Pages
Settings → Pages → *Deploy from a branch* → `main` / `/ (root)` → Save.
After a minute the app is live at `https://goatdeu.github.io/frakturart/`. The root `index.html` forwards to `dist/`.

---

## Licences

- **Fonts:** all fonts (ten blackletter faces and the interface fonts) are licensed under the **SIL Open Font License 1.1**. You can use them freely in your artwork, including commercially, and embed them. They may not be sold as fonts on their own. See [`fonts/licenses/`](fonts/licenses/) and [`THIRD_PARTY.md`](THIRD_PARTY.md).
- **opentype.js:** MIT, © Frederik De Bleser.
- **Clipper:** Boost Software License 1.0, © Angus Johnson.
- **FRAKTURART's own code:** © Martin Pitsch. No open-source licence has been chosen yet. Add a `LICENSE` file if you want others to reuse the code.

Artwork you create with FRAKTURART is yours.
