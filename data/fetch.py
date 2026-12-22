#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
# SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
"""Compare data/text/mills.tsv with the 2 published scans it was merged from (needs the network).

  python3 data/fetch.py

The text cannot be rebuilt by a script: where the 2 scans differ, the reading that is a word was kept, and some names were
corrected by hand. So this script measures: how many of the text's runs of 3 words stand in at least 1 of the scans.
It fails when a stanza has fewer than 4 of 5 of its runs there, or the whole text fewer than 97 of 100.
"""
import re
import sys
import urllib.request
from pathlib import Path

TEXT = Path(__file__).resolve().parent / "text" / "mills.tsv"
SCANS = [f"https://archive.org/download/{i}/{i}_djvu.txt" for i in ("zendavesta03darm", "mlbd.zendavestasacredvo0000vol-31.unse")]


def runs(text: str) -> list:
    words = re.findall(r"[a-z]+", text.lower())
    return list(zip(words, words[1:], words[2:]))


def main() -> int:
    scans = set()
    for url in SCANS:
        with urllib.request.urlopen(urllib.request.Request(url, headers={"User-Agent": "text-check/1.0"}), timeout=120) as r:
            scans |= set(runs(r.read().decode("utf-8")))
    found = total = 0
    low = []
    for line in TEXT.read_text(encoding="utf-8").splitlines():
        ref, text = line.split("\t")
        mine = runs(text)
        here = sum(run in scans for run in mine)
        found, total = found + here, total + len(mine)
        if here * 5 < len(mine) * 4:
            low.append(ref)
    ok = not low and found * 100 >= total * 97
    print("✅" if ok else "❌", f"{found} of {total} runs of 3 words stand in the scans", f"(too few in {', '.join(low)})" if low else "")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
