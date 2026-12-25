#!/usr/bin/env python3
"""Contraste de ST_CoverageClean con GEOS directo (el oráculo se compiló contra GEOS 3.13 y no la tiene):
llama a libgeos_c (ctypes) con las mismas entradas y compara con pgrust. Uso, dentro de pgrust-difftest:
  window_clean_geos.py URL_PGRUST"""
import ctypes as c, re, sys
import os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import diff
L=c.CDLL('libgeos_c.so.1')
P=c.c_void_p
def f(n,res,*args):
    x=getattr(L,n); x.restype=res; x.argtypes=list(args); return x
H=f('GEOS_init_r',P)()
rd=f('GEOSWKTReader_create_r',P,P)(H)
read=f('GEOSWKTReader_read_r',P,P,P,c.c_char_p)
setsrid=f('GEOSSetSRID_r',None,P,P,c.c_int)
coll=f('GEOSGeom_createCollection_r',P,P,c.c_int,c.POINTER(P),c.c_uint)
pc=f('GEOSCoverageCleanParams_create_r',P,P)
pg=f('GEOSCoverageCleanParams_setGapMaximumWidth_r',c.c_int,P,P,c.c_double)
ps=f('GEOSCoverageCleanParams_setSnappingDistance_r',c.c_int,P,P,c.c_double)
pm=f('GEOSCoverageCleanParams_setOverlapMergeStrategy_r',c.c_int,P,P,c.c_int)
clean=f('GEOSCoverageCleanWithParams_r',P,P,P,P)
getn=f('GEOSGetGeometryN_r',P,P,P,c.c_int)
ww=f('GEOSWKBWriter_create_r',P,P)(H)
f('GEOSWKBWriter_setOutputDimension_r',None,P,P,c.c_int)(H,ww,3)
f('GEOSWKBWriter_setIncludeSRID_r',None,P,P,c.c_char)(H,ww,b'\x01')
whex=f('GEOSWKBWriter_writeHEX_r',P,P,P,P,c.POINTER(c.c_size_t))
S=[b'MERGE_LONGEST_BORDER',b'MERGE_MAX_AREA',b'MERGE_MIN_AREA',b'MERGE_MIN_INDEX']
total=ok=skipped=0
for line in open(os.path.join(sys.path[0],'cases_geos','window_clean.sql')):
    q=line.strip()
    if q.startswith('--'): continue
    m=re.search(r'ST_CoverageClean\(g(.*?)\) OVER',q)
    args=m.group(1).split(',')[1:]
    args+=[None]*(3-len(args))
    def num(a,d): return d if a is None else (0.0 if a=='NULL' else float(a))
    # NULL explicito: C deja el valor local (0.0)
    gap=num(args[0],0.0); snap=num(args[1],-1.0)
    st=b'MERGE_LONGEST_BORDER' if args[2] is None else (None if args[2]=='NULL' else args[2].strip("'").encode())
    st=0 if st is None else (S.index(st.upper()) if st.upper() in S else -1)
    rows=re.findall(r"\((\d+),(?:'(?:SRID=(\d+);)?([^']*)'::geometry|(NULL)::geometry)(?:,(\d+|NULL::int))?\)",q)
    parts={}
    for i,srid,wkt,null,p in rows:
        parts.setdefault(p or '',[]).append((int(i),int(srid or 0),None if null else wkt))
    r=diff.psql(sys.argv[1],q)
    total+=1
    if st<0:
        if any('Invalid OverlapMergeStrategy' in e for e in r['err']): ok+=1
        else: print('DIFF estrategia',q[:200],r['err'])
        continue
    exp={}
    for p,rs in parts.items():
        gs=[];idx=[]
        for i,srid,wkt in rs:
            if wkt is None or wkt.endswith('EMPTY') or not wkt.startswith(('POLYGON','MULTIPOLYGON')): idx.append((i,None)); continue
            g=read(H,rd,wkt.encode()); setsrid(H,g,srid); idx.append((i,len(gs))); gs.append(g)
        arr=(P*len(gs))(*gs)
        col=coll(H,7,arr,len(gs))
        par=pc(H); pg(H,par,gap); ps(H,par,snap); pm(H,par,st)
        out=clean(H,col,par)
        for i,k in idx:
            if out is None or k is None: exp[i]=None; continue
            n=c.c_size_t(); h=whex(H,ww,getn(H,out,k),c.byref(n))
            exp[i]=c.string_at(h,n.value).decode()
    # GEOS2LWGEOM: si GEOS devuelve partes con y sin Z en una colección, C da este mismo error
    if ' Z ' in q and r['err']==['ERROR XX000: lwcollection_construct: mixed dimension geometries: 2/0']:
        ok+=1
        continue
    if r['err']:
        print('DIFF err',q[:200],r['err']); continue
    got={int(a):b for a,b in (l.split('|',1) for l in r['out'].splitlines())}
    sel=' UNION ALL '.join("SELECT %d,ST_AsEWKT(%s)"%(i,'NULL::geometry' if v is None else "'%s'::geometry"%v) for i,v in exp.items())
    e=diff.psql(sys.argv[1],sel)
    want={int(a):b for a,b in (l.split('|',1) for l in e['out'].splitlines())}
    if want==got: ok+=1
    else:
        bad=[i for i in want if want[i]!=got.get(i)]
        print('DIFF',q[:200],'fila',bad[0],'GEOS',want[bad[0]][:200],'pgrust',str(got.get(bad[0]))[:200])
print('CoverageClean contra GEOS directo: %d/%d'%(ok,total))
