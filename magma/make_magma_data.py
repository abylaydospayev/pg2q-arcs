"""Write arcs_data.m (input for check_arcs.m) from the arc_*.txt certificates in the parent folder.
Each record is <file, q, p, f, n, r, spectrum, L>: f lists the coefficients (constant term first) of the
defining polynomial of GF(q) over GF(p) as given in the certificate ([0,1], i.e. x, for prime q), the
spectrum is copied from the certificate header, and a point (a,b,c) is stored as a*q^2 + b*q + c.
Usage (from this folder): python make_magma_data.py"""
import re, glob, ast, os
recs = []
files = sorted(glob.glob(os.path.join('..', 'arc_*.txt')),
               key=lambda f: (int(f.split('_PG2_')[1][:2]), int(os.path.basename(f).split('_')[1])))
for fn in files:
    t = open(fn).read()
    n, r, q = map(int, re.search(r'\((\d+),(\d+)\)-arc in PG\(2,(\d+)\)', t).groups())
    spec = ast.literal_eval(re.search(r'Line spectrum \{points on the line: number of lines\}: (\{.*\})', t).group(1))
    pts = [tuple(map(int, m)) for m in re.findall(r'\((\d+),(\d+),(\d+)\)', t.split('Points', 1)[1])]
    assert len(pts) == n
    p, f = q, [0, 1]
    mt = re.search(r'Field GF\((\d+)\) = GF\((\d+)\)\[x\]/\(([^)]*)\)', t)
    if mt:
        p = int(mt.group(2)); m = 1
        while p ** m < q: m += 1
        f = [0] * (m + 1)
        for term in mt.group(3).replace(' ', '').split('+'):
            tm = re.fullmatch(r'(\d*)(x(?:\^(\d+))?)?', term)
            deg = (int(tm.group(3)) if tm.group(3) else 1) if tm.group(2) else 0
            f[deg] += int(tm.group(1)) if tm.group(1) else 1
        assert f[m] == 1 and p ** m == q
    sp = '[' + ','.join(f'<{k},{v}>' for k, v in sorted(spec.items())) + ']'
    L = ','.join(str(a * q * q + b * q + c) for a, b, c in pts)
    recs.append(f'<"{os.path.basename(fn)}", {q}, {p}, {f}, {n}, {r}, {sp},\n  [{L}]>')
open('arcs_data.m', 'w', newline='\n').write('ARCS := [*\n' + ',\n'.join(recs) + '\n*];\n')
print(len(recs), 'records written to arcs_data.m')
