#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "$0")/cybersecurity" && pwd)"
VER="${1:-$(date +%Y%m%d-%H%M%S)}"

printf '{"v":"%s"}\n' "$VER" > "$DIR/version.json"

python3 - "$DIR" "$VER" <<'EOF'
import pathlib, re, sys

root = pathlib.Path(sys.argv[1])
ver = sys.argv[2]
pattern = re.compile(r'(assets/(?:style\.css|search-index\.js|app\.js))(?:\?v=[^"\']*)?')
footer_pattern = re.compile(r'(<footer>CyberPath · v)[^·<]+( · )')

count = 0
for p in sorted(root.rglob("*.html")):
    txt = p.read_text()
    new_txt = pattern.sub(rf'\1?v={ver}', txt)
    new_txt = footer_pattern.sub(rf'\g<1>{ver}\g<2>', new_txt)
    if new_txt != txt:
        p.write_text(new_txt)
        count += 1

print(f"Updated version to {ver} in version.json and {count} HTML files.")
EOF
