import ArcSound
import Certs.Cert_234_11_25
import Certs.Cert_342_15_25
import Certs.Cert_394_17_25
import Certs.Cert_90_5_27
import Certs.Cert_170_8_27
import Certs.Cert_226_10_27
import Certs.Cert_288_12_27
import Certs.Cert_487_19_27
import Certs.Cert_683_26_27
import Certs.Cert_154_7_29
import Certs.Cert_235_10_29
import Certs.Cert_574_21_29
import Certs.Cert_162_7_31
import Certs.Cert_163_7_31
import Certs.Cert_196_8_31
import Certs.Cert_315_12_31
import Certs.Cert_380_14_31
import Certs.Cert_600_21_31
import Certs.Cert_735_25_31

set_option maxRecDepth 100000

/-!
# Lower bounds m_r(2,q) ≥ n, kernel-checked

Each theorem says: for EVERY field `F` with `q` elements, the plane PG(2,F) contains an
(n,r)-arc. The point sets are the certificates of github.com/abylaydospayev/pg2q-arcs; the
check that no line meets them in more than r points is done by the Lean kernel
(`decide +kernel` in `Certs/`), and `ArcSound.lean` proves the checker sound.
-/

namespace Arcs

/-- m_11(2,25) ≥ 234. -/
theorem arc_234_11_PG2_25 (F : Type*) [Field F] [Fintype F] (hF : Fintype.card F = 25) :
    HasArc F 234 11 := by
  have h := (coord25 F hF).hasArc
    (certOK_of_parts ArcData.head_234_11_25 ArcData.rows_234_11_25)
  rwa [show ArcData.arc_234_11_25.length = 234 from rfl] at h

/-- m_15(2,25) ≥ 342. -/
theorem arc_342_15_PG2_25 (F : Type*) [Field F] [Fintype F] (hF : Fintype.card F = 25) :
    HasArc F 342 15 := by
  have h := (coord25 F hF).hasArc
    (certOK_of_parts ArcData.head_342_15_25 ArcData.rows_342_15_25)
  rwa [show ArcData.arc_342_15_25.length = 342 from rfl] at h

/-- m_17(2,25) ≥ 394. -/
theorem arc_394_17_PG2_25 (F : Type*) [Field F] [Fintype F] (hF : Fintype.card F = 25) :
    HasArc F 394 17 := by
  have h := (coord25 F hF).hasArc
    (certOK_of_parts ArcData.head_394_17_25 ArcData.rows_394_17_25)
  rwa [show ArcData.arc_394_17_25.length = 394 from rfl] at h

/-- m_5(2,27) ≥ 90. -/
theorem arc_90_5_PG2_27 (F : Type*) [Field F] [Fintype F] (hF : Fintype.card F = 27) :
    HasArc F 90 5 := by
  have h := (coord27 F hF).hasArc
    (certOK_of_parts ArcData.head_90_5_27 ArcData.rows_90_5_27)
  rwa [show ArcData.arc_90_5_27.length = 90 from rfl] at h

/-- m_8(2,27) ≥ 170. -/
theorem arc_170_8_PG2_27 (F : Type*) [Field F] [Fintype F] (hF : Fintype.card F = 27) :
    HasArc F 170 8 := by
  have h := (coord27 F hF).hasArc
    (certOK_of_parts ArcData.head_170_8_27 ArcData.rows_170_8_27)
  rwa [show ArcData.arc_170_8_27.length = 170 from rfl] at h

/-- m_10(2,27) ≥ 226. -/
theorem arc_226_10_PG2_27 (F : Type*) [Field F] [Fintype F] (hF : Fintype.card F = 27) :
    HasArc F 226 10 := by
  have h := (coord27 F hF).hasArc
    (certOK_of_parts ArcData.head_226_10_27 ArcData.rows_226_10_27)
  rwa [show ArcData.arc_226_10_27.length = 226 from rfl] at h

