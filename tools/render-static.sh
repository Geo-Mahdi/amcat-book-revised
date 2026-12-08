#!/usr/bin/env bash
# Render rendered/amcat-book.pdf (Typst, no LaTeX) and rendered/amcat-book.md (GitHub Markdown)
# without R or Python: code chunks are shown as plain code, hidden chunks are left out.
# Needs Quarto 1.4 or newer. Usage: tools/render-static.sh
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TMP="$(mktemp -d)"
cp -r "$ROOT"/. "$TMP"/ && rm -rf "$TMP/.git"
python3 -I "$ROOT/tools/strip_code_chunks.py" "$TMP"
# the package table in index.qmd needs R; replace its intro sentence
sed -i 's/^This version of the book was built with the following packages and versions:$/This version of the book describes AmCAT 4.2.11, the last release of AmCAT that uses Elasticsearch./' "$TMP/index.qmd"
sed -i 's/^  title: "amcat-book"/  title: "The AmCAT book"\n  subtitle: "Revised for AmCAT 4.2.11, the last Elasticsearch release"\n  author: "AmCAT team"/' "$TMP/_quarto.yml"
(cd "$TMP" && quarto render --to typst)
mkdir -p "$ROOT/rendered"
cp "$TMP/_book/The-AmCAT-book.pdf" "$ROOT/rendered/amcat-book.pdf"
python3 -I "$ROOT/tools/combine_markdown.py" "$TMP" "$TMP/md"
(cd "$TMP/md" && ln -s "$TMP/media" media && quarto render amcat-book.qmd --to gfm)
sed 's#(media/#(../media/#g; s#src="media/#src="../media/#g' "$TMP/md/amcat-book.md" > "$ROOT/rendered/amcat-book.md"
echo "Done: rendered/amcat-book.pdf and rendered/amcat-book.md"
