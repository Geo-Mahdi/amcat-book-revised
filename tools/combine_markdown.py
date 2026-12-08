"""Join the book chapters into one Quarto file for a single Markdown output.
Usage: combine_markdown.py SOURCE_DIR OUT_DIR"""
import os, re, sys
src, out = sys.argv[1], sys.argv[2]
os.makedirs(out, exist_ok=True)
order = ['index.qmd', '01._why-amcat.qmd', '02._getting-started.qmd', '03._storage.qmd', '04._sharing.qmd',
         '05._presentation.qmd', '06._searching.qmd', '07._addon-annotation.qmd', '08._addon-pp-ml.qmd', 'about.qmd']
parts = ['---\ntitle: "The AmCAT book"\nsubtitle: "Revised for AmCAT 4.2.11, the last Elasticsearch release"\n'
         'author: "AmCAT team"\ntoc: true\ntoc-depth: 2\n---\n']
for f in order:
    t = open(os.path.join(src, f)).read()
    title = None
    m = re.match(r'^---\n(.*?)\n---\n', t, re.S)
    if m:
        tm = re.search(r'^title:\s*"?(.*?)"?\s*$', m.group(1), re.M)
        title = tm.group(1) if tm else None
        t = t[m.end():]
    if f == 'index.qmd':
        title = 'Welcome'
    t = re.sub(r'^(#+) ', lambda mm: '#' + mm.group(1) + ' ', t, flags=re.M)
    parts.append(('# ' + title + '\n\n' if title else '') + t)
open(os.path.join(out, 'amcat-book.qmd'), 'w').write('\n\n'.join(parts))
