"""Characteristic-2 version (q = 16, 32): pool of small groups H <= PGL(3,q) built by closure from structured generators, for Kramer-Mesner arc searches.

The <S,B> normaliser pools only contain groups with a cyclic normal subgroup <S>. This builder samples
other families and keeps every group with at most CAP elements:
  mono     2-3 monomial matrices (permutation x diagonal of roots of unity): A4, S4, C3^2:C2, ...
  uni      2 unitriangular matrices (q = 27 only, 3-groups such as C3^2, C3^3, Heisenberg)
  unimono  a unitriangular matrix with a monomial one (q = 27)
  quat     Q8, SL(2,3) and their products with C_m, embedded as diag(X, 1)
  quatsym  the same groups through the symmetric square PGL(2) -> PGL(3) (V4, A4, S4 on a conic)
Groups are deduplicated by orbit invariants; with a reference pool dir, groups already there are dropped.

Usage: python -u group_pool2.py <q> <seconds> <out_dir> <seed> [ref_pool_dir]
Writes <out_dir>/q{q}_k3_small_s{seed}.pkl in the pool format sieve4s.py uses (merge with merge_pools.py).
"""
import os, sys, time, pickle, collections
import numpy as np
from sieve3 import Geometry
from sieve4s import union_orbits

q, seconds, out_dir, seed = int(sys.argv[1]), float(sys.argv[2]), sys.argv[3], int(sys.argv[4])
ref_dir = sys.argv[5] if len(sys.argv) > 5 else None
CAP, MIN_ORB, MAX_ORB = int(os.environ.get('KM_CAP', '220')), 8, 300
geo = Geometry(3, q); F = geo.F; k = 3
rng = np.random.default_rng(7777 * q + seed)
I3 = np.eye(3, dtype=np.int64)
NEG = np.array([int(np.nonzero(F.ADD[a] == 0)[0][0]) for a in range(q)])
char = {16: 2, 32: 2}[q]
order1 = {}
for a in range(1, q):
    x, e = a, 1
    while x != 1:
        x, e = F.MUL[x, a], e + 1
    order1[a] = e
prim = next(a for a in range(1, q) if order1[a] == q - 1)
pw = [1]
for _ in range(q - 2):
    pw.append(int(F.MUL[pw[-1], prim]))
divs = [m for m in range(2, q) if (q - 1) % m == 0 and m <= 30]
SQRT = {}
for a in range(q):
    SQRT.setdefault(int(F.MUL[a, a]), a)


def mul(X, Y):
    return F.dot_rows(X, Y)


def norm(X):
    f = X.ravel()
    v = f[np.nonzero(f)[0][0]]
    return F.MUL[F.INV[v], X]


def closure(gens):
    I = norm(I3.copy()); seen = {I.tobytes(): I}; frontier = [I]
    while frontier:
        new = []
        for X in frontier:
            for G in gens:
                Y = norm(mul(X, G)); key = Y.tobytes()
                if key not in seen:
                    seen[key] = Y; new.append(Y)
                    if len(seen) > CAP:
                        return None
        frontier = new
    return list(seen.values())


