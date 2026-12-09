"""Write arcs_data.g (input for check_arcs.g) from the arc_*.txt certificates in the parent folder.
A point (a,b,c) is stored as the integer a*q^2 + b*q + c; the line spectrum is copied from each header.
Usage (from this folder): python make_gap_data.py"""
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
    L = [a * q * q + b * q + c for a, b, c in pts]
    sp = '[' + ','.join(f'[{k},{v}]' for k, v in sorted(spec.items())) + ']'
    fld = ''
    mt = re.search(r'Field GF\((\d+)\) = GF\((\d+)\)\[x\]/\(([^)]*)\)', t)
    if mt:                                                     # prime power: low coefficients of the monic polynomial
        pp = int(mt.group(2)); m = 1
        while pp ** m < q: m += 1
        c = [0] * (m + 1)
        for term in mt.group(3).replace(' ', '').split('+'):
            tm = re.fullmatch(r'(\d*)(x(?:\^(\d+))?)?', term)
            deg = (int(tm.group(3)) if tm.group(3) else 1) if tm.group(2) else 0
            c[deg] += int(tm.group(1)) if tm.group(1) else 1
        fld = f', p:={pp}, poly:={c[:m]}'
    recs.append(f'rec(file:="{os.path.basename(fn)}", q:={q}, n:={n}, r:={r}, spec:={sp}{fld},\n  L:=[{",".join(map(str, L))}])')
open('arcs_data.g', 'w', newline='\n').write('ARCS := [\n' + ',\n'.join(recs) + '\n];\n')
print(len(recs), 'records written to arcs_data.g')
