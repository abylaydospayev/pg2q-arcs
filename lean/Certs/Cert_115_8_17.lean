import ArcCheck
import ArcData

set_option maxRecDepth 100000

/-! Kernel checks for the (115,8)-arc in PG(2,17): `headOK` and one
`rowOK` per a < 17, each a separate declaration. -/

namespace ArcData

theorem head_115_8_17 : ArcCheck.headOK (ArcCheck.dotP 17) 17 8 ArcData.arc_115_8_17 = true := by
  decide +kernel

theorem row_115_8_17_0 : ArcCheck.rowOK (ArcCheck.dotP 17) 17 8 ArcData.arc_115_8_17 0 = true := by
  decide +kernel

theorem row_115_8_17_1 : ArcCheck.rowOK (ArcCheck.dotP 17) 17 8 ArcData.arc_115_8_17 1 = true := by
  decide +kernel

theorem row_115_8_17_2 : ArcCheck.rowOK (ArcCheck.dotP 17) 17 8 ArcData.arc_115_8_17 2 = true := by
  decide +kernel

theorem row_115_8_17_3 : ArcCheck.rowOK (ArcCheck.dotP 17) 17 8 ArcData.arc_115_8_17 3 = true := by
  decide +kernel

theorem row_115_8_17_4 : ArcCheck.rowOK (ArcCheck.dotP 17) 17 8 ArcData.arc_115_8_17 4 = true := by
  decide +kernel

theorem row_115_8_17_5 : ArcCheck.rowOK (ArcCheck.dotP 17) 17 8 ArcData.arc_115_8_17 5 = true := by
  decide +kernel

theorem row_115_8_17_6 : ArcCheck.rowOK (ArcCheck.dotP 17) 17 8 ArcData.arc_115_8_17 6 = true := by
  decide +kernel

theorem row_115_8_17_7 : ArcCheck.rowOK (ArcCheck.dotP 17) 17 8 ArcData.arc_115_8_17 7 = true := by
  decide +kernel

theorem row_115_8_17_8 : ArcCheck.rowOK (ArcCheck.dotP 17) 17 8 ArcData.arc_115_8_17 8 = true := by
  decide +kernel

theorem row_115_8_17_9 : ArcCheck.rowOK (ArcCheck.dotP 17) 17 8 ArcData.arc_115_8_17 9 = true := by
  decide +kernel

theorem row_115_8_17_10 : ArcCheck.rowOK (ArcCheck.dotP 17) 17 8 ArcData.arc_115_8_17 10 = true := by
  decide +kernel

theorem row_115_8_17_11 : ArcCheck.rowOK (ArcCheck.dotP 17) 17 8 ArcData.arc_115_8_17 11 = true := by
  decide +kernel

theorem row_115_8_17_12 : ArcCheck.rowOK (ArcCheck.dotP 17) 17 8 ArcData.arc_115_8_17 12 = true := by
  decide +kernel

theorem row_115_8_17_13 : ArcCheck.rowOK (ArcCheck.dotP 17) 17 8 ArcData.arc_115_8_17 13 = true := by
  decide +kernel

theorem row_115_8_17_14 : ArcCheck.rowOK (ArcCheck.dotP 17) 17 8 ArcData.arc_115_8_17 14 = true := by
  decide +kernel

theorem row_115_8_17_15 : ArcCheck.rowOK (ArcCheck.dotP 17) 17 8 ArcData.arc_115_8_17 15 = true := by
  decide +kernel

theorem row_115_8_17_16 : ArcCheck.rowOK (ArcCheck.dotP 17) 17 8 ArcData.arc_115_8_17 16 = true := by
  decide +kernel

theorem rows_115_8_17 : ∀ a, a < 17 → ArcCheck.rowOK (ArcCheck.dotP 17) 17 8 ArcData.arc_115_8_17 a = true := by
  intro a ha
  match a with
  | 0 => exact row_115_8_17_0
  | 1 => exact row_115_8_17_1
  | 2 => exact row_115_8_17_2
  | 3 => exact row_115_8_17_3
  | 4 => exact row_115_8_17_4
  | 5 => exact row_115_8_17_5
  | 6 => exact row_115_8_17_6
  | 7 => exact row_115_8_17_7
  | 8 => exact row_115_8_17_8
  | 9 => exact row_115_8_17_9
  | 10 => exact row_115_8_17_10
  | 11 => exact row_115_8_17_11
  | 12 => exact row_115_8_17_12
  | 13 => exact row_115_8_17_13
  | 14 => exact row_115_8_17_14
  | 15 => exact row_115_8_17_15
  | 16 => exact row_115_8_17_16
  | _ + 17 => omega

end ArcData
