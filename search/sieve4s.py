"""Second-wave sieve over GF(q): adds two things to sieve3.py.

1. Non-cyclic groups.  For a cyclic group <S> from a random element, solve the linear system
   B S = S^r B over GF(q) (B in the normaliser of <S>; r = 1 gives the centraliser) and take
   H = <S, B>.  Orbits of H are unions of <S>-orbits glued by B, so H gives KM systems that the
   cyclic pool never produces.
2. One-point extension.  For every group, KM also looks for [n-1, k, lo] codes (several, with
   no-good cuts).  Adding one point P to such a code gives [n, k, lo+1] exactly when P lies on none
   of the hyperplanes that meet the code in n-1-lo points.  The added point breaks the symmetry, so
   this reaches codes that no group-invariant search sees.

Every hit is re-verified by enumerating all q^k codewords, then saved to found/.
Usage: python sieve4s.py <seconds_per_cell> <processes> <cells.json> [per_solve] [max_cells]
"""
import json, os, pickle, random, sys, time
import numpy as np
import sieve3
from sieve3 import Geometry, min_distance
MIN_ORB, MAX_ORB = sieve3.MIN_ORB, sieve3.MAX_ORB

NORM_POOL, NORM_SECONDS, NORM_STALL = 400, 500, 40


def nullspace(F, C):
    """Basis of {x : C x = 0} over the field."""
    C = C.copy(); rows, cols = C.shape; piv = []; r = 0
    for c in range(cols):
        nz = np.nonzero(C[r:, c])[0]
        if len(nz) == 0:
            continue
        p = r + nz[0]; C[[r, p]] = C[[p, r]]
        C[r] = F.MUL[F.INV[C[r, c]], C[r]]
        for i in range(rows):
            if i != r and C[i, c]:
                C[i] = F.ADD[C[i], F.NEG[F.MUL[C[i, c], C[r]]]]
        piv.append(c); r += 1
        if r == rows:
            break
    free = [c for c in range(cols) if c not in piv]
    basis = []
    for f in free:
        x = np.zeros(cols, dtype=np.int64); x[f] = 1
        for i, c in enumerate(piv):
            x[c] = F.NEG[C[i, f]]
        basis.append(x)
    return basis


def normaliser_elements(geo, S, Sr):
    """Basis of {B : B S = Sr B}, as k x k matrices."""
    F, k = geo.F, geo.k
    C = np.zeros((k * k, k * k), dtype=np.int64)
    for i in range(k):
        for j in range(k):
            row = i * k + j
            for l in range(k):
                C[row, i * k + l] = F.ADD[C[row, i * k + l], S[l, j]]                 # (B S)_ij
                C[row, l * k + j] = F.ADD[C[row, l * k + j], F.NEG[Sr[i, l]]]         # -(Sr B)_ij
    return [b.reshape(k, k) for b in nullspace(F, C)]


def union_orbits(perms, N):
    parent = list(range(N))
    def find(x):
        while parent[x] != x:
            parent[x] = parent[parent[x]]; x = parent[x]
        return x
    for perm in perms:
        for a, b in enumerate(perm.tolist()):
            ra, rb = find(a), find(b)
            if ra != rb:
                parent[ra] = rb
    roots = {}; lab = np.empty(N, dtype=np.int64)
    for x in range(N):
        lab[x] = roots.setdefault(find(x), len(roots))
    po = [[] for _ in roots]
    for x in range(N):
        po[lab[x]].append(x)
    return [np.array(o) for o in po], lab