/-- m_12(2,27) ≥ 288. -/
theorem arc_288_12_PG2_27 (F : Type*) [Field F] [Fintype F] (hF : Fintype.card F = 27) :
    HasArc F 288 12 := by
  have h := (coord27 F hF).hasArc
    (certOK_of_parts ArcData.head_288_12_27 ArcData.rows_288_12_27)
  rwa [show ArcData.arc_288_12_27.length = 288 from rfl] at h

/-- m_19(2,27) ≥ 487. -/
theorem arc_487_19_PG2_27 (F : Type*) [Field F] [Fintype F] (hF : Fintype.card F = 27) :
    HasArc F 487 19 := by
  have h := (coord27 F hF).hasArc
    (certOK_of_parts ArcData.head_487_19_27 ArcData.rows_487_19_27)
  rwa [show ArcData.arc_487_19_27.length = 487 from rfl] at h

/-- m_26(2,27) ≥ 683. -/
theorem arc_683_26_PG2_27 (F : Type*) [Field F] [Fintype F] (hF : Fintype.card F = 27) :
    HasArc F 683 26 := by
  have h := (coord27 F hF).hasArc
    (certOK_of_parts ArcData.head_683_26_27 ArcData.rows_683_26_27)
  rwa [show ArcData.arc_683_26_27.length = 683 from rfl] at h

/-- m_7(2,29) ≥ 154. -/
theorem arc_154_7_PG2_29 (F : Type*) [Field F] [Fintype F] (hF : Fintype.card F = 29) :
    HasArc F 154 7 := by
  have h := ((haveI : Fact (Nat.Prime 29) := ⟨by norm_num⟩; coordPrime 29 F hF)).hasArc
    (certOK_of_parts ArcData.head_154_7_29 ArcData.rows_154_7_29)
  rwa [show ArcData.arc_154_7_29.length = 154 from rfl] at h

/-- m_10(2,29) ≥ 235. -/
theorem arc_235_10_PG2_29 (F : Type*) [Field F] [Fintype F] (hF : Fintype.card F = 29) :
    HasArc F 235 10 := by
  have h := ((haveI : Fact (Nat.Prime 29) := ⟨by norm_num⟩; coordPrime 29 F hF)).hasArc
    (certOK_of_parts ArcData.head_235_10_29 ArcData.rows_235_10_29)
  rwa [show ArcData.arc_235_10_29.length = 235 from rfl] at h

/-- m_21(2,29) ≥ 574. -/
theorem arc_574_21_PG2_29 (F : Type*) [Field F] [Fintype F] (hF : Fintype.card F = 29) :
    HasArc F 574 21 := by
  have h := ((haveI : Fact (Nat.Prime 29) := ⟨by norm_num⟩; coordPrime 29 F hF)).hasArc
    (certOK_of_parts ArcData.head_574_21_29 ArcData.rows_574_21_29)
  rwa [show ArcData.arc_574_21_29.length = 574 from rfl] at h

/-- m_7(2,31) ≥ 162. -/
theorem arc_162_7_PG2_31 (F : Type*) [Field F] [Fintype F] (hF : Fintype.card F = 31) :
    HasArc F 162 7 := by
  have h := ((haveI : Fact (Nat.Prime 31) := ⟨by norm_num⟩; coordPrime 31 F hF)).hasArc
    (certOK_of_parts ArcData.head_162_7_31 ArcData.rows_162_7_31)
  rwa [show ArcData.arc_162_7_31.length = 162 from rfl] at h

/-- m_7(2,31) ≥ 163. -/
theorem arc_163_7_PG2_31 (F : Type*) [Field F] [Fintype F] (hF : Fintype.card F = 31) :
    HasArc F 163 7 := by
  have h := ((haveI : Fact (Nat.Prime 31) := ⟨by norm_num⟩; coordPrime 31 F hF)).hasArc
    (certOK_of_parts ArcData.head_163_7_31 ArcData.rows_163_7_31)
  rwa [show ArcData.arc_163_7_31.length = 163 from rfl] at h

