// Magma check of the arcs.  Usage:  magma arcs_data.m check_arcs.m   (arcs_data.m is made by make_magma_data.py)
// For each arc the points become the columns of a 3 x n generator matrix.  The script checks that no column is
// zero and no two are proportional, that the code has dimension 3 and minimum distance n - r, that its weight
// distribution is the line spectrum of the certificate (a line with k points gives q - 1 words of weight n - k),
// and that the arc is complete (every point off the arc lies on a line with r points of the arc).
nrm := func<v | IsZero(v) select v else (1 / v[Depth(v)]) * v>;
good := 0;
for A in ARCS do
  fn, q, p, f, n, r, spec, L := Explode(A);
  F := #f eq 2 select GF(p) else ext<GF(p) | PolynomialRing(GF(p)) ! f>;
  E := func<t | &+[F | (F ! ((t div p^i) mod p)) * F.1^i : i in [0 .. #f - 2]]>;
  V := VectorSpace(F, 3);
  K := [V ! [E(t div q^2), E((t div q) mod q), E(t mod q)] : t in L];
  C := LinearCode(Transpose(Matrix(K)));  d := MinimumDistance(C);
  proj := forall{v : v in K | not IsZero(v)} and #{nrm(v) : v in K} eq n;
  wd := Set(WeightDistribution(C)) eq {<0, 1>} join {<n - s[1], (q - 1) * s[2]> : s in spec};
  P := {nrm(v) : v in V | not IsZero(v)};
  rl := [u : u in P | #[v : v in K | InnerProduct(u, v) eq 0] eq r];
  comp := forall{x : x in P diff {nrm(v) : v in K} | exists{u : u in rl | InnerProduct(u, x) eq 0}};
  ok := proj and Dimension(C) eq 3 and d eq n - r and wd and comp;  good +:= ok select 1 else 0;
  printf "%o: q=%o n=%o r=%o | projective %o, dim %o, d=%o (n-r=%o), weights = spectrum %o, complete %o -> %o\n",
    fn, q, n, r, proj, Dimension(C), d, n - r, wd, comp, ok;
end for;
printf "%o of %o arcs pass all checks\n", good, #ARCS;
