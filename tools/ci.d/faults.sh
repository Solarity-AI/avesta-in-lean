#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
# SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
# Every stray sign that the scan left in the pinned text is named in the table of known faults in data/SOURCES.md.
set -eu
exec python3 - <<'PY'
import re
import sys
from pathlib import Path

text = dict(l.split("\t", 1) for l in Path("data/text/mills.tsv").read_text(encoding="utf-8").split("\n") if "\t" in l)
rows = re.findall(r"^\| (\d+:\d+) \| (.+?) \| .+ \|$", Path("data/SOURCES.md").read_text(encoding="utf-8"), re.M)
# A letter alone, a footnote number read as "a", and a quotation mark: Mills prints none of them in the stanzas.
stray = re.compile(r"(?<![\w('’-])[b-z](?![\w'’-])|\ba(?=[;,.:!?)])|[\"“”]")
found = {k.split()[1] for k, t in text.items() if stray.search(t)}
bad = [f"{k}: a stray sign in the pinned text is not named" for k in sorted(found - {k for k, _ in rows})]
bad += [f"{k}: the pinned text has no '{said}'" for k, said in rows if said not in text.get(f"yasna {k}", "")]
for b in bad:
    print(f"❌ data/SOURCES.md: {b}")
if not bad:
    print(f"✅ {len(rows)} known faults of the copy are named, no other stray sign found")
sys.exit(1 if bad else 0)
PY
