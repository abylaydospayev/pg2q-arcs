"""Largest set of extra points that can be added to an arc without exceeding r on any line
(exhaustive over subsets of the free points). Uses verify_arc's independent field.
Usage: python grow_free.py file.json [out.json]"""
import json, sys, itertools
sys.argv, args = sys.argv[:1], sys.argv[1:]
import importlib.util
spec = importlib.util.spec_from_file_location('va', __import__('os').path.join(__import__('os').path.dirname(__import__('os').path.abspath(__file__)), '..', 'verify_arc.py'))
src = open(spec.origin).read().replace('\nmain(sys.argv[1])', '')
ns = {}; exec(compile(src, spec.origin, 'exec'), ns)
d = json.load(open(args[0])); q = d['q']
q, ADD, MUL = ns['make_field'](3, 3, d['field_poly'])
INV = {a: next(b for b in range(q) if MUL[a][b] == 1) for a in range(1, q)}
def norm(v):
    s = INV[next(x for x in v if x)]; return tuple(MUL[s][x] for x in v)
def dot(u, v):
    s = 0
    for a, b in zip(u, v): s = ADD[s][MUL[a][b]]
    return s
G = d['G']; n = len(G[0]); r = n - d['d']
cols = [norm([G[i][j] for i in range(3)]) for j in range(n)]
allp = sorted({norm(v) for v in itertools.product(range(q), repeat=3) if any(v)})
inside = set(cols)
cnt = {L: sum(dot(L, P) == 0 for P in cols) for L in allp}
free = [P for P in allp if P not in inside and all(dot(L, P) for L in allp if cnt[L] == r)]
print('free points:', len(free))
on = {P: [L for L in allp if dot(L, P) == 0] for P in free}
best = ()
for size in range(len(free), 0, -1):
    for S in itertools.combinations(free, size):
        load = {}
        ok = True
        for P in S:
            for L in on[P]:
                load[L] = load.get(L, 0) + 1
                if cnt[L] + load[L] > r: ok = False; break
            if not ok: break
        if ok: best = S; break
    if best: break
print('can add', len(best), 'points at once -> arc of size', n + len(best))
if best and len(args) > 1:
    new = cols + list(best)
    Gn = [[P[i] for P in new] for i in range(3)]
    json.dump(dict(d, n=len(new), d=len(new) - r, how=d['how'] + f' + {len(best)} free points', G=Gn), open(args[1], 'w'))
    print('saved', args[1])
