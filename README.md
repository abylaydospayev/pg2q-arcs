# New (n,r)-arcs in PG(2,q), q = 17, 23, 25, 27, 29, 31

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25010037.svg)](https://doi.org/10.5281/zenodo.25010037)

The data are archived on Zenodo:

- version 1.5 (twenty-five arcs, with the Lean 4 proofs): [doi:10.5281/zenodo.25104900](https://doi.org/10.5281/zenodo.25104900);
- version 1.4 (eighteen arcs, with the Lean 4 proofs): [doi:10.5281/zenodo.25070755](https://doi.org/10.5281/zenodo.25070755);
- version 1.3 (seventeen arcs): [doi:10.5281/zenodo.25023343](https://doi.org/10.5281/zenodo.25023343);
- version 1.2 (sixteen arcs, with the GAP checks): [doi:10.5281/zenodo.25016166](https://doi.org/10.5281/zenodo.25016166);
- version 1.1 (twelve arcs): [doi:10.5281/zenodo.25011949](https://doi.org/10.5281/zenodo.25011949);
- version 1.0 (the first seven): [doi:10.5281/zenodo.25010038](https://doi.org/10.5281/zenodo.25010038);
- all versions, always pointing to the latest: [doi:10.5281/zenodo.25010037](https://doi.org/10.5281/zenodo.25010037).

An **(n,r)-arc** in the projective plane PG(2,q) is a set of n points with at most r of
them on every line and exactly r on some line. Equivalently, it is a projective
[n, 3, n−r]_q linear code. Let m_r(2,q) be the largest n for which an (n,r)-arc exists.

This repository contains arcs that improve the known lower bounds on m_r(2,q) in twenty-five cells.
It also contains a short script, standard library only, that checks them.

| Plane    | r  | Previous lower bound | New lower bound | Certificate             |
|----------|----|---------------------:|----------------:|-------------------------|
| PG(2,17) | 8  | 114                  | **115**         | `arc_115_8_PG2_17.txt`  |
| PG(2,23) | 10 | 192                  | **195**         | `arc_195_10_PG2_23.txt` |
| PG(2,25) | 11 | 231                  | **234**         | `arc_234_11_PG2_25.txt` |
| PG(2,25) | 15 | 341                  | **342**         | `arc_342_15_PG2_25.txt` |
| PG(2,25) | 17 | 393                  | **394**         | `arc_394_17_PG2_25.txt` |
| PG(2,27) | 5  | 88                   | **90**          | `arc_90_5_PG2_27.txt`   |
| PG(2,27) | 8  | 169                  | **170**         | `arc_170_8_PG2_27.txt`  |
| PG(2,27) | 10 | 223                  | **226**         | `arc_226_10_PG2_27.txt` |
| PG(2,27) | 12 | 281                  | **288**         | `arc_288_12_PG2_27.txt` |
| PG(2,27) | 19 | 483                  | **487**         | `arc_487_19_PG2_27.txt` |
| PG(2,27) | 22 | 561                  | **563**         | `arc_563_22_PG2_27.txt` |
| PG(2,27) | 26 | 677                  | **683**         | `arc_683_26_PG2_27.txt` |
| PG(2,29) | 7  | 148                  | **154**         | `arc_154_7_PG2_29.txt`  |
| PG(2,29) | 10 | 234                  | **235**         | `arc_235_10_PG2_29.txt` |
| PG(2,29) | 13 | 325                  | **326**         | `arc_326_13_PG2_29.txt` |
| PG(2,29) | 14 | 364                  | **366**         | `arc_366_14_PG2_29.txt` |
| PG(2,29) | 21 | 565                  | **574**         | `arc_574_21_PG2_29.txt` |
| PG(2,29) | 22 | 596                  | **597**         | `arc_597_22_PG2_29.txt` |
| PG(2,29) | 23 | 628                  | **630**         | `arc_630_23_PG2_29.txt` |
| PG(2,31) | 7  | 158                  | **163**         | `arc_163_7_PG2_31.txt`  |
| PG(2,31) | 8  | 193                  | **196**         | `arc_196_8_PG2_31.txt`  |
| PG(2,31) | 12 | 312                  | **315**         | `arc_315_12_PG2_31.txt` |
| PG(2,31) | 14 | 378                  | **380**         | `arc_380_14_PG2_31.txt` |
| PG(2,31) | 21 | 598                  | **600**         | `arc_600_21_PG2_31.txt` |
| PG(2,31) | 25 | 734                  | **735**         | `arc_735_25_PG2_31.txt` |

Version 1.0 had the first seven arcs. Version 1.1 added the (235,10)-arc in PG(2,29) and the
(162,7), (196,8), (600,21) and (735,25)-arcs in PG(2,31). Version 1.2 added the (234,11), (342,15) and
(394,17)-arcs in PG(2,25), the (380,14)-arc in PG(2,31), and the (163,7)-arc in PG(2,31), which supersedes our
(162,7)-arc; `arc_162_7_PG2_31.txt` stays in the repository because it is part of version 1.1.
Version 1.3 added the (226,10)-arc in PG(2,27).
Version 1.4 added the (683,26)-arc in PG(2,27) and the Lean 4 proofs in [`lean/`](lean/).
Version 1.5 added the (115,8)-arc in PG(2,17), the (195,10)-arc in PG(2,23), the (563,22)-arc in PG(2,27), and the
(326,13), (366,14), (597,22) and (630,23)-arcs in PG(2,29), all with Lean proofs. Each certificate states the previous
bound and its source; for q = 17 that is S. Ball's table of bounds on three-dimensional codes, and the (596,22)-arc in
PG(2,29) is Theorem 3.1 of Daskalov's 2024 paper cited below.

The previous bounds are those of M. Braun, *J. Combin. Des.* 27 (2019) ([arXiv:1808.02702](https://arxiv.org/abs/1808.02702)),
and his 2021 update [arXiv:2106.05908](https://arxiv.org/abs/2106.05908). For q = 25 the update changes only
r = 3 and r = 18, so the values for r = 11, 15 and 17 are those of the 2019 paper.
For q = 29 and 31 they are listed in Tables 1 and 2 of R. Daskalov, *J. Algebra Comb. Discrete Struct. Appl.* 11(2) (2024) 93–104,
[doi:10.13069/jacodesmath.v11i2.267](https://doi.org/10.13069/jacodesmath.v11i2.267).
That paper also constructs the (598,21)-arc in PG(2,31) that held the previous record for that cell.

## Checking the arcs

You need Python 3 and nothing else.

```
python verify_arc.py arc_*.txt
```

For every file the script checks the following, then prints the line spectrum and `VERIFIED`:

- the field arithmetic is correct (for q = 25 and 27);
- the coordinates are in range;
- the points are distinct;
- every line of the plane has at most r of the points, and some line has exactly r.

```
python verify_independent.py arc_*.txt
```

A second checker that shares no code with `verify_arc.py` (it needs numpy). It reads the field
polynomial from each certificate and builds GF(25) and GF(27) in two independent ways, as multiplication
matrices over the prime field and from log tables of a primitive element, and requires them to agree. It rejects zero vectors and scalar multiples of the same point, and checks that
the total number of point–line incidences is n(q+1).

```
cd gap_check
gap -q check_arcs.g
```

A third check, in [GAP](https://www.gap-system.org/) with the GUAVA package. It does no Python
arithmetic: all finite-field work is done by GAP. For q = 25 and 27 it uses a root, in GAP's GF(q), of the
polynomial stated in the certificate (`field.g`).
For each arc it

- counts the points of the arc on every line of PG(2,q);
- builds the [n,3,n−r]_q code spanned by the points, and uses GUAVA to get its minimum distance and
  full weight distribution;
- compares both results with the line spectrum printed in the certificate.

`gap_output.txt` is the saved run with GAP and GUAVA: 26 of 26 pass. `gap_output_broken.txt`
is a control run on four deliberately broken copies of the (162,7)-arc: one with a repeated point, one with
a scalar multiple of a point, one with the zero vector, and one with a line holding r+1 points. All four are
rejected. `make_gap_data.py` rebuilds `arcs_data.g` from the certificates.

```
cd magma
magma arcs_data.m check_arcs.m
```

A fourth check, in [Magma](http://magma.maths.usyd.edu.au/magma/). `check_arcs.m` is a script of about twenty
lines. It builds GF(q) from the polynomial stated in each certificate, takes the points as the columns of a
3×n generator matrix, and uses Magma's `LinearCode`, `MinimumDistance` and `WeightDistribution` to check that

- no column is zero and no two columns are proportional;
- the code has dimension 3 and minimum distance n−r;
- the weight distribution equals the line spectrum of the certificate (a line with k points gives q−1
  codewords of weight n−k);
- the arc is complete.

`make_magma_data.py` rebuilds `arcs_data.m` from the certificates.

*The Magma script has not been run in Magma yet.* We have no Magma licence, and the Magma online calculator
could not be reached when the script was written. We tested its logic and its data file with
`check_arcs_mirror.py`, a line-by-line Python transcription that reads the same `arcs_data.m` (the 19 arcs of version 1.4): 19 of 19 pass,
and four damaged records are all rejected. If you run the script, we would be glad to hear the result.

### Formal proofs in Lean 4

[`lean/`](lean/) contains a fifth, machine-checked verification. For each certificate it proves a
Lean 4 theorem, using Mathlib's projective space: *for every field F with q elements, PG(2,F) contains an
(n,r)-arc*.

- The line counts are checked by the Lean kernel itself (`decide +kernel`, no `native_decide`).
- A proof in Mathlib shows that the checker is sound. It covers GF(25) and GF(27) through their defining
  polynomials and transfers the result to any field of that order.
- `#print axioms` lists only the three standard axioms for every theorem.
- Every module was re-checked with leanchecker (lean4checker); the certificate modules were replayed from
  an empty environment.

The saved logs and the build instructions are in [`lean/README.md`](lean/README.md).

### Full symmetry groups and completeness

`gap_check/stabilisers.g` computes, in GAP, the stabiliser of each arc in PΓL(3,q) (equal to PGL(3,q)
for prime q). It uses partition backtrack on PΓL(3,q) acting on the q²+q+1 points. The script also checks
completeness: an arc is complete if every point outside it lies on a line that already holds r points
of the arc. The output is saved in `gap_check/stab_output.txt`.

| Arc | Group H used in the search | Full stabiliser in PΓL(3,q) | Complete |
|---|---|---|---|
| (234,11), q=25 | A4 (12) | A4 (12) | yes |
| (342,15), q=25 | A4 (12) | S4 (24); its part in PGL(3,25) has order 12 | yes |
| (394,17), q=25 | A4 (12) | S4 (24); its part in PGL(3,25) has order 12 | yes |
| (90,5), q=27 | C3×C3 (order 9) | C3×C3 (9) | yes |
| (170,8), q=27 | order 9, then one point added | C3 (3) | yes |
| (226,10), q=27 | A4 (12) | A4 (12) | yes |
| (288,12), q=27 | QD16 (16) | C3×QD16 (48); its part in PGL(3,27) has order 16 | yes |
| (487,19), q=27 | C13, then four points added | C2 (2) | yes |
| (154,7), q=29 | C7⋊C3 (21) | C7⋊C3 (21) | yes |
| (235,10), q=29 | S4 (24) | S4 (24) | yes |
| (574,21), q=29 | C7⋊C3 (21) | **PSL(3,2) (168)** | yes |
| (162,7), q=31 (v1.1) | (C3×C3)⋊C2 (18) | (C3×C3)⋊C4 (36) | yes |
| (163,7), q=31 | (C3×C3)⋊C2 (18), then one point added | C4 (4) | yes |
| (196,8), q=31 | S4 (24) | S4 (24) | yes |
| (315,12), q=31 | C3×S3 (18) | (C3×C3)⋊C6 (54) | yes |
| (380,14), q=31 | S4 (24) | S4 (24) | yes |
| (600,21), q=31 | D20 (20) | D20 (20) | yes |
| (735,25), q=31 | (C3×C3)⋊C2 (18) | (C3×C3)⋊C2 (18) | yes |
| (683,26), q=27 | none (built from blocking sets) | trivial (1) | yes |
| (115,8), q=17 | none (conic internal points minus a blocking set) | C2 (2) | yes |
| (195,10), q=23 | none (conic internal points minus a blocking set) | S3 (6) | yes |
| (326,13), q=29 | none (conic internal points minus a blocking set) | C2 (2) | yes |
| (366,14), q=29 | none (conic internal points minus a blocking set) | D10 (10) | yes |
| (563,22), q=27 | none (7 conic tangents plus 19 points) | trivial (1) | yes |
| (597,22), q=29 | none (10 conic tangents plus 19 points) | trivial (1) | yes |
| (630,23), q=29 | none (8 conic tangents plus 29 points) | trivial (1) | yes |

No point can be added to any of the 26 arcs.

`gap_check/weights.g` prints the weight enumerator of each code in GUAVA, saved in
`gap_check/weights_output.txt`. The number of nonzero weights is between 4 and 11. None of the codes is a two-weight
code, so none of them gives a strongly regular graph. The [288,3,276]_27 code has only four weights, 276, 279, 282
and 288, all divisible by 3. In other words, every line of PG(2,27) meets the (288,12)-arc in 0, 6, 9 or 12 points.
The [226,3,216]_27 code also has only four weights, 216, 219, 222 and 225, all divisible by 3: every line meets
the (226,10)-arc in 1, 4, 7 or 10 points. The [683,3,657]_27 code has four weights too, 657, 660, 663 and 666:
every line meets the (683,26)-arc in 17, 20, 23 or 26 points.

```
python check_orbits.py arc_*.txt
```

This builds the group H from the generators listed in each certificate. It prints the order of H,
the orders of its elements, and how H splits the arc into orbits.
`check_orbits_output.txt` is the saved output of this command.

## File format

Each certificate is plain text. It contains:

- the parameters and the previous bound;
- the line spectrum;
- the generators of the group H of projectivities that the arc is built from (for the (683,26)-arc, its construction);
- the complete list of points, with the first nonzero coordinate scaled to 1.

How field elements are written:

- **GF(25)** is GF(5)[x]/(x² + 4x + 2). The integer a0 + 5·a1 stands for a0 + a1·x.
- **GF(27)** is GF(3)[x]/(x³ + 2x + 1). The integer a0 + 3·a1 + 9·a2 stands for a0 + a1·x + a2·x².
- **q = 29 and 31**: coordinates are integers mod q.

## How the arcs were found

Each arc except the (683,26)-arc is a union of orbits of a prescribed group H ≤ PGL(3,q). This is the Kramer–Mesner method.
For each H, the condition "at most r points on every line" becomes a 0/1 integer program over the
point orbits. That program was solved with the CP-SAT solver of Google OR-Tools, asking for *at least*
n points and then maximising. The search code was written with the help of an AI assistant (Claude).
It is in [`search/`](search/), with instructions and an example that finds the (154,7)-arc in PG(2,29) again.
You do not need the search code to check the results: `verify_arc.py` re-checks every line directly.

The (683,26)-arc in PG(2,27) was constructed directly, not found by search. It is the complement of the union of two
disjoint blocking sets of size 37 = q + q^(2/3) + 1. The first, B1, is the Rédei-type linear blocking set formed by
the graph {(x, Tr(x), 1)} of the trace map GF(27) → GF(3) together with its 10 determined directions. The second
is the image of B1 under a projectivity, listed in the certificate, chosen so that the two are disjoint. Every line
meets each of the two blocking sets, so it has at most 28 − 2 = 26 points of the complement. The
construction idea comes from B. Csajbók et al., *Small 3-fold blocking sets in PG(2,p^n)*,
[arXiv:2512.24689](https://arxiv.org/abs/2512.24689).

## License

[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). You may use and share the data and scripts,
with attribution.

## Author

Abylay Dospayev, Arizona State University. ORCID [0009-0002-7391-1545](https://orcid.org/0009-0002-7391-1545).
