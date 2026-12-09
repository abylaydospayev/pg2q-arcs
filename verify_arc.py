"""Independent check of an (n,r)-arc in PG(2,q), q = p^m, from a 3 x n generator matrix.

Elements of GF(q) are encoded as integers a = sum d_i p^i (d_0 = constant term), the
polynomial basis modulo the given monic polynomial f (coefficients low->high, without
the leading 1).  Arithmetic is done here by plain polynomial multiplication, not by
the search code's log tables.  Only the Python standard library is used.

Usage: python verify_arc.py arc_170_8_PG2_27.txt [more files]   (certificate files)
       python verify_arc.py file.json                          (search output)
For q = 27 the certificates use GF(27) = GF(3)[x]/(x^3 + 2x + 1).
"""
import json, re, sys, itertools

def load(fn):
    """Return dict(q, d, field_poly, G) from a .json search file or a .txt certificate."""
    if fn.endswith('.json'):
        with open(fn) as fh:
            return json.load(fh)
    with open(fn) as fh:
        text = fh.read()
    n, r, q = map(int, re.search(r'A \((\d+),(\d+)\)-arc in PG\(2,(\d+)\)', text).groups())
    pts = [tuple(map(int, t)) for t in re.findall(r'\((\d+),(\d+),(\d+)\)', text.split('Points', 1)[1])]
    assert len(pts) == n, 'point list length differs from n'
    f = {27: [1, 2, 0], 25: [2, 4], 16: [1, 0, 0, 1]}.get(q, [0])   # x^3+2x+1, x^2+4x+2, x^4+x^3+1
    return dict(q=q, d=n - r, field_poly=f, G=[[P[i] for P in pts] for i in range(3)])

def make_field(p, m, f):
    q = p ** m
    dig = lambda a: [(a // p ** i) % p for i in range(m)]
    num = lambda v: sum(d * p ** i for i, d in enumerate(v))
    def mul(a, b):
        x, y = dig(a), dig(b); prod = [0] * (2 * m - 1)
        for i in range(m):
            for j in range(m):
                prod[i + j] += x[i] * y[j]
        for k in range(2 * m - 2, m - 1, -1):      # reduce x^k using x^m = -f
            c = prod[k] % p; prod[k] = 0
            for i in range(m):
                prod[k - m + i] -= c * f[i]
        return num([v % p for v in prod[:m]])
    add = lambda a, b: num([(u + v) % p for u, v in zip(dig(a), dig(b))])
    ADD = [[add(a, b) for b in range(q)] for a in range(q)]
    MUL = [[mul(a, b) for b in range(q)] for a in range(q)]
    # field axioms, exhaustively
    for a in range(q):
        assert ADD[0][a] == a and MUL[1][a] == a and MUL[0][a] == 0
        if a: assert sum(MUL[a][b] == 1 for b in range(q)) == 1, 'no inverse'
        assert sorted(ADD[a]) == list(range(q))
    for a, b, c in itertools.product(range(q), repeat=3):
        assert MUL[a][MUL[b][c]] == MUL[MUL[a][b]][c]
        assert MUL[a][ADD[b][c]] == ADD[MUL[a][b]][MUL[a][c]]
        assert ADD[a][ADD[b][c]] == ADD[ADD[a][b]][c]
    return q, ADD, MUL

def main(fn):
    d = load(fn)
    q = d['q']; p = {16: 2, 25: 5, 27: 3, 8: 2, 9: 3, 4: 2}.get(q, q)
    m = {16: 4, 25: 2, 27: 3, 8: 3, 9: 2, 4: 2}.get(q, 1)
    f = d.get('field_poly', [0])
    assert p ** m == q and p >= 2 and all(p % k for k in range(2, int(p ** 0.5) + 1)), 'q is not a prime power p^m as tabulated'
    q, ADD, MUL = make_field(p, m, f) if m > 1 else (q, [[(a + b) % q for b in range(q)] for a in range(q)], [[a * b % q for b in range(q)] for a in range(q)])
    INV = {a: next(b for b in range(q) if MUL[a][b] == 1) for a in range(1, q)}
    G = d['G']; n = len(G[0]); r = n - d['d']
    assert all(0 <= x < q for row in G for x in row), 'coordinate outside 0..q-1'
    assert all(any(G[i][j] for i in range(3)) for j in range(n)), 'zero column'
    def normalise(v):
        lead = next(x for x in v if x)
        s = INV[lead]; return tuple(MUL[s][x] for x in v)
    cols = [normalise([G[i][j] for i in range(3)]) for j in range(n)]
    assert len(set(cols)) == n, 'repeated point'
    lines = [normalise(v) for v in itertools.product(range(q), repeat=3) if any(v)]
    lines = sorted(set(lines)); assert len(lines) == q * q + q + 1
    def dot(u, v):
        s = 0
        for a, b in zip(u, v): s = ADD[s][MUL[a][b]]
        return s
    counts = [sum(dot(L, P) == 0 for P in cols) for L in lines]
    spectrum = {i: counts.count(i) for i in sorted(set(counts))}
    full = [L for L, c in zip(lines, counts) if c == r]
    pts = lines                                    # same normalised triples
    inside = set(cols)
    free = [P for P in pts if P not in inside and all(dot(L, P) for L in full)]
    print(f'q={q} n={n} distinct points, max points on a line = {max(counts)} (r={r})')
    print('line spectrum {points: lines}:', spectrum)
    print('points addable without exceeding r:', len(free))
    assert max(counts) <= r
    assert r in counts, 'no line meets the arc in exactly r points'
    print('VERIFIED: (%d,%d)-arc in PG(2,%d)' % (n, max(counts), q))

if __name__ == '__main__':
    for fn in sys.argv[1:]:
        main(fn)
