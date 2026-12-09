# Independent check of the 13 arc certificates in GAP (finite-field arithmetic in the GAP kernel, C),
# plus the GUAVA package for minimum distance and weight distribution of the code they generate.
# Data: arcs_data.g, written from the .txt certificates; a point (a,b,c) is stored as a*q^2 + b*q + c.
SizeScreen([400, 24]);
LoadPackage("guava");
if not IsBound(DATA) then DATA := "arcs_data.g"; fi;
Read(DATA);
Print("GAP ", GAPInfo.Version, ", GUAVA ", InstalledPackageVersion("guava"), "\n");
CheckArc := function(A)
  local q, n, r, F, x, pol, w, E, pts, nz, norm, lines, M, counts, spec, C, d, W, okLines, okCode, s;
  q := A.q; n := A.n; r := A.r; F := GF(q);
  if q = 27 then
    x := Indeterminate(GF(3), "x");
    pol := x^3 + 2*x + 1;
    if not IsIrreducibleRingElement(PolynomialRing(GF(3), [x]), pol) then Error("not irreducible"); fi;
    w := RootsOfUPol(GF(27), pol)[1];   # any root: the conjugate roots give Frobenius-images, same line counts
    E := t -> (t mod 3) * One(F) + (QuoInt(t, 3) mod 3) * w + QuoInt(t, 9) * w^2;
  else
    if not IsPrimeInt(q) then Error("q"); fi;
    E := t -> t * One(F);
  fi;
  pts := List(A.L, t -> [E(QuoInt(t, q^2)), E(QuoInt(t, q) mod q), E(t mod q)]);
  nz := ForAll(pts, v -> not IsZero(v));
  norm := Set(List(Filtered(pts, v -> not IsZero(v)), NormedRowVector));
  # method 1: every line of PG(2,q), count points of the arc on it
  lines := Set(List(Filtered(Elements(F^3), v -> not IsZero(v)), NormedRowVector));
  M := TransposedMat(pts);
  counts := List(lines, l -> Number(l * M, IsZero));
  spec := List(Collected(counts), p -> [p[1], p[2]]);
  okLines := nz and Length(norm) = n and Length(lines) = q^2 + q + 1 and Sum(counts) = n * (q + 1)
             and Maximum(counts) = r and spec = A.spec;
  # method 2: GUAVA, the [n,3,n-r]_q code spanned by the rows of M
  C := GeneratorMatCode(M, F);
  d := MinimumDistance(C);
  W := WeightDistribution(C);
  okCode := Dimension(C) = 3 and d = n - r and Sum(W) = q^3
            and ForAll(A.spec, s -> W[n - s[1] + 1] = (q - 1) * s[2])
            and Sum(A.spec, s -> s[2]) = q^2 + q + 1;
  Print(A.file, ": q=", q, " n=", n, " r=", r, " | distinct points ", nz and Length(norm) = n,
        ", max on a line ", Maximum(counts), ", line spectrum matches ", spec = A.spec,
        " | GUAVA: dim ", Dimension(C), ", d=", d, " (n-r=", n - r, "), weights match ", okCode,
        " -> ", (okLines and okCode), "\n");
  return okLines and okCode;
end;
res := List(ARCS, CheckArc);
Print(Number(res, b -> b = true), " of ", Length(res), " files pass both checks\n");
QUIT;
