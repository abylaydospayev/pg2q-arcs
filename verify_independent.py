"""Independent re-check of arc certificates. Shares no code with verify_arc.py.

GF(p) for prime q: numpy arithmetic mod p.
GF(p^m) (q = 25, 27): the field is read from the certificate line
  "Field GF(q) = GF(p)[x]/(poly); an integer a = a0 + p*a1 + ... stands for a0 + a1*x + ...".
  Method A: element -> m x m matrix of "multiply by the element" over GF(p) (powers of the companion matrix);
            product = matrix product, read back from the first column.
  Method B: find a primitive element g, build log/antilog tables, multiply via logs.
  The two multiplication tables must agree on all q*q pairs (and a primitive element must exist,
  which fails if the polynomial is reducible).
Then: parse the point list, reject zero vectors and projective duplicates, count the arc's points
on every one of the q^2+q+1 lines with vectorised table lookups, and compare with the header (n, r).
"""
import re, sys, itertools
import numpy as np

def parse_poly(s, p, m):
    """'x^2 + 4x + 2' -> low coefficients [c0, ..., c_{m-1}] of the monic polynomial of degree m."""
    c = [0] * (m + 1)
    for term in s.replace(' ', '').split('+'):
        mt = re.fullmatch(r'(\d*)(x(?:\^(\d+))?)?', term)
        coef = int(mt.group(1)) if mt.group(1) else 1
        deg = (int(mt.group(3)) if mt.group(3) else 1) if mt.group(2) else 0
        c[deg] = (c[deg] + coef) % p
    assert c[m] == 1 and len([t for t in s.split('+')]) >= 2, 'expected a monic polynomial of degree m'
    return c[:m]

def gf_tables(p, m, low):
    q = p ** m
    C = np.zeros((m, m), dtype=np.int64)              # multiplication by x on the basis 1, x, ..., x^(m-1)
    for j in range(m - 1):
        C[j + 1, j] = 1
    C[:, m - 1] = [(-t) % p for t in low]              # x^m = -(c0 + c1 x + ...)
    X = [np.eye(m, dtype=np.int64)]
    for _ in range(m - 1):
        X.append(X[-1] @ C % p)
    dig = lambda a: [(a // p ** i) % p for i in range(m)]
    from_vec = lambda v: int(sum(int(v[i]) * p ** i for i in range(m)))
    mats = [sum(d * Xi for d, Xi in zip(dig(a), X)) % p for a in range(q)]
    MUL_A = np.array([[from_vec((mats[a] @ mats[b])[:, 0] % p) for b in range(q)] for a in range(q)])
    ADD = np.array([[from_vec([(x + y) % p for x, y in zip(dig(a), dig(b))]) for b in range(q)] for a in range(q)])
    exp = None
    for g in range(2, q):
        pw, seen = 1, []
        for _ in range(q - 1):
            seen.append(pw); pw = MUL_A[pw][g]
        if len(set(seen)) == q - 1:
            exp = seen; break
    assert exp is not None, 'no primitive element: the polynomial is not irreducible'
    log = {v: i for i, v in enumerate(exp)}
    MUL_B = np.zeros((q, q), dtype=np.int64)
    for a in range(1, q):
        for b in range(1, q):
            MUL_B[a][b] = exp[(log[a] + log[b]) % (q - 1)]
    assert (MUL_A == MUL_B).all(), f'the two GF({q}) multiplications disagree'
    return ADD, MUL_A

def tables(q, text):
    if all(q % k for k in range(2, q)):
        a = np.arange(q)
        return (a[:, None] + a[None, :]) % q, (a[:, None] * a[None, :]) % q
    mt = re.search(r'Field GF\((\d+)\) = GF\((\d+)\)\[x\]/\(([^)]*)\)', text)
    assert mt and int(mt.group(1)) == q, 'certificate does not state the field polynomial'
    p = int(mt.group(2)); m = round(np.log(q) / np.log(p)); assert p ** m == q
    return gf_tables(p, m, parse_poly(mt.group(3), p, m))

def check(fn):
    text = open(fn).read()
    n, r, q = map(int, re.search(r'\((\d+),(\d+)\)-arc in PG\(2,(\d+)\)', text).groups())
    raw = [tuple(map(int, t)) for t in re.findall(r'\((\d+),(\d+),(\d+)\)', text.split('Points', 1)[1])]
    ADD, MUL = tables(q, text)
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
