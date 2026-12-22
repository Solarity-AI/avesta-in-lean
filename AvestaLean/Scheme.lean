/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
/-!
  The 12,000 years of the Bundahishn, in the translation of E. W. West (1880).
  Chapter 1 gives 4 periods of 3,000 years. Chapter 34 counts the same time in millennia named after the 12 signs of the zodiac.
-/
namespace AvestaLean

structure Period where
  years : Nat
  what  : String
  place : String

/-- The 4 periods. -/
def periods : List Period := [
  ⟨3000, "The creation is in a spiritual state: it does not think, move or have a body.", "1.8, 34.1"⟩,
  ⟨3000, "All goes by the will of Ohrmazd.", "1.20, 34.1"⟩,
  ⟨3000, "The wills of Ohrmazd and Ahriman are mixed.", "1.20, 34.2"⟩,
  ⟨3000, "The evil spirit is made powerless.", "1.20"⟩]

/-- The 12 signs in the order of chapter 2, section 2; each names 1 millennium. Chapter 34 names Cancer to Sagittarius. -/
def signs : List String :=
  ["Aries", "Taurus", "Gemini", "Cancer", "Leo", "Virgo", "Libra", "Scorpio", "Sagittarius", "Capricorn", "Aquarius", "Pisces"]

/-- The 1st year of the period with this number, counted from 1. -/
def periodStart (n : Nat) : Nat := ((periods.take (n - 1)).map (·.years)).sum + 1

/-- The 1st year of the millennium of a sign. -/
def signStart (s : String) : Nat := signs.idxOf s * 1000 + 1

/-- **The 2 counts of the Bundahishn agree**: 4 periods of 3,000 years and 12 millennia of 1,000 years both make 12,000 years,
    and the millennium of Libra, when chapter 34 lets the adversary come, opens in year 6,001 with period 3, when chapter 1
    lets the 2 wills mix. -/
theorem two_counts_agree :
    (periods.map (·.years)).sum = 12000 ∧ signs.length * 1000 = 12000 ∧ signStart "Libra" = 6001 ∧ periodStart 3 = 6001 := by
  decide +kernel

/-- The 9,000 years of conflict that the 2 spirits agree on are periods 2, 3 and 4. -/
theorem nine_thousand : ((periods.drop 1).map (·.years)).sum = 9000 := by decide +kernel

/-- Cancer, Leo and Virgo fill period 2, so 6,000 years are over when they are. -/
theorem before_libra :
    ["Cancer", "Leo", "Virgo"].map signStart = [3001, 4001, 5001] ∧ periodStart 2 = 3001 ∧ signStart "Virgo" + 999 = 6000 := by
  decide +kernel

end AvestaLean
