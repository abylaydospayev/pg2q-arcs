# Weight enumerators of the projective [n,3,n-r]_q codes (GUAVA), and their number of nonzero weights.
# A projective code with exactly two nonzero weights would give a strongly regular graph.
# Data: arcs_data.g (see make_gap_data.py). Run: gap -q weights.g
SizeScreen([400, 24]);
LoadPackage("guava");
if not IsBound(DATA) then DATA := "arcs_data.g"; fi;
Read("field.g");
Read(DATA);
WeightsOf := function(A)
  local q, n, F, x, w, ev, M, W, nz;
  q := A.q; n := A.n; F := GF(q);
  ev := FieldEval(A);
  M := TransposedMat(List(A.L, t -> [ev(QuoInt(t, q^2)), ev(QuoInt(t, q) mod q), ev(t mod q)]));
  W := WeightDistribution(GeneratorMatCode(M, F));
  nz := Filtered([1..n], i -> W[i + 1] <> 0);
  Print(A.file, " [", n, ",3,", n - A.r, "]_", q, ": ", Length(nz), " nonzero weights; W(z) = 1",
        Concatenation(List(nz, i -> Concatenation(" + ", String(W[i + 1]), " z^", String(i)))), "\n");
  return Length(nz);
end;
res := List(ARCS, WeightsOf);
Print("numbers of nonzero weights: ", res, "\n");
QUIT;
