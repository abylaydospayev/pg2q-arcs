# Full collineation stabiliser of each arc, and completeness, in GAP.
# PGammaL(3,q) acts on the q^2+q+1 points of PG(2,q) (normed row vectors); for prime q it equals PGL(3,q),
# for q = p^m (25, 27) the Frobenius x -> x^p is added. The stabiliser of the arc's point set is computed by
# GAP's partition backtrack (Stabilizer with OnSets). An arc is complete if every point outside it
# lies on a line that already holds r points of the arc.
# Data: arcs_data.g (see make_gap_data.py). Run: gap -q stabilisers.g
SizeScreen([400, 24]);
if not IsBound(DATA) then DATA := "arcs_data.g"; fi;
Read("field.g");
Read(DATA);
Print("GAP ", GAPInfo.Version, "\n");
ComplStr := function(k) if k = 0 then return "complete"; else return "NOT complete"; fi; end;
StabArc := function(A)
  local q, n, r, F, x, pol, w, E, P, pts, S, G, PGL, frob, Stab, StabL, orbs, M, counts, full, free, t0, sd;
  t0 := Runtime();
  q := A.q; n := A.n; r := A.r; F := GF(q);
  E := FieldEval(A);
  P := Set(List(Filtered(Elements(F^3), v -> not IsZero(v)), NormedRowVector));
  pts := List(A.L, t -> NormedRowVector([E(QuoInt(t, q^2)), E(QuoInt(t, q) mod q), E(t mod q)]));
  S := Set(List(pts, v -> PositionSorted(P, v)));
  if Length(S) <> n then Error("points"); fi;
  PGL := Action(GL(3, q), P, OnLines);
  if not IsPrimeInt(q) then
    frob := PermList(List(P, v -> PositionSorted(P, List(v, c -> c^Characteristic(F)))));
    G := ClosureGroup(PGL, frob);
  else
    G := PGL;
  fi;
  Stab := Stabilizer(G, S, OnSets);
  StabL := Intersection(Stab, PGL);
  orbs := Collected(List(Orbits(Stab, S), Length));
  # completeness
  M := TransposedMat(pts);
  counts := List(P, l -> Number(l * M, IsZero));          # P doubles as the list of lines
  full := Filtered([1..Length(P)], i -> counts[i] = r);
  free := Filtered([1..Length(P)], i -> not i in S and ForAll(full, j -> not IsZero(P[i] * P[j])));
  if Size(Stab) <= 2000 then sd := StructureDescription(Stab); else sd := "(large)"; fi;
  Print(A.file, ": |Stab in PGammaL(3,", q, ")| = ", Size(Stab), " (", sd, ")",
        ", |Stab in PGL| = ", Size(StabL), ", orbits on the arc [size, how many] ", orbs,
        ", addable points ", Length(free), " -> ", ComplStr(Length(free)),
        "  [", Int((Runtime() - t0) / 1000), " s]\n");
  return [Size(Stab), Length(free)];
end;
res := List(ARCS, StabArc);
QUIT;
