"""Kramer-Mesner sieve over any finite field GF(q), q = p^m (prime powers included).

Field elements are ints 0..q-1 (base-p digits = polynomial coefficients); addition and multiplication
go through q x q lookup tables, so all geometry is vectorised numpy.  Same method as sieve2.py:
a cached pool of cyclic groups per (q, k), every gap cell tried against it with target d = record + 1,
hits verified by enumerating all q^k codewords and saved to found/.

Usage: python sieve3.py <seconds_per_cell> <processes> <cells.json> [per_solve] [max_cells]
"""
import itertools, json, os, pickle, random, sys, time
import numpy as np

MIN_ORB = int(os.environ.get("KM_MIN_ORB", 12)); MAX_ORB = int(os.environ.get("KM_MAX_ORB", 400))
POOL_SIZE = int(os.environ.get("KM_POOL_SIZE", 600)); POOL_SECONDS, STALL = 600, 30
POOL_DIR = os.environ.get("KM_POOL_DIR", "pools")
CONWAY = {2: [1], 3: [1], 4: [1, 1], 8: [1, 1, 0], 9: [2, 2], 16: [1, 0, 0, 1], 25: [2, 4], 27: [1, 2, 0], 32: [1, 0, 1, 0, 0]}
# CONWAY[q] = (c0, c1, ..., c_{m-1}) with x^m = -(c0 + c1 x + ...) ... stored as the low coefficients of
# the monic primitive polynomial x^m + c_{m-1} x^{m-1} + ... + c0  (Conway polynomials)
PRIMES = {2: (2, 1), 3: (3, 1), 4: (2, 2), 5: (5, 1), 7: (7, 1), 8: (2, 3), 9: (3, 2), 11: (11, 1), 13: (13, 1),
          16: (2, 4), 17: (17, 1), 19: (19, 1), 23: (23, 1), 25: (5, 2), 27: (3, 3), 29: (29, 1), 31: (31, 1), 32: (2, 5)}


