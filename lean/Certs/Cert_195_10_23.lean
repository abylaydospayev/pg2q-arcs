import ArcCheck
import ArcData

set_option maxRecDepth 100000

/-! Kernel checks for the (195,10)-arc in PG(2,23): `headOK` and one
`rowOK` per a < 23, each a separate declaration. -/

namespace ArcData

theorem head_195_10_23 : ArcCheck.headOK (ArcCheck.dotP 23) 23 10 ArcData.arc_195_10_23 = true := by
  decide +kernel

theorem row_195_10_23_0 : ArcCheck.rowOK (ArcCheck.dotP 23) 23 10 ArcData.arc_195_10_23 0 = true := by
  decide +kernel

theorem row_195_10_23_1 : ArcCheck.rowOK (ArcCheck.dotP 23) 23 10 ArcData.arc_195_10_23 1 = true := by
  decide +kernel

theorem row_195_10_23_2 : ArcCheck.rowOK (ArcCheck.dotP 23) 23 10 ArcData.arc_195_10_23 2 = true := by
  decide +kernel

theorem row_195_10_23_3 : ArcCheck.rowOK (ArcCheck.dotP 23) 23 10 ArcData.arc_195_10_23 3 = true := by
  decide +kernel

theorem row_195_10_23_4 : ArcCheck.rowOK (ArcCheck.dotP 23) 23 10 ArcData.arc_195_10_23 4 = true := by
  decide +kernel

theorem row_195_10_23_5 : ArcCheck.rowOK (ArcCheck.dotP 23) 23 10 ArcData.arc_195_10_23 5 = true := by
  decide +kernel

theorem row_195_10_23_6 : ArcCheck.rowOK (ArcCheck.dotP 23) 23 10 ArcData.arc_195_10_23 6 = true := by
  decide +kernel

theorem row_195_10_23_7 : ArcCheck.rowOK (ArcCheck.dotP 23) 23 10 ArcData.arc_195_10_23 7 = true := by
  decide +kernel

theorem row_195_10_23_8 : ArcCheck.rowOK (ArcCheck.dotP 23) 23 10 ArcData.arc_195_10_23 8 = true := by
  decide +kernel

theorem row_195_10_23_9 : ArcCheck.rowOK (ArcCheck.dotP 23) 23 10 ArcData.arc_195_10_23 9 = true := by
  decide +kernel

theorem row_195_10_23_10 : ArcCheck.rowOK (ArcCheck.dotP 23) 23 10 ArcData.arc_195_10_23 10 = true := by
  decide +kernel

theorem row_195_10_23_11 : ArcCheck.rowOK (ArcCheck.dotP 23) 23 10 ArcData.arc_195_10_23 11 = true := by
  decide +kernel

theorem row_195_10_23_12 : ArcCheck.rowOK (ArcCheck.dotP 23) 23 10 ArcData.arc_195_10_23 12 = true := by
  decide +kernel

theorem row_195_10_23_13 : ArcCheck.rowOK (ArcCheck.dotP 23) 23 10 ArcData.arc_195_10_23 13 = true := by
  decide +kernel

theorem row_195_10_23_14 : ArcCheck.rowOK (ArcCheck.dotP 23) 23 10 ArcData.arc_195_10_23 14 = true := by
  decide +kernel

theorem row_195_10_23_15 : ArcCheck.rowOK (ArcCheck.dotP 23) 23 10 ArcData.arc_195_10_23 15 = true := by
  decide +kernel

theorem row_195_10_23_16 : ArcCheck.rowOK (ArcCheck.dotP 23) 23 10 ArcData.arc_195_10_23 16 = true := by
  decide +kernel

theorem row_195_10_23_17 : ArcCheck.rowOK (ArcCheck.dotP 23) 23 10 ArcData.arc_195_10_23 17 = true := by
  decide +kernel

theorem row_195_10_23_18 : ArcCheck.rowOK (ArcCheck.dotP 23) 23 10 ArcData.arc_195_10_23 18 = true := by
  decide +kernel

theorem row_195_10_23_19 : ArcCheck.rowOK (ArcCheck.dotP 23) 23 10 ArcData.arc_195_10_23 19 = true := by
  decide +kernel

theorem row_195_10_23_20 : ArcCheck.rowOK (ArcCheck.dotP 23) 23 10 ArcData.arc_195_10_23 20 = true := by
  decide +kernel

theorem row_195_10_23_21 : ArcCheck.rowOK (ArcCheck.dotP 23) 23 10 ArcData.arc_195_10_23 21 = true := by
  decide +kernel

theorem row_195_10_23_22 : ArcCheck.rowOK (ArcCheck.dotP 23) 23 10 ArcData.arc_195_10_23 22 = true := by
  decide +kernel

theorem rows_195_10_23 : ∀ a, a < 23 → ArcCheck.rowOK (ArcCheck.dotP 23) 23 10 ArcData.arc_195_10_23 a = true := by
  intro a ha
  match a with
  | 0 => exact row_195_10_23_0
  | 1 => exact row_195_10_23_1
  | 2 => exact row_195_10_23_2
  | 3 => exact row_195_10_23_3
  | 4 => exact row_195_10_23_4
  | 5 => exact row_195_10_23_5
  | 6 => exact row_195_10_23_6
  | 7 => exact row_195_10_23_7
  | 8 => exact row_195_10_23_8
  | 9 => exact row_195_10_23_9
  | 10 => exact row_195_10_23_10
  | 11 => exact row_195_10_23_11
  | 12 => exact row_195_10_23_12
  | 13 => exact row_195_10_23_13
  | 14 => exact row_195_10_23_14
  | 15 => exact row_195_10_23_15
  | 16 => exact row_195_10_23_16
  | 17 => exact row_195_10_23_17
  | 18 => exact row_195_10_23_18
  | 19 => exact row_195_10_23_19
  | 20 => exact row_195_10_23_20
  | 21 => exact row_195_10_23_21
  | 22 => exact row_195_10_23_22
  | _ + 23 => omega

end ArcData
