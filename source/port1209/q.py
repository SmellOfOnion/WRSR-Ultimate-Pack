import sys; sys.path.insert(0,'S:/Claude/5 WRSR Ultimate/narzedzia/py/port1209')
from fields import *
P=pickle.load(open(D+'match.pkl','rb'));M,why=P['M'],P['why']
I,F,FF,DATA,Q,IMM=pickle.load(open(D+'fields.pkl','rb'))
O=PE(B+'SOVIET64_1.1.1.9.exe');N=PE(B+'SOVIET64_1.2.0.9.exe')
def addr(r):
    f=O.func(r)
    if f is None or (f[0]!=r and r not in I and f[0] not in M):
        if r in DATA: return '%X -> data %s'%(r,[(hex(k),v) for k,v in DATA[r].most_common(3)])
        return '%X -> ?? (func %s)'%(r,f and hex(f[0]))
    a=f[0]; same=lambda n,m:sum(p==q for p,q in zip(O.img[r:r+n],N.img[m:m+n]))
    if a not in M: return '%X -> UNMATCHED func %X size %X'%(r,a,f[1]-a)
    n=M[a] if r==a else I.get(r)
    return '%X -> %s  func %X->%X %s q=%.3f size %X->%X  bytes16 same=%s'%(r,n and '%X'%n,a,M[a],why[a],Q[a],O.fn[a]-a,N.fn[M[a]]-M[a],n and same(16,n))
def fld(u,only=None):
    if only: c=FF.get(only,{}).get(u,{})
    else: c=F.get(u,{})
    return '%X -> %s'%(u,[('%X'%k,v) for k,v in sorted(c.items(),key=lambda t:-t[1])[:4]])
if __name__=='__main__':
    m=sys.argv[1]
    for s in sys.argv[2:]:
        v=int(s,16)
        if m=='a': print(addr(v))
        elif m=='f': print(fld(v))
        elif m=='i': print('imm %X -> %s'%(v,[('%X'%k,n) for k,n in IMM.get(v,collections.Counter()).most_common(4)]))
        elif m=='ff': print(fld(v,int(sys.argv[2],16)))
