# Dopasowanie funkcji stary exe -> nowy exe; wynik match.pkl
import struct,re,pickle,sys,bisect,collections,difflib
import site; site.addsitedir(site.getusersitepackages())
from capstone import *
B='S:/Claude/5 WRSR Ultimate/narzedzia/exe/'
class PE:
    def __init__(s,p):
        d=open(p,'rb').read(); s.d=d; pe=struct.unpack_from('<I',d,60)[0]; n=struct.unpack_from('<H',d,pe+6)[0]; o=pe+24+struct.unpack_from('<H',d,pe+20)[0]
        s.sec=[]; s.img=bytearray(struct.unpack_from('<I',d,pe+24+56)[0])
        for i in range(n):
            nm=d[o:o+8].rstrip(b'\0').decode(); vs,va,rs,rp=struct.unpack_from('<IIII',d,o+8); s.sec.append((nm,va,vs)); s.img[va:va+min(rs,vs)]=d[rp:rp+min(rs,vs)]; o+=40
        s.img=bytes(s.img)
        pv,ps=struct.unpack_from('<II',d,pe+24+112+24)
        fs={}; 
        for i in range(0,ps,12):
            a,b,u=struct.unpack_from('<III',s.img,pv+i)
            if not a: continue
            if s.img[u]>>3 & 4: # chained
                continue
            fs[a]=b
        for i in range(0,ps,12): # lancuchy dolaczone do poprzedniej funkcji
            a,b,u=struct.unpack_from('<III',s.img,pv+i)
            if a and s.img[u]>>3 & 4:
                c=s.img[u+2]; q=u+4+2*((c+1)&~1); root=struct.unpack_from('<I',s.img,q)[0]
                if root in fs and b>fs[root] and a<=fs[root]: fs[root]=b
        s.fn=fs; s.starts=sorted(fs)
    def func(s,rva):
        i=bisect.bisect_right(s.starts,rva)-1; a=s.starts[i]; return (a,s.fn[a]) if rva<s.fn[a] else None
md=Cs(CS_ARCH_X86,CS_MODE_64); md.skipdata=True
RIP=re.compile(r'\[rip [+-] 0x[0-9a-f]+\]|\[rip\]'); NUM=re.compile(r'0x[0-9a-f]+|\b\d+\b')
def dis(pe,a,b):
    return [(x,n,m,o) for x,n,m,o in md.disasm_lite(pe.img[a:b],a)]
def tok(i,loose):
    m,o=i[2],i[3]
    o=RIP.sub('[rip]',o)
    if m[0]=='j' or m=='call':
        if o.startswith('0x'): return m
    if loose: o=re.sub(r'(?<![a-z0-9])(0x[0-9a-f]+|\d+)','N',o)
    return m+' '+o
def strs(pe,ins):
    r=[]
    for x,n,m,o in ins:
        if m=='lea' and 'rip' in o:
            t=x+n+int(re.search(r'rip ([+-]) (0x[0-9a-f]+|\d+)',o).expand(r'\1')+re.search(r'rip [+-] (0x[0-9a-f]+|\d+)',o).group(1),0)
            if 0<t<len(pe.img):
                e=pe.img.find(b'\0',t,t+80); s=pe.img[t:e]
                if len(s)>4 and all(32<=c<127 for c in s): r.append(s)
    return tuple(r)
if __name__=='__main__':
    O=PE(B+'SOVIET64_1.1.1.9.exe');N=PE(B+'SOVIET64_1.2.0.9.exe')
    info=[]
    for pe in (O,N):
        D={}
        for a,b in pe.fn.items():
            ins=dis(pe,a,b)
            T=[tok(i,0) for i in ins]; L=[tok(i,1) for i in ins]
            calls=[]
            for x,n,m,o in ins:
                if m in('call','jmp') and o.startswith('0x'):
                    t=int(o,16)
                    if t in pe.fn and t!=a: calls.append(t)
            D[a]=dict(e=b,n=len(ins),h=hash(tuple(T)),l=hash(tuple(L)),calls=calls,s=strs(pe,ins),L=L)
        info.append(D); print(len(D))
    DO,DN=info; M={};R={};why={}
    def add(a,b,w):
        if a in M or b in R: return False
        M[a]=b;R[b]=a;why[a]=w; return True
    def uniq(key,w,minn):
        g=collections.defaultdict(lambda:[[],[]])
        for k,D,X in((0,DO,M),(1,DN,R)):
            for a,f in D.items():
                if a not in X and f['n']>=minn and key(f): g[key(f)][k].append(a)
        c=0
        for x,y in g.values():
            if len(x)==len(y)==1: c+=add(x[0],y[0],w)
            
        return c
    print(uniq(lambda f:f['h'],'exact',12),uniq(lambda f:f['l'],'loose',20),uniq(lambda f:f['s'] if len(f['s'])>1 or f['s'] and len(f['s'][0])>9 else None,'str',5))
    so,sn=O.starts,N.starts; io={a:i for i,a in enumerate(so)}; iN={a:i for i,a in enumerate(sn)}
    sc={}
    def sim(a,b):
        if (a,b) not in sc:
            x,y=DO[a]['L'],DN[b]['L']
            if max(len(x),len(y))>1.8*min(len(x),len(y))+12: sc[a,b]=0
            else: sc[a,b]=difflib.SequenceMatcher(None,x[:1500],y[:1500],autojunk=False).ratio() if x!=y else 1.0
        return sc[a,b]
    for rnd in range(12):
        c=0
        for a,b in list(M.items()):
            x,y=DO[a]['calls'],DN[b]['calls']
            if len(x)==len(y):
                for p,q in zip(x,y):
                    if p not in M and q not in R and sim(p,q)>.8: c+=add(p,q,'call')
            for d in(1,-1):
                i,j=io[a]+d,iN[b]+d
                if 0<=i<len(so) and 0<=j<len(sn):
                    p,q=so[i],sn[j]
                    if p not in M and q not in R and sim(p,q)>(.75 if rnd<4 else .6): c+=add(p,q,'nb%.2f'%sim(p,q))
        # luki porzadkowe
        c+=uniq(lambda f:f['l'],'loose2',6)
        print(rnd,c,len(M)); 
        if not c: break
    pickle.dump(dict(M=M,why=why),open('S:/Claude/5 WRSR Ultimate/narzedzia/py/port1209/match.pkl','wb'))
    u=[a for a in DO if a not in M]; print('unmatched',len(u),'big',sum(DO[a]['n']>60 for a in u))
