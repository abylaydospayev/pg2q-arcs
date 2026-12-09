# New (n,r)-arcs in PG(2,27), PG(2,29) and PG(2,31)

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25010038.svg)](https://doi.org/10.5281/zenodo.25010038)

The data are archived on Zenodo:

- this version (1.0): [doi:10.5281/zenodo.25010038](https://doi.org/10.5281/zenodo.25010038);
- all versions, always pointing to the latest: [doi:10.5281/zenodo.25010037](https://doi.org/10.5281/zenodo.25010037).

An **(n,r)-arc** in the projective plane PG(2,q) is a set of n points with at most r of
them on every line and exactly r on some line. Equivalently, it is a projective
[n, 3, n−r]_q linear code. Let m_r(2,q) be the largest n for which an (n,r)-arc exists.

This repository contains seven arcs that improve the known lower bounds on m_r(2,q).
It also contains a short script, standard library only, that checks them.

| Plane    | r  | Previous lower bound | New lower bound | Certificate             |
|----------|----|---------------------:|----------------:|-------------------------|
| PG(2,27) | 5  | 88                   | **90**          | `arc_90_5_PG2_27.txt`   |
| PG(2,27) | 8  | 169                  | **170**         | `arc_170_8_PG2_27.txt`  |
| PG(2,27) | 12 | 281                  | **288**         | `arc_288_12_PG2_27.txt` |
| PG(2,27) | 19 | 483                  | **487**         | `arc_487_19_PG2_27.txt` |
| PG(2,29) | 7  | 148                  | **154**         | `arc_154_7_PG2_29.txt`  |
| PG(2,29) | 21 | 565                  | **574**         | `arc_574_21_PG2_29.txt` |
| PG(2,31) | 12 | 312                  | **315**         | `arc_315_12_PG2_31.txt` |

The previous bounds come from the tables in M. Braun, [arXiv:2106.05908](https://arxiv.org/abs/2106.05908).
For q = 29 and 31 they also come from R. Daskalov, *J. Algebra Comb. Discrete Struct. Appl.* 11(2) (2024) 93–104,
[doi:10.13069/jacodesmath.v11i2.267](https://doi.org/10.13069/jacodesmath.v11i2.267).

## Checking the arcs

You need Python 3 and nothing else.

```
python verify_arc.py arc_*.txt
```

For every file the script checks the following, then prints the line spectrum and `VERIFIED`:

- the field arithmetic is correct (for q = 27);
- the coordinates are in range;
- the points are distinct;
- every line of the plane has at most r of the points, and some line has exactly r.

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
- the generators of the group H of projectivities that the arc is built from;
- the complete list of points, with the first nonzero coordinate scaled to 1.

How field elements are written:

- **GF(27)** is GF(3)[x]/(x³ + 2x + 1). The integer a0 + 3·a1 + 9·a2 stands for a0 + a1·x + a2·x².
- **q = 29 and 31**: coordinates are integers mod q.

## How the arcs were found

Each arc is a union of orbits of a prescribed group H ≤ PGL(3,q). This is the Kramer–Mesner method.
For each H, the condition "at most r points on every line" becomes a 0/1 integer program over the
point orbits. That program was solved with the CP-SAT solver of Google OR-Tools, asking for *at least*
n points and then maximising. The search code was written with the help of an AI assistant (Claude).
You do not need the search code to check the results: `verify_arc.py` re-checks every line directly.

## License

[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). You may use and share the data and scripts,
with attribution.

## Author

Abylay Dospayev, Arizona State University. ORCID [0009-0002-7391-1545](https://orcid.org/0009-0002-7391-1545).
