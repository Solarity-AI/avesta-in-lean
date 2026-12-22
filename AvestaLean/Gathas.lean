/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import AvestaLean.generated.Texts
/-!
  The Gathas are 17 hymns of the Yasna, kept in 5 groups that are named after their opening words.
  Each group has its own stanza. Lean counts the stanzas of the pinned text; the lines of a stanza are the scholars' numbers.
-/
namespace AvestaLean
open Scripture

structure Gatha where
  name   : String
  /-- The chapters of the Yasna that belong to it. -/
  hymns  : List Nat
  /-- Lines in 1 stanza, as handbooks describe its meter. -/
  lines  : Nat
  /-- Syllables of a line, as handbooks describe its meter. -/
  meter  : String

/-- The 5 Gathas in the order of the Yasna. -/
def gathas : List Gatha := [
  ⟨"Ahunavaiti", [28, 29, 30, 31, 32, 33, 34], 3, "16 (7 + 9)"⟩,
  ⟨"Ushtavaiti", [43, 44, 45, 46], 5, "11 (4 + 7)"⟩,
  ⟨"Spenta Mainyu", [47, 48, 49, 50], 4, "11 (4 + 7)"⟩,
  ⟨"Vohu Khshathra", [51], 3, "14 (7 + 7)"⟩,
  ⟨"Vahishtoishti", [53], 4, "12, 12, 19, 19"⟩]

/-- The stanzas of each chapter of the Yasna in the pinned text; 0 for a chapter that is not a Gatha. -/
def stanzas : List Nat := (textMills.books.headD []).map (·.verses.length)

/-- The stanzas of 1 Gatha in the pinned text. -/
def Gatha.count (g : Gatha) : Nat := (g.hymns.map fun h => stanzas.getD (h - 1) 0).sum

/-- **17 hymns in 5 Gathas**: they have 100, 66, 41, 22 and 9 stanzas, 238 together. -/
theorem five_gathas :
    gathas.map Gatha.count = [100, 66, 41, 22, 9] ∧ (gathas.map Gatha.count).sum = 238 ∧
    (gathas.flatMap (·.hymns)).length = 17 := by decide +kernel

/-- The 17 hymns are all the chapters of the pinned text that hold stanzas: none is missing and none is counted twice. -/
theorem no_hymn_left :
    gathas.flatMap (·.hymns) = (stanzas.zipIdx 1).filterMap fun p => if p.1 = 0 then none else some p.2 := by decide +kernel

/-- Each Gatha has fewer stanzas than the one before it. -/
theorem longest_first : (gathas.map Gatha.count).Pairwise (· > ·) := by decide +kernel

/-- With the scholars' 3, 5, 4, 3 and 4 lines for 1 stanza, the 238 stanzas make 896 lines. -/
theorem lines_by_pattern : (gathas.map fun g => g.count * g.lines) = [300, 330, 164, 66, 36] ∧
    (gathas.map fun g => g.count * g.lines).sum = 896 := by decide +kernel

end AvestaLean
