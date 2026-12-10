import ArcCheck
import ArcData

set_option maxRecDepth 100000

/-! Kernel checks for the (600,21)-arc in PG(2,31): `headOK` and one
`rowOK` per a < 31, each a separate declaration. -/

namespace ArcData

theorem head_600_21_31 : ArcCheck.headOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 = true := by
  decide +kernel

theorem row_600_21_31_0 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 0 = true := by
  decide +kernel

theorem row_600_21_31_1 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 1 = true := by
  decide +kernel

theorem row_600_21_31_2 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 2 = true := by
  decide +kernel

theorem row_600_21_31_3 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 3 = true := by
  decide +kernel

theorem row_600_21_31_4 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 4 = true := by
  decide +kernel

theorem row_600_21_31_5 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 5 = true := by
  decide +kernel

theorem row_600_21_31_6 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 6 = true := by
  decide +kernel

theorem row_600_21_31_7 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 7 = true := by
  decide +kernel

theorem row_600_21_31_8 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 8 = true := by
  decide +kernel

theorem row_600_21_31_9 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 9 = true := by
  decide +kernel

theorem row_600_21_31_10 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 10 = true := by
  decide +kernel

theorem row_600_21_31_11 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 11 = true := by
  decide +kernel

theorem row_600_21_31_12 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 12 = true := by
  decide +kernel

theorem row_600_21_31_13 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 13 = true := by
  decide +kernel

theorem row_600_21_31_14 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 14 = true := by
  decide +kernel

theorem row_600_21_31_15 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 15 = true := by
  decide +kernel

theorem row_600_21_31_16 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 16 = true := by
  decide +kernel

theorem row_600_21_31_17 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 17 = true := by
  decide +kernel

theorem row_600_21_31_18 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 18 = true := by
  decide +kernel

theorem row_600_21_31_19 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 19 = true := by
  decide +kernel

theorem row_600_21_31_20 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 20 = true := by
  decide +kernel

theorem row_600_21_31_21 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 21 = true := by
  decide +kernel

theorem row_600_21_31_22 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 22 = true := by
  decide +kernel

theorem row_600_21_31_23 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 23 = true := by
  decide +kernel

theorem row_600_21_31_24 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 24 = true := by
  decide +kernel

theorem row_600_21_31_25 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 25 = true := by
  decide +kernel

theorem row_600_21_31_26 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 26 = true := by
  decide +kernel

theorem row_600_21_31_27 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 27 = true := by
  decide +kernel

theorem row_600_21_31_28 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 28 = true := by
  decide +kernel

theorem row_600_21_31_29 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 29 = true := by
  decide +kernel

theorem row_600_21_31_30 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 30 = true := by
  decide +kernel

theorem rows_600_21_31 : ∀ a, a < 31 → ArcCheck.rowOK (ArcCheck.dotP 31) 31 21 ArcData.arc_600_21_31 a = true := by
  intro a ha
  match a with
  | 0 => exact row_600_21_31_0
  | 1 => exact row_600_21_31_1
  | 2 => exact row_600_21_31_2
  | 3 => exact row_600_21_31_3
  | 4 => exact row_600_21_31_4
  | 5 => exact row_600_21_31_5
  | 6 => exact row_600_21_31_6
  | 7 => exact row_600_21_31_7
  | 8 => exact row_600_21_31_8
  | 9 => exact row_600_21_31_9
  | 10 => exact row_600_21_31_10
  | 11 => exact row_600_21_31_11
  | 12 => exact row_600_21_31_12
  | 13 => exact row_600_21_31_13
  | 14 => exact row_600_21_31_14
  | 15 => exact row_600_21_31_15
  | 16 => exact row_600_21_31_16
  | 17 => exact row_600_21_31_17
  | 18 => exact row_600_21_31_18
  | 19 => exact row_600_21_31_19
  | 20 => exact row_600_21_31_20
  | 21 => exact row_600_21_31_21
  | 22 => exact row_600_21_31_22
  | 23 => exact row_600_21_31_23
  | 24 => exact row_600_21_31_24
  | 25 => exact row_600_21_31_25
  | 26 => exact row_600_21_31_26
  | 27 => exact row_600_21_31_27
  | 28 => exact row_600_21_31_28
  | 29 => exact row_600_21_31_29
  | 30 => exact row_600_21_31_30
  | _ + 31 => omega

end ArcData
