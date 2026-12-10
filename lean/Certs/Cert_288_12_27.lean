import ArcCheck
import ArcData

set_option maxRecDepth 100000

/-! Kernel checks for the (288,12)-arc in PG(2,27): `headOK` and one
`rowOK` per a < 27, each a separate declaration. -/

namespace ArcData

theorem head_288_12_27 : ArcCheck.headOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 = true := by
  decide +kernel

theorem row_288_12_27_0 : ArcCheck.rowOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 0 = true := by
  decide +kernel

theorem row_288_12_27_1 : ArcCheck.rowOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 1 = true := by
  decide +kernel

theorem row_288_12_27_2 : ArcCheck.rowOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 2 = true := by
  decide +kernel

theorem row_288_12_27_3 : ArcCheck.rowOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 3 = true := by
  decide +kernel

theorem row_288_12_27_4 : ArcCheck.rowOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 4 = true := by
  decide +kernel

theorem row_288_12_27_5 : ArcCheck.rowOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 5 = true := by
  decide +kernel

theorem row_288_12_27_6 : ArcCheck.rowOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 6 = true := by
  decide +kernel

theorem row_288_12_27_7 : ArcCheck.rowOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 7 = true := by
  decide +kernel

theorem row_288_12_27_8 : ArcCheck.rowOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 8 = true := by
  decide +kernel

theorem row_288_12_27_9 : ArcCheck.rowOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 9 = true := by
  decide +kernel

theorem row_288_12_27_10 : ArcCheck.rowOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 10 = true := by
  decide +kernel

theorem row_288_12_27_11 : ArcCheck.rowOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 11 = true := by
  decide +kernel

theorem row_288_12_27_12 : ArcCheck.rowOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 12 = true := by
  decide +kernel

theorem row_288_12_27_13 : ArcCheck.rowOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 13 = true := by
  decide +kernel

theorem row_288_12_27_14 : ArcCheck.rowOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 14 = true := by
  decide +kernel

theorem row_288_12_27_15 : ArcCheck.rowOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 15 = true := by
  decide +kernel

theorem row_288_12_27_16 : ArcCheck.rowOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 16 = true := by
  decide +kernel

theorem row_288_12_27_17 : ArcCheck.rowOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 17 = true := by
  decide +kernel

theorem row_288_12_27_18 : ArcCheck.rowOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 18 = true := by
  decide +kernel

theorem row_288_12_27_19 : ArcCheck.rowOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 19 = true := by
  decide +kernel

theorem row_288_12_27_20 : ArcCheck.rowOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 20 = true := by
  decide +kernel

theorem row_288_12_27_21 : ArcCheck.rowOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 21 = true := by
  decide +kernel

theorem row_288_12_27_22 : ArcCheck.rowOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 22 = true := by
  decide +kernel

theorem row_288_12_27_23 : ArcCheck.rowOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 23 = true := by
  decide +kernel

theorem row_288_12_27_24 : ArcCheck.rowOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 24 = true := by
  decide +kernel

theorem row_288_12_27_25 : ArcCheck.rowOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 25 = true := by
  decide +kernel

theorem row_288_12_27_26 : ArcCheck.rowOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 26 = true := by
  decide +kernel

theorem rows_288_12_27 : ∀ a, a < 27 → ArcCheck.rowOK ArcCheck.dot27 27 12 ArcData.arc_288_12_27 a = true := by
  intro a ha
  match a with
  | 0 => exact row_288_12_27_0
  | 1 => exact row_288_12_27_1
  | 2 => exact row_288_12_27_2
  | 3 => exact row_288_12_27_3
  | 4 => exact row_288_12_27_4
  | 5 => exact row_288_12_27_5
  | 6 => exact row_288_12_27_6
  | 7 => exact row_288_12_27_7
  | 8 => exact row_288_12_27_8
  | 9 => exact row_288_12_27_9
  | 10 => exact row_288_12_27_10
  | 11 => exact row_288_12_27_11
  | 12 => exact row_288_12_27_12
  | 13 => exact row_288_12_27_13
  | 14 => exact row_288_12_27_14
  | 15 => exact row_288_12_27_15
  | 16 => exact row_288_12_27_16
  | 17 => exact row_288_12_27_17
  | 18 => exact row_288_12_27_18
  | 19 => exact row_288_12_27_19
  | 20 => exact row_288_12_27_20
  | 21 => exact row_288_12_27_21
  | 22 => exact row_288_12_27_22
  | 23 => exact row_288_12_27_23
  | 24 => exact row_288_12_27_24
  | 25 => exact row_288_12_27_25
  | 26 => exact row_288_12_27_26
  | _ + 27 => omega

end ArcData
