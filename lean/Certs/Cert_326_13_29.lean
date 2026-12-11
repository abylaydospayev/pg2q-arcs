import ArcCheck
import ArcData

set_option maxRecDepth 100000

/-! Kernel checks for the (326,13)-arc in PG(2,29): `headOK` and one
`rowOK` per a < 29, each a separate declaration. -/

namespace ArcData

theorem head_326_13_29 : ArcCheck.headOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 = true := by
  decide +kernel

theorem row_326_13_29_0 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 0 = true := by
  decide +kernel

theorem row_326_13_29_1 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 1 = true := by
  decide +kernel

theorem row_326_13_29_2 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 2 = true := by
  decide +kernel

theorem row_326_13_29_3 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 3 = true := by
  decide +kernel

theorem row_326_13_29_4 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 4 = true := by
  decide +kernel

theorem row_326_13_29_5 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 5 = true := by
  decide +kernel

theorem row_326_13_29_6 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 6 = true := by
  decide +kernel

theorem row_326_13_29_7 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 7 = true := by
  decide +kernel

theorem row_326_13_29_8 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 8 = true := by
  decide +kernel

theorem row_326_13_29_9 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 9 = true := by
  decide +kernel

theorem row_326_13_29_10 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 10 = true := by
  decide +kernel

theorem row_326_13_29_11 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 11 = true := by
  decide +kernel

theorem row_326_13_29_12 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 12 = true := by
  decide +kernel

theorem row_326_13_29_13 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 13 = true := by
  decide +kernel

theorem row_326_13_29_14 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 14 = true := by
  decide +kernel

theorem row_326_13_29_15 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 15 = true := by
  decide +kernel

theorem row_326_13_29_16 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 16 = true := by
  decide +kernel

theorem row_326_13_29_17 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 17 = true := by
  decide +kernel

theorem row_326_13_29_18 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 18 = true := by
  decide +kernel

theorem row_326_13_29_19 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 19 = true := by
  decide +kernel

theorem row_326_13_29_20 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 20 = true := by
  decide +kernel

theorem row_326_13_29_21 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 21 = true := by
  decide +kernel

theorem row_326_13_29_22 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 22 = true := by
  decide +kernel

theorem row_326_13_29_23 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 23 = true := by
  decide +kernel

theorem row_326_13_29_24 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 24 = true := by
  decide +kernel

theorem row_326_13_29_25 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 25 = true := by
  decide +kernel

theorem row_326_13_29_26 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 26 = true := by
  decide +kernel

theorem row_326_13_29_27 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 27 = true := by
  decide +kernel

theorem row_326_13_29_28 : ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 28 = true := by
  decide +kernel

theorem rows_326_13_29 : ∀ a, a < 29 → ArcCheck.rowOK (ArcCheck.dotP 29) 29 13 ArcData.arc_326_13_29 a = true := by
  intro a ha
  match a with
  | 0 => exact row_326_13_29_0
  | 1 => exact row_326_13_29_1
  | 2 => exact row_326_13_29_2
  | 3 => exact row_326_13_29_3
  | 4 => exact row_326_13_29_4
  | 5 => exact row_326_13_29_5
  | 6 => exact row_326_13_29_6
  | 7 => exact row_326_13_29_7
  | 8 => exact row_326_13_29_8
  | 9 => exact row_326_13_29_9
  | 10 => exact row_326_13_29_10
  | 11 => exact row_326_13_29_11
  | 12 => exact row_326_13_29_12
  | 13 => exact row_326_13_29_13
  | 14 => exact row_326_13_29_14
  | 15 => exact row_326_13_29_15
  | 16 => exact row_326_13_29_16
  | 17 => exact row_326_13_29_17
  | 18 => exact row_326_13_29_18
  | 19 => exact row_326_13_29_19
  | 20 => exact row_326_13_29_20
  | 21 => exact row_326_13_29_21
  | 22 => exact row_326_13_29_22
  | 23 => exact row_326_13_29_23
  | 24 => exact row_326_13_29_24
  | 25 => exact row_326_13_29_25
  | 26 => exact row_326_13_29_26
  | 27 => exact row_326_13_29_27
  | 28 => exact row_326_13_29_28
  | _ + 29 => omega

end ArcData
