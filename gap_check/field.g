# FieldEval(A): the map from the integers 0..q-1 used in the certificates to GF(q).
# Prime q: t -> t mod q. Prime power q = p^m: t = a0 + a1 p + ... + a_{m-1} p^(m-1) -> a0 + a1 w + ... ,
# where w is a root in GAP's GF(q) of the monic polynomial x^m + poly[m] x^(m-1) + ... + poly[1] stated in the
# certificate (any root: the other roots give Frobenius images, with the same line counts).
FieldEval := function(A)
  local q, F, p, m, x, pol, w;
  q := A.q; F := GF(q);
  if not IsBound(A.poly) then
    if not IsPrimeInt(q) then Error("prime power without a field polynomial"); fi;
    return t -> t * One(F);
  fi;
  p := A.p; m := Length(A.poly);
  if p^m <> q then Error("p^m <> q"); fi;
  x := Indeterminate(GF(p), "x");
  pol := x^m + Sum([1..m], i -> A.poly[i] * One(GF(p)) * x^(i - 1));
  if not IsIrreducibleRingElement(PolynomialRing(GF(p), [x]), pol) then Error("polynomial is reducible"); fi;
  w := RootsOfUPol(F, pol)[1];
  return t -> Zero(F) + Sum([0..m - 1], i -> (QuoInt(t, p^i) mod p) * w^i);
end;