/-- m_8(2,31) ≥ 196. -/
theorem arc_196_8_PG2_31 (F : Type*) [Field F] [Fintype F] (hF : Fintype.card F = 31) :
    HasArc F 196 8 := by
  have h := ((haveI : Fact (Nat.Prime 31) := ⟨by norm_num⟩; coordPrime 31 F hF)).hasArc
    (certOK_of_parts ArcData.head_196_8_31 ArcData.rows_196_8_31)
  rwa [show ArcData.arc_196_8_31.length = 196 from rfl] at h

/-- m_12(2,31) ≥ 315. -/
theorem arc_315_12_PG2_31 (F : Type*) [Field F] [Fintype F] (hF : Fintype.card F = 31) :
    HasArc F 315 12 := by
  have h := ((haveI : Fact (Nat.Prime 31) := ⟨by norm_num⟩; coordPrime 31 F hF)).hasArc
    (certOK_of_parts ArcData.head_315_12_31 ArcData.rows_315_12_31)
  rwa [show ArcData.arc_315_12_31.length = 315 from rfl] at h

/-- m_14(2,31) ≥ 380. -/
theorem arc_380_14_PG2_31 (F : Type*) [Field F] [Fintype F] (hF : Fintype.card F = 31) :
    HasArc F 380 14 := by
  have h := ((haveI : Fact (Nat.Prime 31) := ⟨by norm_num⟩; coordPrime 31 F hF)).hasArc
    (certOK_of_parts ArcData.head_380_14_31 ArcData.rows_380_14_31)
  rwa [show ArcData.arc_380_14_31.length = 380 from rfl] at h

/-- m_21(2,31) ≥ 600. -/
theorem arc_600_21_PG2_31 (F : Type*) [Field F] [Fintype F] (hF : Fintype.card F = 31) :
    HasArc F 600 21 := by
  have h := ((haveI : Fact (Nat.Prime 31) := ⟨by norm_num⟩; coordPrime 31 F hF)).hasArc
    (certOK_of_parts ArcData.head_600_21_31 ArcData.rows_600_21_31)
  rwa [show ArcData.arc_600_21_31.length = 600 from rfl] at h

/-- m_25(2,31) ≥ 735. -/
theorem arc_735_25_PG2_31 (F : Type*) [Field F] [Fintype F] (hF : Fintype.card F = 31) :
    HasArc F 735 25 := by
  have h := ((haveI : Fact (Nat.Prime 31) := ⟨by norm_num⟩; coordPrime 31 F hF)).hasArc
    (certOK_of_parts ArcData.head_735_25_31 ArcData.rows_735_25_31)
  rwa [show ArcData.arc_735_25_31.length = 735 from rfl] at h

end Arcs

#print axioms Arcs.arc_234_11_PG2_25
#print axioms Arcs.arc_342_15_PG2_25
#print axioms Arcs.arc_394_17_PG2_25
#print axioms Arcs.arc_90_5_PG2_27
#print axioms Arcs.arc_170_8_PG2_27
#print axioms Arcs.arc_226_10_PG2_27
#print axioms Arcs.arc_288_12_PG2_27
#print axioms Arcs.arc_487_19_PG2_27
#print axioms Arcs.arc_683_26_PG2_27
#print axioms Arcs.arc_154_7_PG2_29
#print axioms Arcs.arc_235_10_PG2_29
#print axioms Arcs.arc_574_21_PG2_29
#print axioms Arcs.arc_162_7_PG2_31
#print axioms Arcs.arc_163_7_PG2_31
#print axioms Arcs.arc_196_8_PG2_31
#print axioms Arcs.arc_315_12_PG2_31
#print axioms Arcs.arc_380_14_PG2_31
#print axioms Arcs.arc_600_21_PG2_31
#print axioms Arcs.arc_735_25_PG2_31
