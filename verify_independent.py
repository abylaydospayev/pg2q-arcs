"""Independent re-check of arc certificates. Shares no code with verify_arc.py.

GF(p) for prime q: numpy arithmetic mod p.
GF(27): element a = a0 + 3 a1 + 9 a2  <->  a0 + a1 x + a2 x^2 in GF(3)[x]/(x^3 + 2x + 1).
  Method A: element -> 3x3 matrix of "multiply by the element" over GF(3) (companion matrix powers);
            product = matrix product, read back from the first column.
  Method B: find a primitive element g, build log/antilog tables, multiply via logs.
  The two multiplication tables must agree on all 27*27 pairs.
Then: parse the point list, reject zero vectors and projective duplicates, count the arc's points
on every one of the q^2+q+1 lines with vectorised table lookups, and compare with the header (n, r).
"""
import re, sys, itertools
import numpy as np

def gf27_tables():
    p = 3
    # companion matrix C of x^3 + 0x^2 + 2x + 1 : x^3 = -2x - 1 = x + 2 (mod 3)
    C = np.array([[0, 0, 2], [1, 0, 1], [0, 1, 0]], dtype=np.int64)  # columns: x*1, x*x, x*x^2
    I = np.eye(3, dtype=np.int64)
    X = [I, C % p, (C @ C) % p]
    def to_mat(a):
        d = [(a // 3 ** i) % 3 for i in range(3)]
        return sum(d[i] * X[i] for i in range(3)) % p
    def from_vec(v):
        return int(v[0] + 3 * v[1] + 9 * v[2])
    mats = [to_mat(a) for a in range(27)]
    MUL_A = np.array([[from_vec((mats[a] @ mats[b])[:, 0] % p) for b in range(27)] for a in range(27)])
    ADD = np.array([[from_vec([((a // 3 ** i) + (b // 3 ** i)) % 3 for i in range(3)]) for b in range(27)] for a in range(27)])
    # irreducibility: no root of x^3 + 2x + 1 in GF(3)
    assert all((t ** 3 + 2 * t + 1) % 3 for t in range(3)), 'polynomial has a root'
    # Method B: log tables from a primitive element, found with Method A only for the search
    for g in range(2, 27):
        pw, seen = 1, []
        for _ in range(26):
            seen.append(pw); pw = MUL_A[pw][g]
        if len(set(seen)) == 26:
            break
    exp = seen; log = {v: i for i, v in enumerate(exp)}
    MUL_B = np.zeros((27, 27), dtype=np.int64)
    for a in range(1, 27):
        for b in range(1, 27):
            MUL_B[a][b] = exp[(log[a] + log[b]) % 26]
    assert (MUL_A == MUL_B).all(), 'the two GF(27) multiplications disagree'
    return ADD, MUL_A

def tables(q):
    if q == 27:
        return gf27_tables()
    assert all(q % k for k in range(2, q)), 'only primes and 27 supported'
    a = np.arange(q)
    return (a[:, None] + a[None, :]) % q, (a[:, None] * a[None, :]) % q

def check(fn):
    text = open(fn).read()
    n, r, q = map(int, re.search(r'\((\d+),(\d+)\)-arc in PG\(2,(\d+)\)', text).groups())
    raw = [tuple(map(int, t)) for t in re.findall(r'\((\d+),(\d+),(\d+)\)', text.split('Points', 1)[1])]
    ADD, MUL = tables(q)
    INV = {a: int(np.nonzero(MUL[a] == 1)[0][0]) for a in range(1, q)}
    assert len(raw) == n, f'{len(raw)} points listed, header says {n}'
    assert all(0 <= x < q for P in raw for x in P), 'coordinate out of range'
    assert all(any(P) for P in raw), 'zero vector'
    def canon(v):
        s = INV[next(x for x in v if x)]
        return tuple(int(MUL[s][x]) for x in v)
    pts = [canon(P) for P in raw]
    assert len(set(pts)) == n, 'two listed triples are the same projective point'
    lines = sorted({canon(v) for v in itertools.product(range(q), repeat=3) if any(v)})
    assert len(lines) == q * q + q + 1
    P = np.array(pts)
    counts = []
    for L in lines:
        s = ADD[ADD[MUL[L[0], P[:, 0]], MUL[L[1], P[:, 1]]], MUL[L[2], P[:, 2]]]
        counts.append(int((s == 0).sum()))
    counts = np.array(counts)
    # every point lies on q+1 lines: total incidences must be n(q+1)
    assert counts.sum() == n * (q + 1), 'incidence count wrong'
    ok = counts.max() == r
    print(f'{fn.split("/")[-1].split(chr(92))[-1]:28s} q={q:2d} n={n:3d} r={r:2d}  max on a line={counts.max():2d}  '
          f'lines with r points={int((counts == r).sum()):3d}  incidences={counts.sum()}  {"OK" if ok else "FAIL"}')
    return ok

if __name__ == '__main__':
    res = [check(f) for f in sys.argv[1:]]
    print('ALL OK' if all(res) else 'SOME FAILED', f'({sum(res)}/{len(res)})')
