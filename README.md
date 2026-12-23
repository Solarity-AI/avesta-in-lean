<p align="center"><a href="https://solarityai.com"><img src="docs/assets/solarity-ai-logo.png" alt="Solarity AI" height="44"></a></p>

# Avesta in Lean

**Live demo:** https://solarity-ai.github.io/avesta-in-lean/

The 238 stanzas of the Gathas, the oldest hymns of the Avesta, in the English of L. H. Mills (1887), merged from 2 scans of the book and pinned by hash, with facts that Lean 4 (a proof language in which a machine checks every step) proves about the 5 Gathas, the 3 Zoroastrian calendars and the 12,000 years of the Bundahishn. Beside them, 42 cited readings from Pahlavi commentaries, Parsi priests and scholars, and Western philology on 7 topics.

> ⚠ **Draft, not yet checked by scholars.** Readings are paraphrases of their sources, shown with no verdict.

> **English only for now.** Every machine-readable Avestan text we found forbids republishing, allows non-commercial use only, or has an unclear license. [data/SOURCES.md](data/SOURCES.md) lists them.

## Start

```sh
git clone https://github.com/Solarity-AI/avesta-in-lean && cd avesta-in-lean && bash start.sh
```

It builds the proofs and runs every check. `bash start.sh --serve` also shows the site at http://localhost:8000. You need git, Python 3.9 or newer, and Lean ([elan](https://github.com/leanprover/elan); `start.sh` prints the install line when it is missing).

## The 3 headline proofs

1. **The 5 Gathas.** The 17 hymns stand in 5 groups of 100, 66, 41, 22 and 9 stanzas, 238 together, counted from the pinned text. [Gathas.lean](AvestaLean/Gathas.lean)

2. **30 days apart.** By the rules in use today, a date of the Shahanshahi calendar falls exactly 30 days after the same date of the Qadimi calendar, in every year from year 1 on. The new years of 2026 come out as published. [Calendars.lean](AvestaLean/Calendars.lean)

3. **12,000 years.** The Bundahishn counts the time of the world in 2 ways, in 4 periods and in 12 millennia. Both make 12,000 years, and the millennium of Libra opens with period 3 in year 6,001. [Scheme.lean](AvestaLean/Scheme.lean)

## What is proven, and what is not

<!-- claims:start -->
| Claim | Theorem | File | State |
| --- | --- | --- | --- |
| The 17 hymns of the Gathas stand in 5 groups of 100, 66, 41, 22 and 9 stanzas, 238 together, counted from the pinned text | `five_gathas` | [AvestaLean/Gathas.lean](AvestaLean/Gathas.lean) | proven |
| By the rules in use today, a date of the Shahanshahi calendar falls exactly 30 days after the same date of the Qadimi calendar, in every year from year 1 on | `thirty_days_apart` | [AvestaLean/Calendars.lean](AvestaLean/Calendars.lean) | proven |
| The 2 counts of the Bundahishn agree: 4 periods of 3,000 years and 12 millennia both make 12,000 years, and the millennium of Libra opens with period 3 in year 6,001 | `two_counts_agree` | [AvestaLean/Scheme.lean](AvestaLean/Scheme.lean) | proven |

| Claim | Why | State |
| --- | --- | --- |
| Which school reads the text rightly | Readings are shown side by side, with no verdict | not proven |
| That the Avestan stanzas fit their line pattern | It needs the Avestan text, and none with a free license was found; the lines and syllables are the numbers scholars give, and the page they come from counts 897 lines in all, not 896 | not proven |
| That the 5 groups are the right division | The groups are the traditional ones; Lean counts what stands in them | not proven |
| That the pinned English is free of scanning errors | It was merged from the scans of 2 prints; data/SOURCES.md says how, and names the 5 stray signs and 4 lost marks found so far | not proven |
| Which of the 3 calendars is the right one | Communities keep different calendars; Lean checks the rule of each | not proven |
| Which day of the season the ancient calendar began on | The rules here are the ones in use today, carried back without change | not proven |
| That the Bundahishn names all 12 millennia | Chapter 34 names 6 of them, Cancer to Sagittarius; the other 6 are filled in from the order of the signs in chapter 2 | not proven |
| That the world lasts 12,000 years | Lean adds up the numbers of the book, not the history of the world | not proven |
| That Zarathustra composed the hymns, or when he lived | Lean checks the pinned edition, not the past | not proven |
| That a paraphrase matches its source | Lean cannot read the source; each reading links to it and waits for a 2nd reader | not proven |

All 15 claims with their proofs: [docs/what-is-proven.md](docs/what-is-proven.md).
<!-- claims:end -->

## The readings

7 topics: truth, choice, fire, purity, kingship, the dead, and the end of time. Each topic holds readings from all 3 schools, in our own words, with a link to the source. Where 2 readings seem to disagree, the site shows an "apparent tension" and picks no side.

`lake exe scripture text mills` prints the text as Lean holds it.

## What is inside

| Part | Where |
| --- | --- |
| The pinned text, its hash, its license and the Avestan texts we could not use | [data/SOURCES.md](data/SOURCES.md) |
| The readings | [data/readings](data/readings) |
| The proofs | [AvestaLean](AvestaLean) |
| The checks CI runs | [tools/ci.sh](tools/ci.sh) |
| The site | [docs](docs), served by GitHub Pages |

The shared parts come from [scripture-in-lean-template](https://github.com/Solarity-AI/scripture-in-lean-template).

## License

Free to download and use, personally or inside your organization, under the [Solarity AI Use License](LICENSE). Selling, redistributing or publishing modified versions needs written permission from Solarity AI LLC.

The pinned text keeps its own terms, listed in [data/SOURCES.md](data/SOURCES.md).

---
Made by [Solarity AI](https://solarityai.com) · Always Better.
© 2026 Solarity AI LLC. Solarity AI™ and the Solarity AI logo are trademarks of Solarity AI LLC. Free to use under the [Solarity AI Use License](LICENSE); see [TRADEMARKS.md](TRADEMARKS.md).