class Field:
    def __init__(self, q):
        p, m = PRIMES[q]
        self.q, self.p, self.m = q, p, m
        dig = np.array([[(a // p ** i) % p for i in range(m)] for a in range(q)])
        pw = p ** np.arange(m)
        self.ADD = ((dig[:, None, :] + dig[None, :, :]) % p) @ pw
        self.NEG = ((-dig) % p) @ pw
        if m == 1:
            self.MUL = np.outer(np.arange(q), np.arange(q)) % q
        else:
            c = CONWAY[q]
            def times_x(v):                       # v: digit list, multiply by x modulo the polynomial
                top = v[-1]; v = [0] + v[:-1]
                return [(v[i] - top * c[i]) % p for i in range(m)]
            exp = []; v = [1] + [0] * (m - 1)
            for _ in range(q - 1):
                exp.append(sum(d * p ** i for i, d in enumerate(v))); v = times_x(v)
            assert len(set(exp)) == q - 1, 'polynomial not primitive'
            log = {e: i for i, e in enumerate(exp)}
            self.MUL = np.zeros((q, q), dtype=np.int64)
            for a in range(1, q):
                for b in range(1, q):
                    self.MUL[a, b] = exp[(log[a] + log[b]) % (q - 1)]
        self.INV = np.zeros(q, dtype=np.int64)
        for a in range(1, q):
            self.INV[a] = int(np.nonzero(self.MUL[a] == 1)[0][0])
        # sanity: field axioms on a sample
        assert (self.MUL[1] == np.arange(q)).all() and (self.ADD[0] == np.arange(q)).all()

    def dot_rows(self, X, Y):
        """X: (N,k), Y: (k,L) -> (N,L) product over the field."""
        acc = np.zeros((X.shape[0], Y.shape[1]), dtype=np.int64)
        for j in range(X.shape[1]):
            acc = self.ADD[acc, self.MUL[X[:, j][:, None], Y[j][None, :]]]
        return acc

    def inv_matrix(self, M):
        k = len(M); A = np.concatenate([M.copy(), np.eye(k, dtype=np.int64)], 1)
        for c in range(k):
            nz = np.nonzero(A[c:, c])[0]
            if len(nz) == 0:
                return None
            r = c + nz[0]; A[[c, r]] = A[[r, c]]
            A[c] = self.MUL[self.INV[A[c, c]], A[c]]
            for r in range(k):
                if r != c and A[r, c]:
                    A[r] = self.ADD[A[r], self.NEG[self.MUL[A[r, c], A[c]]]]
        return A[:, k:]


class Geometry:
    def __init__(self, k, q):
        self.F = F = Field(q); self.k, self.q = k, q
        V = np.array(list(itertools.product(range(q), repeat=k)), dtype=np.int64)
        V = V[(V != 0).any(1)]
        self.pts = V[V[np.arange(len(V)), (V != 0).argmax(1)] == 1]
        self.N = len(self.pts)
        self.pw = q ** np.arange(k - 1, -1, -1)
        self.lookup = -np.ones(q ** k, dtype=np.int64)
        self.lookup[self.pts @ self.pw] = np.arange(self.N)

    def norm_index(self, V):
        lead = V[np.arange(len(V)), (V != 0).argmax(1)]
        V = self.F.MUL[self.F.INV[lead][:, None], V]
        return self.lookup[V @ self.pw]

    def order(self, M, cap=20000):
        P = M.copy(); I = np.eye(self.k, dtype=np.int64)
        for e in range(1, cap):
            lam = P[0, 0]
            if lam and (P == self.F.MUL[lam, I]).all():
                return e
            P = self.F.dot_rows(P, M)
        return None

    def power(self, M, e):
        R = np.eye(self.k, dtype=np.int64); B = M.copy()
        while e:
            if e & 1:
                R = self.F.dot_rows(R, B)
            B = self.F.dot_rows(B, B); e >>= 1
        return R

    @staticmethod
    def orbits(perm):
        perm = perm.tolist(); lab = [-1] * len(perm); out = []
        for s in range(len(perm)):
            if lab[s] >= 0:
                continue
            orb = []; x = s
            while lab[x] < 0:
                lab[x] = len(out); orb.append(x); x = perm[x]
            out.append(np.array(orb))
        return out, np.array(lab)

    def group_data(self, M, Minv):
        pperm = self.norm_index(self.F.dot_rows(self.pts, M.T))     # p -> M p
        po, plab = self.orbits(pperm)
        if not (MIN_ORB <= len(po) <= MAX_ORB):
            return None
        hperm = self.norm_index(self.F.dot_rows(self.pts, Minv))    # h -> h M^{-1}
        ho, _ = self.orbits(hperm)
        reps = self.pts[[o[0] for o in ho]]
        on = self.F.dot_rows(reps, self.pts.T) == 0
        A = np.stack([np.bincount(plab[row], minlength=len(po)) for row in on])
        return po, A


def build_pool(q, k, seed=0):
    fn = f'{POOL_DIR}/q{q}_k{k}.pkl'
    if os.path.exists(fn):
        return pickle.load(open(fn, 'rb'))
    geo = Geometry(k, q); F = geo.F; rng = np.random.default_rng(seed)
    pool, keys, t0 = [], set(), time.time(); last_new = t0
    while len(pool) < POOL_SIZE and time.time() - t0 < POOL_SECONDS and time.time() - last_new < STALL:
        M = rng.integers(0, q, size=(k, k))
        if F.inv_matrix(M) is None:
            continue
        o = geo.order(M)
        if not o or o < 2:
            continue
        for t in [t for t in range(2, o + 1) if o % t == 0]:
            if geo.N / t > MAX_ORB:              # orbits have size <= t, so there are >= N/t of them
                continue
            S = geo.power(M, o // t)
            gd = geo.group_data(S, F.inv_matrix(S))
            if gd is None:
                continue
            po, A = gd
            key = (tuple(sorted(len(x) for x in po)), tuple(sorted(A.sum(0))), tuple(sorted(A.sum(1))),
                   tuple(sorted((A * A).sum(0))))
            if key in keys:
                continue
            keys.add(key); last_new = time.time()
            pool.append(dict(order=t, po=po, A=A))
    os.makedirs(POOL_DIR, exist_ok=True)
    pickle.dump(pool, open(fn, 'wb'))
    return pool


def min_distance(G, F):
    k, n = G.shape
    best = n
    for chunk in itertools.batched(itertools.product(range(F.q), repeat=k), 20000):
        Msg = np.array(chunk, dtype=np.int64)
        Msg = Msg[(Msg != 0).any(1)]
        if len(Msg):
            best = min(best, int((F.dot_rows(Msg, G) != 0).sum(1).min()))
    return best


def solve(po, A, n, d, maxmult, seconds, workers):
    from ortools.sat.python import cp_model
    m = cp_model.CpModel()
    x = [m.NewIntVar(0, maxmult, f'x{j}') for j in range(len(po))]
    m.Add(sum(len(o) * x[j] for j, o in enumerate(po)) == n)
    for i in range(A.shape[0]):
        m.Add(sum(int(A[i, j]) * x[j] for j in np.nonzero(A[i])[0]) <= n - d)
    s = cp_model.CpSolver()
    s.parameters.max_time_in_seconds = seconds
    s.parameters.num_search_workers = workers
    st = s.Solve(m)
    if st in (cp_model.OPTIMAL, cp_model.FEASIBLE):
        return 'feasible', [s.Value(v) for v in x]
    return ('infeasible' if st == cp_model.INFEASIBLE else 'unknown'), None


_cache = {}

def work(args):
    c, secs, per_solve, workers = args
    q, k, n = c['q'], c['k'], c['n']; d = c['lo'] + 1
    t0 = time.time()
    if (q, k) not in _cache:
        _cache[(q, k)] = (build_pool(q, k), Geometry(k, q))
    pool, geo = _cache[(q, k)]
    maxmult = 1 if n <= geo.N // 2 else 2
    order = list(range(len(pool))); random.Random(n * 1000 + k).shuffle(order)
    stats = {'feasible': 0, 'infeasible': 0, 'unknown': 0, 'unreachable': 0}; found = None; unknown = []
    for gi in order:
        if time.time() - t0 > secs:
            break
        g = pool[gi]
        reach = np.zeros(n + 1, bool); reach[0] = True
        for s_ in (len(o) for o in g['po']):
            nxt = reach.copy()
            for t in range(1, maxmult + 1):
                if s_ * t <= n:
                    nxt[s_ * t:] |= reach[:n + 1 - s_ * t]
            reach = nxt
        if not reach[n]:
            stats['unreachable'] += 1; continue
        st, xs = solve(g['po'], g['A'], n, d, maxmult, per_solve, workers)
        stats[st] += 1
        if st == 'unknown':
            unknown.append(gi)
        if st == 'feasible':
            G = np.array([geo.pts[p] for o, m_ in zip(g['po'], xs) for _ in range(m_) for p in o], dtype=np.int64).T
            dd = min_distance(G, geo.F)
            if dd >= d:
                os.makedirs('found', exist_ok=True)
                tag = f'q{q}_n{n}_k{k}_d{dd}'
                np.save(f'found/{tag}.npy', G)
                json.dump(dict(q=q, n=n, k=k, d=dd, record=c['lo'], upper=c['up'], group_order=g['order'],
                               field_poly=CONWAY.get(q), G=G.tolist()), open(f'found/{tag}.json', 'w'))
                found = dict(d=dd, group_order=g['order'], file=f'found/{tag}.npy')
                break
    return dict(cell=dict(q=q, n=n, k=k, lo=c['lo'], up=c['up']), pool=len(pool), stats=stats,
                unknown=unknown, secs=round(time.time() - t0, 1), found=found)


if __name__ == '__main__':
    import multiprocessing as mp
    secs = float(sys.argv[1]); procs = int(sys.argv[2]); cfile = sys.argv[3]
    per_solve = float(sys.argv[4]) if len(sys.argv) > 4 else 3.0
    maxc = int(sys.argv[5]) if len(sys.argv) > 5 else 10 ** 9
    logname = 'sieve3_log.jsonl'
    cells = [dict(q=q, n=n, k=k, lo=lo, up=up) for q, n, k, lo, up in json.load(open(cfile))]
    done = set()
    if os.path.exists(logname):
        done = {(r['cell']['q'], r['cell']['n'], r['cell']['k']) for r in map(json.loads, open(logname))}
    cells = [c for c in cells if (c['q'], c['n'], c['k']) not in done]
    cells.sort(key=lambda c: (c['k'], c['q'], -(c['up'] - c['lo']), c['n']))
    cells = cells[:maxc]
    qk = sorted({(c['q'], c['k']) for c in cells})
    print(f'{len(cells)} cells, {len(qk)} pools, {secs}s per cell, {procs} processes', flush=True)
    with mp.Pool(procs) as pool:
        for (q, k), p in zip(qk, pool.starmap(build_pool, qk)):
            print(f'pool q={q} k={k}: {len(p)} groups', flush=True)
    workers = max(1, 12 // procs)
    with mp.Pool(procs) as pool, open(logname, 'a') as log:
        for i, r in enumerate(pool.imap_unordered(work, [(c, secs, per_solve, workers) for c in cells])):
            log.write(json.dumps(r) + '\n'); log.flush()
            if r['found']:
                print('*** FOUND', r['cell'], r['found'], flush=True)
            if i % 25 == 0:
                print(i, 'cells', time.strftime('%H:%M:%S'), r['cell'], r['stats'], flush=True)
    print('sieve finished', flush=True)