def build_norm_pool(q, k, seed=1):
    fn = f'{sieve3.POOL_DIR}/q{q}_k{k}_norm.pkl'
    if os.path.exists(fn):
        return pickle.load(open(fn, 'rb'))
    geo = Geometry(k, q); F = geo.F; rng = np.random.default_rng(seed)
    pool, keys, t0 = [], set(), time.time(); last_new = t0
    while len(pool) < NORM_POOL and time.time() - t0 < NORM_SECONDS and time.time() - last_new < NORM_STALL:
        M = rng.integers(0, q, size=(k, k))
        if F.inv_matrix(M) is None:
            continue
        o = geo.order(M)
        if not o or o < 2:
            continue
        divs = [t for t in range(2, o + 1) if o % t == 0 and geo.N / t <= 4 * MAX_ORB]
        if not divs:
            continue
        t = int(rng.choice(divs)); S = geo.power(M, o // t)
        units = [r for r in range(1, t) if np.gcd(r, t) == 1]
        r = 1 if rng.random() < 0.4 or len(units) == 1 else int(rng.choice(units[1:]))
        basis = normaliser_elements(geo, S, geo.power(S, r))
        if len(basis) < 2:
            continue
        for _ in range(3):
            coeffs = rng.integers(0, q, size=len(basis))
            B = np.zeros((k, k), dtype=np.int64)
            for c, b in zip(coeffs, basis):
                B = F.ADD[B, F.MUL[c, b]]
            Binv = F.inv_matrix(B)
            if Binv is None:
                continue
            Sinv = F.inv_matrix(S)
            pp = [geo.norm_index(F.dot_rows(geo.pts, X.T)) for X in (S, B)]
            po, plab = union_orbits(pp, geo.N)
            if not (MIN_ORB <= len(po) <= MAX_ORB):
                continue
            hp = [geo.norm_index(F.dot_rows(geo.pts, X)) for X in (Sinv, Binv)]
            ho, _ = union_orbits(hp, geo.N)
            reps = geo.pts[[o_[0] for o_ in ho]]
            on = F.dot_rows(reps, geo.pts.T) == 0
            A = np.stack([np.bincount(plab[row], minlength=len(po)) for row in on])
            key = (tuple(sorted(len(x) for x in po)), tuple(sorted(A.sum(0))), tuple(sorted(A.sum(1))),
                   tuple(sorted((A * A).sum(0))))
            if key in keys:
                continue
            keys.add(key); last_new = time.time()
            pool.append(dict(order=(t, r), po=po, A=A, gens=[S.tolist(), B.tolist()]))
    os.makedirs(sieve3.POOL_DIR, exist_ok=True)
    pickle.dump(pool, open(fn, 'wb'))
    return pool


def solve_many(po, A, n, d, maxmult, seconds, workers, count, at_least=False):
    """Up to `count` distinct KM solutions (no-good cuts between them, binary case only).
    at_least: at least n points instead of exactly n (arcs: line bound n - d = r stays fixed, so a larger set
    is a larger arc; otherwise groups whose orbit sizes cannot sum to exactly n would be skipped)."""
    from ortools.sat.python import cp_model
    m = cp_model.CpModel()
    x = [m.NewIntVar(0, maxmult, f'x{j}') for j in range(len(po))]
    total = sum(len(o) * x[j] for j, o in enumerate(po))
    m.Add(total >= n) if at_least else m.Add(total == n)
    for i in range(A.shape[0]):
        m.Add(sum(int(A[i, j]) * x[j] for j in np.nonzero(A[i])[0]) <= n - d)
    sols, status = [], 'unknown'; t_end = time.time() + seconds
    for _ in range(count):
        s = cp_model.CpSolver()
        s.parameters.max_time_in_seconds = max(0.5, t_end - time.time())
        s.parameters.num_search_workers = workers
        s.parameters.random_seed = len(sols)
        st = s.Solve(m)
        if st in (cp_model.OPTIMAL, cp_model.FEASIBLE):
            v = [s.Value(xx) for xx in x]; status = 'feasible'
            if at_least:                                          # grow it: largest set for this group
                for xx, vv in zip(x, v):
                    m.AddHint(xx, vv)
                m.Maximize(total)
                s2 = cp_model.CpSolver()
                s2.parameters.max_time_in_seconds = max(1.0, seconds)
                s2.parameters.num_search_workers = workers
                if s2.Solve(m) in (cp_model.OPTIMAL, cp_model.FEASIBLE):
                    v = [s2.Value(xx) for xx in x]
                sols.append(v)
                break
            sols.append(v)
            if maxmult > 1:
                break
            on = [x[j] for j in range(len(v)) if v[j]]
            m.Add(sum(on) <= len(on) - 1)
        else:
            if not sols:
                status = 'infeasible' if st == cp_model.INFEASIBLE else 'unknown'
            break
    return status, sols


def try_extend(geo, cols, lo, on_count=None):
    """cols: (k, n-1) code with d >= lo.  Return a point P giving an [n, k, lo+1] code, or None."""
    F = geo.F; n1 = cols.shape[1]
    if on_count is None:
        on_count = (F.dot_rows(geo.pts, cols) == 0).sum(1)       # points of the code on each hyperplane
    worst = geo.pts[on_count >= n1 - lo]                          # hyperplanes whose codeword has weight <= lo
    if len(worst) == 0:
        return None
    covered = np.zeros(geo.N, bool)
    for i in range(0, len(worst), 256):
        covered |= (F.dot_rows(worst[i:i + 256], geo.pts.T) == 0).any(0)
        if covered.all():
            return None
    free = np.nonzero(~covered)[0]
    return geo.pts[free[0]] if len(free) else None


def solve_enum(po, A, n, d, maxmult, seconds, on_solution, limit):
    """One CP-SAT search that enumerates solutions; on_solution runs on each one as it is found and
    the search stops when it returns something (a verified find), after `limit` solutions, or at the
    time limit."""
    from ortools.sat.python import cp_model
    m = cp_model.CpModel()
    x = [m.NewIntVar(0, maxmult, f'x{j}') for j in range(len(po))]
    m.Add(sum(len(o) * x[j] for j, o in enumerate(po)) == n)
    for i in range(A.shape[0]):
        m.Add(sum(int(A[i, j]) * x[j] for j in np.nonzero(A[i])[0]) <= n - d)

    class Collector(cp_model.CpSolverSolutionCallback):
        def __init__(self):
            super().__init__(); self.count = 0; self.hit = None
        def on_solution_callback(self):
            self.count += 1
            r = on_solution([self.Value(v) for v in x])
            if r is not None:
                self.hit = r; self.StopSearch()
            elif self.count >= limit:
                self.StopSearch()

    cb = Collector(); s = cp_model.CpSolver()
    s.parameters.max_time_in_seconds = seconds
    s.parameters.enumerate_all_solutions = True               # requires a single search worker
    s.parameters.num_search_workers = 1
    st = s.Solve(m, cb)
    if cb.count:
        return 'feasible', cb.count, cb.hit
    return ('infeasible' if st == cp_model.INFEASIBLE else 'unknown'), 0, None


def save_find(c, G, dd, how):
    q, k, n = c['q'], c['k'], G.shape[1]
    os.makedirs('found', exist_ok=True)
    tag = f'q{q}_n{n}_k{k}_d{dd}'
    np.save(f'found/{tag}.npy', G)
    json.dump(dict(q=q, n=n, k=k, d=dd, record=c['lo'], upper=c['up'], how=how, field_poly=sieve3.CONWAY.get(q),
                   G=G.tolist()), open(f'found/{tag}.json', 'w'))
    return dict(d=dd, how=how, file=f'found/{tag}.npy')


_cache = {}
CAND_MAX, ENUM_LIMIT = 300, 400
SETS_ONLY = os.environ.get('KM_SETS') == '1'      # arcs: point sets, no repeated points
_hlab = {}


def hyperplane_labels(geo, g, gi):
    """Hyperplane -> row of A, rebuilt from the stored generators (union_orbits is deterministic, so
    the orbit order matches the one used when A was built)."""
    key = (geo.q, geo.k, gi)
    if key not in _hlab:
        F = geo.F
        hp = [geo.norm_index(F.dot_rows(geo.pts, F.inv_matrix(np.array(X, dtype=np.int64)))) for X in g['gens']]
        ho, lab = union_orbits(hp, geo.N)
        assert len(ho) == g['A'].shape[0]
        _hlab[key] = lab
    return _hlab[key]


def work(args):
    c, secs, per_solve, workers = args
    q, k, n, lo = c['q'], c['k'], c['n'], c['lo']
    t0 = time.time()
    if (q, k) not in _cache:
        pools = [] if os.environ.get('KM_SKIP_BIG') == '1' else [('norm', g) for g in build_norm_pool(q, k)] + [('cyc', g) for g in sieve3.build_pool(q, k)]
        sdir = os.environ.get('KM_SMALL_DIR')
        if sdir and os.path.exists(f'{sdir}/q{q}_k{k}_small.pkl'):
            def gkey(g):
                A = np.asarray(g['A']); return (tuple(sorted(len(x) for x in g['po'])), tuple(sorted(A.sum(0))), tuple(sorted(A.sum(1))), tuple(sorted((A * A).sum(0))))
            have = {gkey(g) for _, g in pools}
            small = [g for g in pickle.load(open(f'{sdir}/q{q}_k{k}_small.pkl', 'rb')) if os.environ.get('KM_SMALL_NODEDUP') == '1' or gkey(g) not in have]
            pools = [('small', g) for g in small] + pools
            if os.environ.get('KM_SMALL_ONLY') == '1':
                pools = [x for x in pools if x[0] == 'small']
        _cache[(q, k)] = (pools, Geometry(k, q))
    pools, geo = _cache[(q, k)]; F = geo.F
    order = list(range(len(pools))); random.Random(n * 7919 + k).shuffle(order)
    order.sort(key=lambda i: {'small': 0, 'norm': 1}.get(pools[i][0], 2))   # small groups, then normaliser, then cyclic; each shuffled
    st_all = {'direct': {}, 'extend': {}, 'ext_codes': 0}; found = None
    cand, cand_d, cand_how = [], [], []

    def build(g, xs):
        return np.array([geo.pts[p] for o, m_ in zip(g['po'], xs) for _ in range(m_) for p in o], dtype=np.int64).T

    for gi in order:
        if time.time() - t0 > secs or found:
            break
        kind, g = pools[gi]
        sizes = [len(o) for o in g['po']]
        g.setdefault('sizes', np.array(sizes, dtype=np.int64))
        for target_n, target_d, mode in ((n, lo + 1, 'direct'), (n - 1, lo, 'extend')):
            if found or time.time() - t0 > secs:
                break
            if mode == 'direct' and kind == 'cyc' and len(g['po']) <= c.get('cyc_done_maxorb', 0):
                continue                                          # pass 1 already ran cyclic direct KM on these
            maxmult = 1 if (SETS_ONLY or target_n <= geo.N // 2) else 2
            reach = np.zeros(target_n + 1, bool); reach[0] = True
            for s_ in sizes:
                nxt = reach.copy()
                for t in range(1, maxmult + 1):
                    if s_ * t <= target_n:
                        nxt[s_ * t:] |= reach[:target_n + 1 - s_ * t]
                reach = nxt
            at_least = SETS_ONLY and mode == 'direct'
            if not reach[target_n] and not at_least:
                continue
            if mode == 'direct':
                status, sols = solve_many(g['po'], g['A'], target_n, target_d, maxmult, per_solve, workers, 1, at_least)
                st_all['direct'][status] = st_all['direct'].get(status, 0) + 1
                for xs in sols:
                    cols = build(g, xs); dd = min_distance(cols, F)
                    if dd >= lo + 1:
                        found = save_find(c, cols, dd, f'direct via {kind} group {g["order"]}')
                continue

            def on_solution(xs, g=g, kind=kind):
                # Everything from the orbit matrix A: (A x)_i = points of the code on every hyperplane of
                # orbit i.  The points lying on some hyperplane of orbit i form a G-invariant set, i.e. a
                # union of point orbits, namely the orbits j with A[i, j] > 0.  So a new point P can raise
                # the distance iff some point orbit meets no critical hyperplane orbit.
                x = np.array(xs, dtype=np.int64); Ax = g['A'] @ x; n1 = int((x * g['sizes']).sum())
                st_all['ext_codes'] += 1
                crit = Ax >= n1 - lo
                free_mask = ~(g['A'][crit] > 0).any(0)
                if SETS_ONLY:
                    free_mask &= (x == 0)                     # the new point must not be in the set already
                free = np.nonzero(free_mask)[0]
                if len(cand) < CAND_MAX:
                    cand.append(build(g, xs).astype(np.uint8)); cand_d.append(n1 - int(Ax.max()))
                    cand_how.append(f'{kind} {g["order"]}')
                if len(free) == 0:
                    return None
                ext = np.concatenate([build(g, xs), geo.pts[g['po'][free[0]][0]][:, None]], 1)
                dd = min_distance(ext, F)
                return (ext, dd) if dd >= lo + 1 else None

            status, cnt, hit = solve_enum(g['po'], g['A'], target_n, target_d, maxmult, 2 * per_solve,
                                          on_solution, ENUM_LIMIT)
            st_all['extend'][status] = st_all['extend'].get(status, 0) + 1
            if hit:
                found = save_find(c, hit[0], hit[1], f'extend via {kind} group {g["order"]}')
    if cand:                                                      # codes at the record level, for gluing / descent
        os.makedirs('candidates', exist_ok=True)
        np.savez_compressed(f'candidates/q{q}_n{n - 1}_k{k}_d{lo}_{sieve3.POOL_DIR}.npz', G=np.stack(cand), d=np.array(cand_d),
                            how=np.array(cand_how))
    return dict(cell=dict(q=q, n=n, k=k, lo=lo, up=c['up']), stats=st_all, secs=round(time.time() - t0, 1),
                cand=len(cand), cand_dmax=max(cand_d) if cand_d else None, found=found)


if __name__ == '__main__':
    import multiprocessing as mp
    secs = float(sys.argv[1]); procs = int(sys.argv[2]); cfile = sys.argv[3]
    per_solve = float(sys.argv[4]) if len(sys.argv) > 4 else 5.0
    maxc = int(sys.argv[5]) if len(sys.argv) > 5 else 10 ** 9
    logname = os.environ.get('KM_LOG', 'sieve4_log.jsonl')
    raw = json.load(open(cfile))
    cells = [dict(q=r[0], n=r[1], k=r[2], lo=r[3], up=r[4], cyc_done_maxorb=r[5] if len(r) > 5 else 0) for r in raw]
    done = set()
    if os.path.exists(logname):
        done = {(r['cell']['q'], r['cell']['n'], r['cell']['k']) for r in map(json.loads, open(logname))}
    cells = [c for c in cells if (c['q'], c['n'], c['k']) not in done][:maxc]
    qk = sorted({(c['q'], c['k']) for c in cells})
    print(f'{len(cells)} cells, {len(qk)} (q,k), {secs}s per cell, {procs} processes', flush=True)
    with mp.Pool(procs) as pool:
        for (q, k), p in zip(qk, pool.starmap(build_norm_pool, qk)):
            print(f'normaliser pool q={q} k={k}: {len(p)} groups', flush=True)
        list(pool.starmap(sieve3.build_pool, qk))
    workers = max(1, 32 // procs) if os.cpu_count() >= 32 else max(1, os.cpu_count() // procs)
    with mp.Pool(procs) as pool, open(logname, 'a') as log:
        for i, r in enumerate(pool.imap_unordered(work, [(c, secs, per_solve, workers) for c in cells])):
            log.write(json.dumps(r) + '\n'); log.flush()
            if r['found']:
                print('*** FOUND', r['cell'], r['found'], flush=True)
            if i % 20 == 0:
                print(i, 'cells', time.strftime('%H:%M:%S'), r['cell'], r['stats'], flush=True)
    print('sieve finished', flush=True)
