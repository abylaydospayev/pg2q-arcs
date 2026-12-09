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
    recs.append(f'rec(file:="{os.path.basename(fn)}", q:={q}, n:={n}, r:={r}, spec:={sp},\n  L:=[{",".join(map(str, L))}])')
open('arcs_data.g', 'w', newline='\n').write('ARCS := [\n' + ',\n'.join(recs) + '\n];\n')
print(len(recs), 'records written to arcs_data.g')
