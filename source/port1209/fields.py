# wyrownanie instrukcji dopasowanych funkcji -> mapa adresow instrukcji, danych i przesuniec pol
import sys; sys.path.insert(0,'S:/Claude/5 WRSR Ultimate/narzedzia/py/port1209')
from match import *
D='S:/Claude/5 WRSR Ultimate/narzedzia/py/port1209/'
MEM=re.compile(r'\[(?:[^\]]*?)([+-]) (0x[0-9a-f]+|\d+)\]')
def build():
    O=PE(B+'SOVIET64_1.1.1.9.exe');N=PE(B+'SOVIET64_1.2.0.9.exe'); P=pickle.load(open(D+'match.pkl','rb')); M=P['M']
    I={};F=collections.defaultdict(collections.Counter);FF={};DATA=collections.defaultdict(collections.Counter);Q={};IMM=collections.defaultdict(collections.Counter)
    for a,b in M.items():
        x=dis(O,a,O.fn[a]);y=dis(N,b,N.fn[b]); X=[tok(i,1) for i in x];Y=[tok(i,1) for i in y]
        if len(X)*len(Y)>60000000: auto=True
        else: auto=False
        sm=difflib.SequenceMatcher(None,X,Y,autojunk=auto); pairs=0; ff=collections.defaultdict(collections.Counter)
        for i,j,k in sm.get_matching_blocks():
            for t in range(k):
                p,q=x[i+t],y[j+t]; I[p[0]]=q[0]; pairs+=1
                if 'rip' in p[3]:
                    r=[]
                    for z in(p,q):
                        m=re.search(r'rip ([+-]) (0x[0-9a-f]+|\d+)',z[3])
                        if m: r.append(z[0]+z[1]+(1 if m[1]=='+' else -1)*int(m[2],0))
                    if len(r)==2: DATA[r[0]][r[1]]+=1
                else:
                    m,n=MEM.search(p[3]),MEM.search(q[3])
                    if m and n and not re.search(r'\[(rsp|rbp)\b',p[3]):
                        u,v=int(m[2],0),int(n[2],0)
                        if u>=0x20: F[u][v]+=1; ff[u][v]+=1
                for s,e in zip(re.findall(r', (0x[0-9a-f]+|\d+)$',p[3]),re.findall(r', (0x[0-9a-f]+|\d+)$',q[3])):
                    IMM[int(s,0)][int(e,0)]+=1
        Q[a]=pairs/max(1,len(x)); FF[a]=dict(ff)
    pickle.dump((I,dict(F),FF,dict(DATA),Q,dict(IMM)),open(D+'fields.pkl','wb'))
    print(len(I),sum(q>.95 for q in Q.values()),sum(q<.7 for q in Q.values()))
if __name__=='__main__': build()
