import ArcCheck
import ArcData

set_option maxRecDepth 100000

/-! Kernel checks for the (342,15)-arc in PG(2,25): `headOK` and one
`rowOK` per a < 25, each a separate declaration. -/

namespace ArcData

theorem head_342_15_25 : ArcCheck.headOK ArcCheck.dot25 25 15 ArcData.arc_342_15_25 = true := by
  decide +kernel

theorem row_342_15_25_0 : ArcCheck.rowOK ArcCheck.dot25 25 15 ArcData.arc_342_15_25 0 = true := by
  decide +kernel

theorem row_342_15_25_1 : ArcCheck.rowOK ArcCheck.dot25 25 15 ArcData.arc_342_15_25 1 = true := by
  decide +kernel

theorem row_342_15_25_2 : ArcCheck.rowOK ArcCheck.dot25 25 15 ArcData.arc_342_15_25 2 = true := by
  decide +kernel

theorem row_342_15_25_3 : ArcCheck.rowOK ArcCheck.dot25 25 15 ArcData.arc_342_15_25 3 = true := by
  decide +kernel

theorem row_342_15_25_4 : ArcCheck.rowOK ArcCheck.dot25 25 15 ArcData.arc_342_15_25 4 = true := by
  decide +kernel

theorem row_342_15_25_5 : ArcCheck.rowOK ArcCheck.dot25 25 15 ArcData.arc_342_15_25 5 = true := by
  decide +kernel

theorem row_342_15_25_6 : ArcCheck.rowOK ArcCheck.dot25 25 15 ArcData.arc_342_15_25 6 = true := by
  decide +kernel

theorem row_342_15_25_7 : ArcCheck.rowOK ArcCheck.dot25 25 15 ArcData.arc_342_15_25 7 = true := by
  decide +kernel

theorem row_342_15_25_8 : ArcCheck.rowOK ArcCheck.dot25 25 15 ArcData.arc_342_15_25 8 = true := by
  decide +kernel

theorem row_342_15_25_9 : ArcCheck.rowOK ArcCheck.dot25 25 15 ArcData.arc_342_15_25 9 = true := by
  decide +kernel

theorem row_342_15_25_10 : ArcCheck.rowOK ArcCheck.dot25 25 15 ArcData.arc_342_15_25 10 = true := by
  decide +kernel

theorem row_342_15_25_11 : ArcCheck.rowOK ArcCheck.dot25 25 15 ArcData.arc_342_15_25 11 = true := by
  decide +kernel

theorem row_342_15_25_12 : ArcCheck.rowOK ArcCheck.dot25 25 15 ArcData.arc_342_15_25 12 = true := by
  decide +kernel

theorem row_342_15_25_13 : ArcCheck.rowOK ArcCheck.dot25 25 15 ArcData.arc_342_15_25 13 = true := by
  decide +kernel

theorem row_342_15_25_14 : ArcCheck.rowOK ArcCheck.dot25 25 15 ArcData.arc_342_15_25 14 = true := by
  decide +kernel

theorem row_342_15_25_15 : ArcCheck.rowOK ArcCheck.dot25 25 15 ArcData.arc_342_15_25 15 = true := by
  decide +kernel

theorem row_342_15_25_16 : ArcCheck.rowOK ArcCheck.dot25 25 15 ArcData.arc_342_15_25 16 = true := by
  decide +kernel

theorem row_342_15_25_17 : ArcCheck.rowOK ArcCheck.dot25 25 15 ArcData.arc_342_15_25 17 = true := by
  decide +kernel

theorem row_342_15_25_18 : ArcCheck.rowOK ArcCheck.dot25 25 15 ArcData.arc_342_15_25 18 = true := by
  decide +kernel

theorem row_342_15_25_19 : ArcCheck.rowOK ArcCheck.dot25 25 15 ArcData.arc_342_15_25 19 = true := by
  decide +kernel

theorem row_342_15_25_20 : ArcCheck.rowOK ArcCheck.dot25 25 15 ArcData.arc_342_15_25 20 = true := by
  decide +kernel

theorem row_342_15_25_21 : ArcCheck.rowOK ArcCheck.dot25 25 15 ArcData.arc_342_15_25 21 = true := by
  decide +kernel

theorem row_342_15_25_22 : ArcCheck.rowOK ArcCheck.dot25 25 15 ArcData.arc_342_15_25 22 = true := by
  decide +kernel

theorem row_342_15_25_23 : ArcCheck.rowOK ArcCheck.dot25 25 15 ArcData.arc_342_15_25 23 = true := by
  decide +kernel

theorem row_342_15_25_24 : ArcCheck.rowOK ArcCheck.dot25 25 15 ArcData.arc_342_15_25 24 = true := by
  decide +kernel

theorem rows_342_15_25 : ∀ a, a < 25 → ArcCheck.rowOK ArcCheck.dot25 25 15 ArcData.arc_342_15_25 a = true := by
  intro a ha
  match a with
  | 0 => exact row_342_15_25_0
  | 1 => exact row_342_15_25_1
  | 2 => exact row_342_15_25_2
  | 3 => exact row_342_15_25_3
  | 4 => exact row_342_15_25_4
  | 5 => exact row_342_15_25_5
  | 6 => exact row_342_15_25_6
  | 7 => exact row_342_15_25_7
  | 8 => exact row_342_15_25_8
  | 9 => exact row_342_15_25_9
  | 10 => exact row_342_15_25_10
  | 11 => exact row_342_15_25_11
  | 12 => exact row_342_15_25_12
  | 13 => exact row_342_15_25_13
  | 14 => exact row_342_15_25_14
  | 15 => exact row_342_15_25_15
  | 16 => exact row_342_15_25_16
  | 17 => exact row_342_15_25_17
  | 18 => exact row_342_15_25_18
  | 19 => exact row_342_15_25_19
  | 20 => exact row_342_15_25_20
  | 21 => exact row_342_15_25_21
  | 22 => exact row_342_15_25_22
  | 23 => exact row_342_15_25_23
  | 24 => exact row_342_15_25_24
  | _ + 25 => omega

end ArcData
