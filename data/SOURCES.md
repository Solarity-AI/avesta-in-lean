<!-- SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com> -->
<!-- SPDX-License-Identifier: LicenseRef-Solarity-AI-Use -->
# Sources

The text is pinned: `tools/ci.d/pins.sh` compares its SHA-256 hash with this page, and `tools/pin.py` compares it with `data/SHA256SUMS`.

| File | Text | Taken from | License | SHA-256 |
| --- | --- | --- | --- | --- |
| data/text/mills.tsv | The Gathas, English, L. H. Mills, The Zend-Avesta part III, Sacred Books of the East 31, Oxford, 1887, 238 stanzas | Internet Archive, [scan 1](https://archive.org/details/zendavesta03darm) and [scan 2](https://archive.org/details/mlbd.zendavestasacredvo0000vol-31.unse) | Public domain by age: printed in 1887, the translator died in 1918 | 34333b57dffd6bca6a4e6ccd77a4f36c880fbd7dabf22ba0ca72dd74f0eef1d9 |

How the text was made:

- The machine-read letters of 2 scans of the same book were merged word by word. Where they differ, the reading that is a known word was kept. No person has read the result against the print yet.

- `python3 data/fetch.py` downloads both scans and measures the text against them: 15,227 of its 15,624 runs of 3 words stand in at least 1 scan. The rest are the places that were corrected or where words were split.

- Known faults of the copy, found by comparing 21 stanzas with pictures of the print and by searching the rest for stray signs. The pinned text keeps them:

| Stanza | The pinned text has | The print has |
| --- | --- | --- |
| 30:6 | choice:i, since | choice, since (page 31) |
| 48:4 | struggle a; for | struggle; for (page 155) |
| 49:2 | for that i Bendva's | for that Bendva's (pages 162 and 163) |
| 51:5 | con-trolling | controlling (page 180) |
| 51:11 | assembly", it is | assembly, it is (page 182) |
| 33:1 | the Kine and named | the Kine, and named (page 72) |
| 33:4 | arrogance and that | arrogance, and that (page 73) |
| 44:5 | the darkness Who | the darkness? Who (page 114) |
| 48:5 | be given and may | be given, and may (page 156) |

- Stanzas 49:10 and 49:11 were read from a picture of page 167, because the merge had cut them off with the footnotes.

- Names whose italic letters came out garbled are set in plain letters, such as Zarathustra, Vistaspa and Frashaostra. Accents, page heads and footnotes are left out.

- Each stanza is 1 line, `yasna <chapter>:<stanza>`, a tab, then the text. The chapters are those of the Yasna: 28 to 34, 43 to 51 and 53.

- Mills counts the opening blessing of chapter 28 as number 1. It is left out, so his numbers 2 to 12 are stanzas 1 to 11 here. He prints stanza 49:12 at the head of chapter 50; it stands under 49:12 here.

- Speaker names that Mills prints above a stanza in chapters 29 and 53, such as "Ahura speaks.", open the stanza they belong to.

- 2 lines printed before stanza 1 are left out: the sentence Mills adds in brackets in chapter 32, and "Homage to you, O Sacred Gathas!" in chapter 29.

## The Avestan text

No Avestan text that this repo may republish was found on 2026-12-21, so the English stands alone.

| Text | Why it is not here |
| --- | --- |
| [TITUS](https://titus.uni-frankfurt.de/texte/etcs/iran/airan/avesta/avest.htm) | It may not be republished without written permission |
| [Wikisource, Avesta/Yasna](https://wikisource.org/wiki/Avesta/Yasna) | It names a free license, but its wording matches TITUS down to stray footnote numbers |
| [Corpus Avesticum Berolinense](https://cab.geschkult.fu-berlin.de/exist/apps/cab/pages/misc/disclaimer.html) ([archived copy](https://web.archive.org/web/20260117121307/https://cab.geschkult.fu-berlin.de/exist/apps/cab/pages/misc/disclaimer.html)) | Non-commercial use only (CC BY-NC-SA 4.0), as read on 2026-12-21. On 2026-12-22 the page did not open; the archived copy names no license and says that current copyright law applies |
| [UD_Avestan-Old](https://github.com/UniversalDependencies/UD_Avestan-Old), chapters 28 and 29 | Its own license is free, but it takes its text from the Berlin corpus above |
| [Geldner's edition, 1886 to 1896](https://archive.org/details/avestasacredbook03geld_269) | Free by age, but only pictures of pages in Avestan script; it would have to be typed |

## The numbers in the proofs

| Numbers | Taken from |
| --- | --- |
| The 5 groups, and the lines and syllables of a stanza | [Gathas, Wikipedia](https://en.wikipedia.org/wiki/Gathas). It counts 897 lines in all; its own pattern makes 896 |
| The rules of the 3 calendars and their new years | [avesta.org](https://www.avesta.org/zcal.html), [Zoroastrian calendar, Wikipedia](https://en.wikipedia.org/wiki/Zoroastrian_calendar), [Office Holidays](https://www.officeholidays.com/holidays/india/parsi-new-year) for 15 August 2026, [RE:ONLINE](https://www.reonline.org.uk/festivals-calendar/navroze-no-ruz-2/) for 16 July 2026 (listed there as Kadmi, another name of Qadimi; the same page also lists 15 August as Kadmi, and the words beside it describe the Shahanshahi new year) |
| The 12,000 years and the order of the signs | [Bundahishn](https://www.avesta.org/mp/bundahis.html), translated by E. W. West, Sacred Books of the East 5, 1880, chapters 1, 2, 3 and 34 |

Readings are our own paraphrases; each names its source and links to it in `data/readings/`.
