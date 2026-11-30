#!/usr/bin/env python3
"""Condense `hpc report --per-module` into a sortable table + scoped totals."""
import re, sys
txt = open(sys.argv[1] if len(sys.argv) > 1 else 'hpc-per-module.txt').read()
mods = {}
for blk in re.split(r'-----<module (.+?)>-----', txt)[1:]:
    pass
parts = re.split(r'-----<module (.+?)>-----', txt)
for name, body in zip(parts[1::2], parts[2::2]):
    name = name.split('/')[-1]
    def grab(label):
        m = re.search(r'(\d+)% ' + label + r' \((\d+)/(\d+)\)', body)
        return (int(m[2]), int(m[3])) if m else (0, 0)
    mods[name] = dict(expr=grab('expressions used'), alt=grab('alternatives used'),
                      boolean=grab('boolean coverage'), top=grab('top-level declarations used'),
                      local=grab('local declarations used'))
SCOPE = re.compile(r'^PostgREST\.(ApiRequest|Plan|Query|Response|RangeQuery|MediaType|Error|Auth$|Auth\.Jwt$|Auth\.Types$|Cors|App$|MainTx)')
def pct(a, b): return f'{100*a/b:5.1f}%' if b else '    - '
def tot(keys, k):
    a = sum(mods[m][k][0] for m in keys); b = sum(mods[m][k][1] for m in keys); return a, b
rows = sorted(mods, key=lambda m: -(mods[m]['expr'][1] - mods[m]['expr'][0]))
print(f"{'module':44} {'scope':5} {'expr':>7} {'alts':>7} {'bool':>7} {'missed-expr':>11} {'missed-alt':>10}")
for m in rows:
    d = mods[m]; s = 'in' if SCOPE.match(m) else 'out'
    print(f"{m:44} {s:5} {pct(*d['expr'])} {pct(*d['alt'])} {pct(*d['boolean'])} {d['expr'][1]-d['expr'][0]:11d} {d['alt'][1]-d['alt'][0]:10d}")
allm = list(mods); scoped = [m for m in mods if SCOPE.match(m)]
for label, ks in (('whole library', allm), ('scoped request path', scoped)):
    e = tot(ks, 'expr'); a = tot(ks, 'alt'); b = tot(ks, 'boolean')
    print(f"\n{label} ({len(ks)} modules): expressions {pct(*e)} ({e[0]}/{e[1]}), alternatives {pct(*a)} ({a[0]}/{a[1]}), boolean {pct(*b)} ({b[0]}/{b[1]})")
