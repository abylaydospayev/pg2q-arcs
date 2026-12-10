import ArcCheck
import ArcData

set_option maxRecDepth 100000

/-! Kernel checks for the (162,7)-arc in PG(2,31): `headOK` and one
`rowOK` per a < 31, each a separate declaration. -/

namespace ArcData

theorem head_162_7_31 : ArcCheck.headOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 = true := by
  decide +kernel

theorem row_162_7_31_0 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 0 = true := by
  decide +kernel

theorem row_162_7_31_1 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 1 = true := by
  decide +kernel

theorem row_162_7_31_2 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 2 = true := by
  decide +kernel

theorem row_162_7_31_3 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 3 = true := by
  decide +kernel

theorem row_162_7_31_4 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 4 = true := by
  decide +kernel

theorem row_162_7_31_5 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 5 = true := by
  decide +kernel

theorem row_162_7_31_6 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 6 = true := by
  decide +kernel

theorem row_162_7_31_7 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 7 = true := by
  decide +kernel

theorem row_162_7_31_8 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 8 = true := by
  decide +kernel

theorem row_162_7_31_9 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 9 = true := by
  decide +kernel

theorem row_162_7_31_10 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 10 = true := by
  decide +kernel

theorem row_162_7_31_11 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 11 = true := by
  decide +kernel

theorem row_162_7_31_12 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 12 = true := by
  decide +kernel

theorem row_162_7_31_13 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 13 = true := by
  decide +kernel

theorem row_162_7_31_14 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 14 = true := by
  decide +kernel

theorem row_162_7_31_15 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 15 = true := by
  decide +kernel

theorem row_162_7_31_16 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 16 = true := by
  decide +kernel

theorem row_162_7_31_17 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 17 = true := by
  decide +kernel

theorem row_162_7_31_18 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 18 = true := by
  decide +kernel

theorem row_162_7_31_19 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 19 = true := by
  decide +kernel

theorem row_162_7_31_20 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 20 = true := by
  decide +kernel

theorem row_162_7_31_21 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 21 = true := by
  decide +kernel

theorem row_162_7_31_22 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 22 = true := by
  decide +kernel

theorem row_162_7_31_23 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 23 = true := by
  decide +kernel

theorem row_162_7_31_24 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 24 = true := by
  decide +kernel

theorem row_162_7_31_25 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 25 = true := by
  decide +kernel

theorem row_162_7_31_26 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 26 = true := by
  decide +kernel

theorem row_162_7_31_27 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 27 = true := by
  decide +kernel

theorem row_162_7_31_28 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 28 = true := by
  decide +kernel

theorem row_162_7_31_29 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 29 = true := by
  decide +kernel

theorem row_162_7_31_30 : ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 30 = true := by
  decide +kernel

theorem rows_162_7_31 : ∀ a, a < 31 → ArcCheck.rowOK (ArcCheck.dotP 31) 31 7 ArcData.arc_162_7_31 a = true := by
  intro a ha
  match a with
  | 0 => exact row_162_7_31_0
  | 1 => exact row_162_7_31_1
  | 2 => exact row_162_7_31_2
  | 3 => exact row_162_7_31_3
  | 4 => exact row_162_7_31_4
  | 5 => exact row_162_7_31_5
  | 6 => exact row_162_7_31_6
  | 7 => exact row_162_7_31_7
  | 8 => exact row_162_7_31_8
  | 9 => exact row_162_7_31_9
  | 10 => exact row_162_7_31_10
  | 11 => exact row_162_7_31_11
  | 12 => exact row_162_7_31_12
  | 13 => exact row_162_7_31_13
  | 14 => exact row_162_7_31_14
  | 15 => exact row_162_7_31_15
  | 16 => exact row_162_7_31_16
  | 17 => exact row_162_7_31_17
  | 18 => exact row_162_7_31_18
  | 19 => exact row_162_7_31_19
  | 20 => exact row_162_7_31_20
  | 21 => exact row_162_7_31_21
  | 22 => exact row_162_7_31_22
  | 23 => exact row_162_7_31_23
  | 24 => exact row_162_7_31_24
  | 25 => exact row_162_7_31_25
  | 26 => exact row_162_7_31_26
  | 27 => exact row_162_7_31_27
  | 28 => exact row_162_7_31_28
  | 29 => exact row_162_7_31_29
  | 30 => exact row_162_7_31_30
  | _ + 31 => omega

end ArcData
