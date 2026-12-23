/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import AvestaLean.generated.Topics
import AvestaLean.Calendars
import AvestaLean.Gathas
import AvestaLean.Scheme
/-! Everything the site shows. The numbers in the tables are computed by the code the theorems are about. -/
namespace AvestaLean
open Scripture

/-- 28 to 34, or 51 alone. -/
def hymnRange (hs : List Nat) : String :=
  if hs.length = 1 then toString (hs.headD 0) else s!"{hs.headD 0} to {hs.getLastD 0}"

def gathaTable : Table where
  id := "gathas"
  title := "The 5 Gathas"
  note := "Lean counts the stanzas of the pinned text. Lines and syllables are the pattern that scholars describe for the Avestan; this repo does not check them, because no Avestan text with a free license was found. The page the pattern comes from counts 897 lines in all, 1 more than the pattern makes."
  columns := ["Gatha", "Yasna", "Stanzas", "Lines in 1 stanza", "Syllables in 1 line"]
  rows := gathas.map (fun g => [g.name, hymnRange g.hymns, toString g.count, toString g.lines, g.meter])
    ++ [["Together", s!"{(gathas.flatMap (·.hymns)).length} hymns", toString (gathas.map Gatha.count).sum, s!"{(gathas.map fun g => g.count * g.lines).sum} lines in all", "4 patterns"]]

def calendarTable : Table where
  id := "new-years"
  title := "New year in the 3 calendars"
  note := "Shahanshahi and Qadimi have no leap day, so their new year moves 1 day earlier after each 29 February. By these rules they stay exactly 30 days apart. Fasli keeps its new year on 21 March."
  columns := ["Year", "Fasli", "Qadimi", "Shahanshahi"]
  rows := newYears

def schemeTable : Table where
  id := "scheme"
  title := "The 12,000 years of the Bundahishn"
  note := "The book gives the lengths; the year numbers are added up here. Places are chapters and sections in the translation of E. W. West, 1880."
  columns := ["Period", "Years", "Millennia", "What the book says", "Place"]
  rows := (List.range 4).map fun i =>
    let p := periods.getD i ⟨0, "", ""⟩
    let start := periodStart (i + 1)
    [toString (i + 1), s!"{start} to {start + p.years - 1}",
     ", ".intercalate (signs.filter fun s => start ≤ signStart s && signStart s < start + p.years), p.what, p.place]

def repo : Repo := { canon, texts, schools, topics, tables := [gathaTable, calendarTable, schemeTable] }

end AvestaLean
