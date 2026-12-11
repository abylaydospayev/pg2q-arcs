"""Write ArcBounds.lean: one theorem per certificate, from the files in Certs/."""
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent
certs = []
for f in ROOT.glob("Certs/Cert_*.lean"):
    n, r, q = map(int, re.match(r"Cert_(\d+)_(\d+)_(\d+)", f.stem).groups())
    certs.append((q, r, n))
certs.sort()

coord = {17: "(haveI : Fact (Nat.Prime 17) := ⟨by norm_num⟩; coordPrime 17 F hF)",
         23: "(haveI : Fact (Nat.Prime 23) := ⟨by norm_num⟩; coordPrime 23 F hF)",
         25: "coord25 F hF", 27: "coord27 F hF",
         29: "(haveI : Fact (Nat.Prime 29) := ⟨by norm_num⟩; coordPrime 29 F hF)",
         31: "(haveI : Fact (Nat.Prime 31) := ⟨by norm_num⟩; coordPrime 31 F hF)"}
out = ["import ArcSound"]
out += [f"import Certs.Cert_{n}_{r}_{q}" for q, r, n in certs]
out += ["", "set_option maxRecDepth 100000", "", "/-!", "# Lower bounds m_r(2,q) ≥ n, kernel-checked",
        "",
        "Each theorem says: for EVERY field `F` with `q` elements, the plane PG(2,F) contains an",
        "(n,r)-arc. The point sets are the certificates of doi:10.5281/zenodo.25010037; the",
        "check that no line meets them in more than r points is done by the Lean kernel",
        "(`decide +kernel` in `Certs/`), and `ArcSound.lean` proves the checker sound.",
        "-/", "", "namespace Arcs", ""]
names = []
for q, r, n in certs:
    name = f"arc_{n}_{r}_PG2_{q}"
    names.append(name)
    out += [f"/-- m_{r}(2,{q}) ≥ {n}. -/",
            f"theorem {name} (F : Type*) [Field F] [Fintype F] (hF : Fintype.card F = {q}) :",
            f"    HasArc F {n} {r} := by",
            f"  have h := ({coord[q]}).hasArc",
            f"    (certOK_of_parts ArcData.head_{n}_{r}_{q} ArcData.rows_{n}_{r}_{q})",
            f"  rwa [show ArcData.arc_{n}_{r}_{q}.length = {n} from rfl] at h", ""]
out += ["end Arcs", ""]
out += [f"#print axioms Arcs.{nm}" for nm in names]
(ROOT / "ArcBounds.lean").write_text("\n".join(out) + "\n", encoding="utf-8")
print(len(names), "theorems")
