# Search code

These are the programs that found the arcs in this repository: a Kramer–Mesner search with a prescribed group of collineations, solved with the CP-SAT solver of Google OR-Tools. They are given so that the search can be repeated and checked. The certificates and the checkers one level up do not depend on them.

Requirements: Python 3.10 or later, `numpy` (tested with 2.5) and `ortools` (tested with 9.15).

## Files

| File | What it does |
|---|---|
| `sieve3.py` | Arithmetic of GF(q) for prime powers q ≤ 32, the points of PG(k−1,q), the pool of cyclic groups, and the minimum distance of a code by enumerating all q^k codewords. |
| `sieve4s.py` | The main search. For each cell it tries the groups of its pools. For each group it solves the Kramer–Mesner system with CP-SAT (*direct* mode). It also looks for codes one point shorter that can take one extra point (*extend* mode). Every hit is checked again by enumerating all codewords and saved to `found/`. |
| `group_pool.py` | Extra families of small groups H ≤ PGL(3,q) for odd q, built by closure from structured generators: monomial groups, unitriangular 3-groups (q = 27), Q8 and SL(2,3), and the groups through the symmetric square PGL(2,q) → PGL(3,q). |
| `group_pool2.py` | The same for q = 16 and 32. |
| `merge_pools.py` | Merges the pools of several seeds and drops duplicate groups. |
| `grow_free.py` | Finds the largest set of points that can be added to an arc of GF(27) without exceeding r on any line, by exhaustive search over the free points. It uses `../verify_arc.py` for the field. |

## Cells

A cell file is a JSON list of `[q, n, k, lo, up]`; an optional sixth entry is ignored here. For each cell the search looks for an `[n, k, lo+1]_q` code, where `lo` is the best minimum distance known so far and `up` the best upper bound.

For arcs (k = 3), set `KM_SETS=1`. Points may then be used at most once, and in direct mode the solver asks for **at least** n points with at most n − lo − 1 points on every line. For example, `[29, 154, 3, 146, 147]` asks for an arc of at least 154 points in PG(2,29) with at most 7 points on every line. A cell stops at its first hit: `[29, 149, 3, 141, 142]`, which asks for at least 149 points, may end with a smaller arc, such as a (150,7)-arc, from a group that is tried earlier.

## Environment variables

| Variable | Meaning |
|---|---|
| `KM_SETS=1` | Arcs: point sets without repeated points, with the at-least-n direct mode. |
| `KM_POOL_DIR` | Where the cyclic and normaliser pools are cached (default `pools`). |
| `KM_SMALL_DIR` | Directory with `q{q}_k3_small.pkl` from `group_pool*.py` + `merge_pools.py`. These groups are tried first. |
| `KM_SMALL_ONLY=1` | Use only those groups. |
| `KM_SKIP_BIG=1` | Do not build the cyclic and normaliser pools. |
| `KM_SMALL_NODEDUP=1` | Keep small groups even when an equivalent group is in the other pools. |
| `KM_LOG` | Log file, one JSON line per cell (default `sieve4_log.jsonl`). A cell that is already in the log is skipped. |

## Usage

```
python sieve4s.py <seconds per cell> <processes> <cells.json> [seconds per CP-SAT solve] [max cells]
```

For example, the (154,7)-arc in PG(2,29) is a union of orbits of a group of order 21 from the normaliser pool. It is found with

```
echo [[29, 154, 3, 146, 147]] > cell.json
KM_SETS=1 python sieve4s.py 1800 1 cell.json 30
```

The first run builds and caches the pools for q = 29. In our test, the arc was found about five minutes after the pools were ready, from a normaliser group ⟨S, B⟩ with S of order 7 and B S B⁻¹ = S². The certificate's group C7⋊C3 has this form. The hit is written to `found/q29_n154_k3_d147.json`, which holds a generator matrix whose columns are the points.

Extra group families:

```
python -u group_pool.py 27 600 pools_small 1
python merge_pools.py pools_small 27
KM_SETS=1 KM_SMALL_DIR=pools_small python sieve4s.py 900 4 cells.json 60
```

The search is randomised but seeded. The order in which groups are tried and the CP-SAT time limits decide which cells are reached in a given time, so a run with other limits may find other arcs.
