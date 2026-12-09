"""A line-by-line Python transcription of check_arcs.m, reading the same arcs_data.m, used to test the logic
of the Magma script and its data file.  GF(q) = GF(p)[x]/(f) with elements as coefficient tuples; E(t) decodes
t in base p exactly as the Magma function does.
Usage: python check_arcs_mirror.py arcs_data.m           (18 of 18 pass)
       python check_arcs_mirror.py arcs_data.m broken    (control: four records are damaged; all four fail)"""
import sys, re, itertools, copy
src = open(sys.argv[1]).read()
py = src.replace('ARCS := [*', '[').replace('*];', ']').replace('<', '(').replace('>', ')')
ARCS = eval(py)
broken = len(sys.argv) > 2
if broken:   # control: damage four records the way the GAP control did
    ARCS = [list(a) for a in ARCS]
    a = ARCS[0]; a[7] = a[7][:-1] + [a[7][0]]                    # repeated point
    a = ARCS[3]; a[5] = a[5] - 1                                 # wrong r
    a = ARCS[8]; a[6] = [(k, v + (1 if i == 0 else -1 if i == 1 else 0)) for i, (k, v) in enumerate(a[6])]  # wrong spectrum
    a = ARCS[12]; a[7] = a[7][:-1]; a[4] -= 1                    # remove a point (may break completeness / r-lines)
good = 0
for A in ARCS:
    fn, q, p, f, n, r, spec, L = A
    e = len(f) - 1
    def mul(a, b):
        c = [0] * (2 * e - 1)
        for i in range(e):
            for j in range(e):
                c[i + j] = (c[i + j] + a[i] * b[j]) % p
        for k in range(2 * e - 2, e - 1, -1):     # reduce by monic f
            t = c[k]
            if t:
                for i in range(e + 1):
                    c[k - e + i] = (c[k - e + i] - t * f[i]) % p
        return tuple(c[:e])
    add = lambda a, b: tuple((x + y) % p for x, y in zip(a, b))
    zero = tuple([0] * e); one = tuple([1] + [0] * (e - 1))
    els = [tuple(c) for c in itertools.product(range(p), repeat=e)]
    inv = {a: next(b for b in els if mul(a, b) == one) for a in els if a != zero}
    E = lambda t: tuple((t // p ** i) % p for i in range(e))
    K = [(E(t // q ** 2), E((t // q) % q), E(t % q)) for t in L]
    def nrm(v):
        if all(x == zero for x in v): return v
        d = next(x for x in v if x != zero); s = inv[d]
        return tuple(mul(s, x) for x in v)
    ip = lambda u, v: add(add(mul(u[0], v[0]), mul(u[1], v[1])), mul(u[2], v[2]))
    proj = all(any(x != zero for x in v) for v in K) and len({nrm(v) for v in K}) == n
    V = list(itertools.product(els, repeat=3))
    P = {nrm(v) for v in V if any(x != zero for x in v)}
    cnt = {u: sum(1 for v in K if ip(u, v) == zero) for u in P}
    # dimension: rank of the 3 x n matrix = 3 iff no nonzero u kills all columns
    dim = 3 if all(c < n for c in cnt.values()) else None
    W = {}
    for u in P: W[n - cnt[u]] = W.get(n - cnt[u], 0) + (q - 1)
    d = min(W)
    wd = set(W.items()) | {(0, 1)} == {(0, 1)} | {(n - k, (q - 1) * c) for k, c in spec}
    rl = [u for u in P if cnt[u] == r]
    Kn = {nrm(v) for v in K}
    comp = all(any(ip(u, x) == zero for u in rl) for x in P - Kn)
    ok = proj and dim == 3 and d == n - r and wd and comp
    good += ok
    print(f"{fn}: q={q} n={n} r={r} | projective {proj}, dim {dim}, d={d} (n-r={n-r}), weights = spectrum {wd}, complete {comp} -> {ok}")
print(good, 'of', len(ARCS), 'arcs pass all checks')
