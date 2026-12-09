"""Merge q{q}_k3_small_s*.pkl files from several seeds into q{q}_k3_small.pkl, dropping duplicate groups.
Usage: python merge_pools.py <dir> <q> [<q> ...]"""
import glob, pickle, sys
import numpy as np
d = sys.argv[1]
for q in map(int, sys.argv[2:]):
    keys, pool = set(), []
    for fn in sorted(glob.glob(f'{d}/q{q}_k3_small_s*.pkl')):
        for g in pickle.load(open(fn, 'rb')):
            A = np.asarray(g['A'])
            key = (tuple(sorted(len(x) for x in g['po'])), tuple(sorted(A.sum(0))), tuple(sorted(A.sum(1))), tuple(sorted((A * A).sum(0))))
            if key not in keys:
                keys.add(key); pool.append(g)
    pickle.dump(pool, open(f'{d}/q{q}_k3_small.pkl', 'wb'))
    print(f'q={q}: {len(pool)} distinct groups merged', flush=True)