def monomial(m):
    perm = rng.permutation(3); M = np.zeros((3, 3), dtype=np.int64)
    for i in range(3):
        M[i, perm[i]] = pw[((q - 1) // m) * int(rng.integers(0, m))]
    return M


def unitri():
    return np.array([[1, rng.integers(0, q), rng.integers(0, q)], [0, 1, rng.integers(0, q)], [0, 0, 1]], dtype=np.int64)


def quat2():
    """2x2 matrices i, j with i^2 = j^2 = -1, ij = -ji, plus w of order 3 normalising <i, j> (char != 2)."""
    m1 = NEG[1]
    while True:
        a = int(rng.integers(0, q)); t = F.ADD[m1, NEG[F.MUL[a, a]]]
        if int(t) in SQRT:
            b = SQRT[int(t)]; break
    i = np.array([[0, 1], [m1, 0]], dtype=np.int64)
    j = np.array([[a, b], [b, NEG[a]]], dtype=np.int64)
    ij = F.dot_rows(i, j)
    half = F.INV[F.ADD[1, 1]]
    s = F.ADD[F.ADD[np.eye(2, dtype=np.int64), i], F.ADD[j, ij]]
    w = F.MUL[NEG[half], s]
    return i, j, w


def block(X, c=1):
    M = np.zeros((3, 3), dtype=np.int64); M[:2, :2] = X; M[2, 2] = c
    return M


def sym2(X):
    a, b, c, d = (int(v) for v in X.ravel())
    m, ad = F.MUL, F.ADD
    two = ad[1, 1]
    return np.array([[m[a, a], m[a, b], m[b, b]],
                     [m[two, m[a, c]], ad[m[a, d], m[b, c]], m[two, m[b, d]]],
                     [m[c, c], m[c, d], m[d, d]]], dtype=np.int64)


SUB = {}                                     # subfields GF(2) and GF(4) (q = 16) / GF(2) (q = 32) as element lists
SUB[2] = [0, 1]
if q == 16:
    w = pw[5]; SUB[4] = [0, 1, w, int(F.MUL[w, w])]


def subfield_matrix(s):
    while True:
        M = np.array([[SUB[s][int(rng.integers(0, s))] for _ in range(3)] for _ in range(3)], dtype=np.int64)
        if F.inv_matrix(M) is not None:
            return M


def small_order(M, cap=40):
    X, e = norm(M), 1
    I = norm(I3.copy())
    while not (X == I).all():
        X = norm(mul(X, M)); e += 1
        if e > cap:
            return None
    return e


def sub_elem(s):
    """A random element of PGL(3,s) of order <= 40 (rejection sampling)."""
    while True:
        M = subfield_matrix(s)
        if small_order(M) is not None:
            return M


def gl2_small():
    """A random element of GL(2,q) of small order (<= 40), for the symmetric-square family."""
    while True:
        X = rng.integers(0, q, size=(2, 2)).astype(np.int64)
        if F.inv_matrix(X) is None:
            continue
        Y, e = X.copy(), 1
        while not (Y == np.eye(2, dtype=np.int64)).all() and e <= 60:
            Y = F.dot_rows(Y, X); e += 1
        if e <= 60:
            return X


def conj(M, P):
    return mul(mul(P, M), F.inv_matrix(P))


def sample():
    fam = rng.choice(FAMS)
    if fam == 'mono':
        m1, m2 = int(rng.choice(divs)), int(rng.choice(divs))
        gens = [monomial(m1), monomial(m2)] + ([monomial(int(rng.choice(divs)))] if rng.random() < 0.3 else [])
    elif fam == 'uni':
        gens = [unitri(), unitri()]
    elif fam == 'unimono':
        gens = [unitri(), monomial(int(rng.choice(divs)))]
    elif fam in ('sub2', 'sub4'):
        s_ = 2 if fam == 'sub2' else 4
        gens = [sub_elem(s_), sub_elem(s_)]
    elif fam == 'sub4mono':
        gens = [sub_elem(4 if q == 16 else 2), monomial(int(rng.choice(divs)))]
    elif fam == 'sym2':
        gens = [sym2(gl2_small()), sym2(gl2_small())]
    elif fam == 'sym2sub':                       # SL(2, subfield) on the conic: A5, A4, S3, D10 ...
        s_ = 4 if q == 16 else 2
        def m2():
            while True:
                X = np.array([[SUB[s_][int(rng.integers(0, s_))] for _ in range(2)] for _ in range(2)], dtype=np.int64)
                if F.inv_matrix(X) is not None:
                    return X
        gens = [sym2(m2()), sym2(m2())] + ([monomial(int(rng.choice(divs)))] if rng.random() < 0.3 else [])
    else:
        i, j, w = quat2()
        two = [i, j] + ([w] if rng.random() < 0.5 else [])
        if fam == 'quat':
            gens = [block(x) for x in two]
            if rng.random() < 0.4:
                gens.append(block(np.eye(2, dtype=np.int64), pw[((q - 1) // int(rng.choice(divs))) * int(rng.integers(1, 30)) % (q - 1)]))
        else:
            gens = [sym2(x) for x in two]
    return fam, [g for g in gens if F.inv_matrix(g) is not None]


FAMS = ['mono', 'uni', 'unimono', 'sub2', 'sym2', 'sym2sub', 'sub4mono'] + (['sub4'] if q == 16 else [])


def gkey(po, A):
    return (tuple(sorted(len(x) for x in po)), tuple(sorted(A.sum(0))), tuple(sorted(A.sum(1))), tuple(sorted((A * A).sum(0))))


keys = set()
if ref_dir:
    for fn in (f'{ref_dir}/q{q}_k3.pkl', f'{ref_dir}/q{q}_k3_norm.pkl'):
        if os.path.exists(fn):
            keys |= {gkey(g['po'], np.asarray(g['A'])) for g in pickle.load(open(fn, 'rb'))}
n_ref = len(keys)
pool, t0, tried, fams = [], time.time(), 0, collections.Counter()
while time.time() - t0 < seconds:
    tried += 1
    fam, gens = sample()
    if len(gens) < 2:
        continue
    H = closure(gens)
    if H is None or len(H) < 4:
        continue
    pp = [geo.norm_index(F.dot_rows(geo.pts, X.T)) for X in gens]
    po, plab = union_orbits(pp, geo.N)
    if not (MIN_ORB <= len(po) <= MAX_ORB):
        continue
    hp = [geo.norm_index(F.dot_rows(geo.pts, F.inv_matrix(X))) for X in gens]
    ho, _ = union_orbits(hp, geo.N)
    reps = geo.pts[[o_[0] for o_ in ho]]
    on = F.dot_rows(reps, geo.pts.T) == 0
    A = np.stack([np.bincount(plab[row], minlength=len(po)) for row in on])
    key = gkey(po, A)
    if key in keys:
        continue
    fam = str(fam); keys.add(key); fams[fam] += 1
    pool.append(dict(order=(fam, len(H)), po=po, A=A, gens=[x.tolist() for x in gens]))
os.makedirs(out_dir, exist_ok=True)
with open(f'{out_dir}/q{q}_k3_small_s{seed}.pkl', 'wb') as fh:
    pickle.dump(pool, fh)
sizes = collections.Counter(g['order'][1] for g in pool)
print(f'q={q} seed={seed}: {len(pool)} new groups (ref had {n_ref}) from {tried} tries in {time.time() - t0:.0f}s; '
      f'by family {dict(fams)}; by |H| {dict(sorted(sizes.items()))}', flush=True)
