#!/usr/bin/env python3
"""It-block census: which upstream it-blocks does the tree cite?

    tools/coverage/itblock-census.py                    # one line per spec file + TOTAL
    tools/coverage/itblock-census.py QuerySpec.hs ...   # list those files' it-blocks

An it-block counts as cited when any cited line, or any line of a cited
`#La-Lb` range, falls inside it. [C] = cited by a case, [s] = cited only by
the spec/ model, [ ] = uncited. Reads upstream from the checkout
tools/coverage/measure.sh makes (scratch/coverage/postgrest), at the tag in
PIN; a plain `git clone` of PostgREST there is enough — no build needed.
"""
import re, subprocess, sys, glob, os, collections
ROOT=os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))); U=ROOT+'/scratch/coverage/postgrest'
if not os.path.isdir(U+'/.git'): sys.exit('itblock-census: no upstream checkout at '+U+' (git clone https://github.com/PostgREST/postgrest.git there, or run tools/coverage/measure.sh)')
TAG=open(ROOT+'/PIN').read().split()[1]
def git(*a): return subprocess.run(['git','-C',U,*a],capture_output=True,text=True,check=True).stdout
files=[f for f in git('ls-tree','-r','--name-only',TAG,'test/spec').split('\n') if f.endswith('Spec.hs')]
RX=re.compile(r'PostgREST/postgrest/'+re.escape(TAG)+r'/([A-Za-z0-9_./-]+)#L(\d+)(?:-L?(\d+))?')
cited_cases=collections.defaultdict(set); cited_spec=collections.defaultdict(set)
for p in glob.glob(ROOT+'/cases/*.yaml'):
    for f,a,b in RX.findall(open(p).read()):
        cited_cases[f].update(range(int(a),int(b or a)+1))
for p in glob.glob(ROOT+'/spec/*'):
    for f,a,b in RX.findall(open(p).read()):
        cited_spec[f].update(range(int(a),int(b or a)+1))
tot=c1=c2=0; want=sys.argv[1:]
for f in files:
    L=git('show',f'{TAG}:{f}').split('\n')
    its=[(i+1,len(l)-len(l.lstrip()),l.strip()) for i,l in enumerate(L) if re.match(r'\s*(it|xit|prop)\s+"',l) or re.match(r'\s*it\s*$',l)]
    blocks=[]
    for k,(ln,ind,txt) in enumerate(its):
        end=len(L)
        for j in range(ln,len(L)):
            s=L[j]
            if s.strip() and (len(s)-len(s.lstrip()))<=ind: end=j; break
        blocks.append((ln,end,txt))
    n=len(blocks); a=sum(1 for s,e,_ in blocks if cited_cases[f]&set(range(s,e+1))); b=sum(1 for s,e,_ in blocks if (cited_cases[f]|cited_spec[f])&set(range(s,e+1)))
    tot+=n; c1+=a; c2+=b
    base=os.path.basename(f)
    if want and base in want:
        print(f'## {base}: {a}/{n} cited by cases, {b}/{n} by cases or spec')
        for s,e,t in blocks:
            mark='C' if cited_cases[f]&set(range(s,e+1)) else ('s' if cited_spec[f]&set(range(s,e+1)) else ' ')
            print(f'  [{mark}] L{s}-{e}: {t[:110]}')
    elif not want:
        print(f'{a:4d}/{n:<4d} {b:4d}/{n:<4d} {f}')
print(f'TOTAL it-blocks {tot}; cited by cases {c1} ({100*c1/tot:.1f}%); by cases or spec {c2} ({100*c2/tot:.1f}%); spec files {len(files)}')
