"""Check the symmetry stated in an arc certificate and list one point per orbit.

For each certificate file, read the points and the matrices that generate the group H
(acting on column vectors), build H as a subgroup of PGL(3,q) with the same independent
field arithmetic as verify_arc.py, and report the order of H, whether it is abelian or
cyclic, the orbits of H on the arc, and the points that do not form whole orbits.
Only the Python standard library is used.

Usage: python check_orbits.py arc_288_12_PG2_27.txt [more files]
"""
import re, sys
from verify_arc import load, make_field

def field(q, f):
    p = {16: 2, 25: 5, 27: 3}.get(q, q); m = {16: 4, 25: 2, 27: 3}.get(q, 1)
    if m > 1:
        return make_field(p, m, f)[1:]
    return [[(a + b) % q for b in range(q)] for a in range(q)], [[a * b % q for b in range(q)] for a in range(q)]

def main(fn):
    d = load(fn); q = d['q']; ADD, MUL = field(q, d['field_poly'])
    INV = {a: next(b for b in range(q) if MUL[a][b] == 1) for a in range(1, q)}
    def norm(v):
        s = INV[next(x for x in v if x)]; return tuple(MUL[s][x] for x in v)
    def dot(u, v):
        s = 0
        for a, b in zip(u, v): s = ADD[s][MUL[a][b]]
        return s
    def mat(A, B):                          # 3x3 product, entries as tuples of rows
        return tuple(tuple(dot(A[i], [B[k][j] for k in range(3)]) for j in range(3)) for i in range(3))
    def mkey(A):                            # projective class of a matrix
        flat = [x for row in A for x in row]; s = INV[next(x for x in flat if x)]
        return tuple(MUL[s][x] for x in flat)
    def act(A, P): return norm([dot(A[i], P) for i in range(3)])
    text = open(fn).read().split('Points', 1)[0]
    gens = [tuple(tuple(int(x) for x in row) for row in re.findall(r'\[(\d+),(\d+),(\d+)\]', g))
            for g in re.findall(r'\[\[\d+,\d+,\d+\],\[\d+,\d+,\d+\],\[\d+,\d+,\d+\]\]', text)]
    I = ((1, 0, 0), (0, 1, 0), (0, 0, 1))
    H = {mkey(I): I}; frontier = [I]
    while frontier:
        new = []
        for X in frontier:
            for g in gens:
                Y = mat(g, X); k = mkey(Y)
                if k not in H: H[k] = Y; new.append(Y)
        frontier = new
    els = list(H.values())
    abelian = all(mkey(mat(a, b)) == mkey(mat(b, a)) for a in els for b in els)
    def order(A):
        k, X = 1, A
        while mkey(X) != mkey(I): X = mat(A, X); k += 1
        return k
    orders = sorted(order(A) for A in els)
    dist = {k: orders.count(k) for k in sorted(set(orders))}
    cyc = [A for A in els if order(A) == len(els)]
    arc = {norm([d['G'][i][j] for i in range(3)]) for j in range(len(d['G'][0]))}
    seen, whole, partial = set(), [], []
    for P in sorted(arc):
        if P in seen: continue
        orb = {act(A, P) for A in els}; seen |= orb
        (whole if orb <= arc else partial).append((min(orb), len(orb), orb))
    extra = sorted(set().union(*[o & arc for _, _, o in partial])) if partial else []
    print(fn)
    print(f'  q={q}, n={len(arc)}, |H|={len(els)}, abelian={abelian}, cyclic={bool(cyc)}, elements by order={dist}')
    if cyc: print('  a single generator of H:', [list(r) for r in cyc[0]])
    sizes = {}
    for _, s, _ in whole: sizes[s] = sizes.get(s, 0) + 1
    print(f'  whole H-orbits inside the arc: {len(whole)} (sizes {dict(sorted(sizes.items(), reverse=True))}), covering {sum(s for _, s, _ in whole)} points')
    for size in sorted(sizes, reverse=True):
        print(f'  representatives of the orbits of size {size}:', ' '.join('(%d,%d,%d)' % P for P, s, _ in whole if s == size))
    if extra: print('  points outside whole orbits:', ' '.join('(%d,%d,%d)' % P for P in extra))

if __name__ == '__main__':
    for fn in sys.argv[1:]:
        main(fn)
