/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import Scripture.Calendar.Print
/-!
  The 3 Zoroastrian calendars: 12 months of 30 days, then the 5 Gatha days.
  Shahanshahi and Qadimi have no leap day; Fasli takes the leap days of the Gregorian calendar.
-/
namespace AvestaLean
open Scripture Scripture.Calendar

/-- **30 days apart, in every year from year 1 on**: by the rules in use today, a date of the Shahanshahi calendar
    falls exactly 30 days after the same date of the Qadimi calendar. -/
theorem thirty_days_apart (year month day : Nat) (h : 1 ≤ year) :
    shahanshahi.toDay ⟨year, month, day⟩ = qadimi.toDay ⟨year, month, day⟩ + 30 := shahanshahi_offset _ h

/-- By the rule in use today, the Fasli new year is 21 March of the Gregorian calendar in every year. -/
theorem fasli_new_year (year : Nat) : fasli.toDay ⟨year, 1, 1⟩ = gregorian.toDay ⟨year + 630, 3, 21⟩ := by
  simp only [Cal.toDay, fasli, gregorian, romanMonths, zoroastrianMonths, before]
  cases Gregorian.leap (year + 630) <;> simp

/-- With no leap day, 1 round through the seasons of the Julian calendar takes 1,461 years of 365 days: they are as long
    as 1,460 Julian years. -/
theorem once_around (year : Nat) (h : 1 ≤ year) :
    qadimi.start (year + 1461) = qadimi.start year + 1461 * 365 ∧
    julian.start (year + 1460) = julian.start year + 1461 * 365 := by
  constructor
  · simp only [qadimi, plain365]; omega
  · simp only [julian, Julian.start]; omega

/-- The published new years of 2026: 16 July (Qadimi), 15 August (Shahanshahi) and 21 March (Fasli). -/
theorem new_years_2026 :
    [qadimi, shahanshahi, fasli].map (fun c => gregorian.ofDay (c.toDay ⟨1396, 1, 1⟩)) =
      [⟨2026, 7, 16⟩, ⟨2026, 8, 15⟩, ⟨2026, 3, 21⟩] := by decide +kernel

/-- A date and its day number name each other in all 3 calendars. -/
theorem dates_match (c : Cal) (_ : c ∈ [qadimi, shahanshahi, fasli]) (d : Date) (v : c.valid d = true) :
    c.ofDay (c.toDay d) = d := c.ofDay_toDay d v

/-- The new years from 1394 to 1403 of the Yazdegerdi era, as printed on the site. -/
def newYears : List (List String) :=
  (List.range' 1394 10).map fun y => toString y :: [fasli, qadimi, shahanshahi].map fun c => printed (c.toDay ⟨y, 1, 1⟩)

end AvestaLean
