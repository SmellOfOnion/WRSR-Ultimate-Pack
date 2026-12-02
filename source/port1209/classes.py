# mapy pol wg klasy: segment zycia rejestru, klasa po kotwicach
import sys; sys.path.insert(0,'S:/Claude/5 WRSR Ultimate/narzedzia/py/port1209')
from q import *
SUB={}
for g in ('ax','bx','cx','dx','si','di','bp','sp'):
    for p in('r','e',''): SUB[p+g]='r'+g
    SUB[g[0]+'l' if g[1]=='x' else g+'l']='r'+g
for i in range(8,16):
    for s in('','d','w','b'): SUB['r%d%s'%(i,s)]='r%d'%i
VOL=['rax','rcx','rdx','r8','r9','r10','r11']
MR=re.compile(r'\[(r\w+)(?: \+ (r\w+)(?:\*\d)?)?(?: ([+-]) (0x[0-9a-f]+|\d+))?\]')
C=collections.defaultdict(lambda:collections.defaultdict(collections.Counter))
EX=collections.defaultdict(list)
for a,b in M.items():
    seg={};done=[]
    def start(r,o): 
        seg[r]=[o,[]]; done.append(seg[r])
    for x,n,m,o in dis(O,a,O.fn[a]):
        for k in MR.finditer(o):
            r=k[1]; d=int(k[4],0) if k[4] and k[3]=='+' else 0
            if r in('rsp','rip') or m=='lea' and k[2]: continue
            if r not in seg: start(r,None)
            seg[r][1].append((x,d))
        if m=='call':
            for r in VOL: seg.pop(r,None)
            start('rax','call'); continue
        ops=o.split(', ',1); t=SUB.get(ops[0])
        if t and m not in('cmp','test','push') and not m.startswith('j'):
            org=None
            if m=='mov' and len(ops)>1:
                k=MR.fullmatch(ops[1].replace('qword ptr ',''))
                if k and not k[2]: 
                    org=('load',int(k[4],0) if k[4] else 0)
                elif ops[1] in SUB and SUB[ops[1]]==ops[1] and ops[1] in seg:
                    seg[t]=seg[ops[1]]; continue
            if m in('add','sub','inc','dec') : org='arith'
            start(t,org)
    for o,acc in done:
        s={d for _,d in acc}; 
        if not s: continue
        cl=None
        if o and o[0]=='load' and o[1]==0x318: cl='TD'
        elif o and o[0]=='load' and o[1]==0x1708: cl='VDEF'
        elif any(d>=0xB000 for d in s): cl='GAME'
        elif 0x1708 in s : cl='VEH'
        elif 0x318 in s and s&{0x604,0xEA8,0x880,0xA10,0x610,0x5D0,0xB08,0xB98} : cl='BLD'
        elif o and o[0]=='load' and o[1] in(0x4F8,0x4F0): cl='BLDh'
        if not cl: continue
        for x,d in acc:
            if x not in I or d<0x20: continue
            y=I[x]; t=next(iter(md.disasm_lite(N.img[y:y+16],y)),None)
            if not t: continue
            for k in MR.finditer(t[3]):
                if k[4] and k[1]!='rsp': C[cl][d][int(k[4],0)]+=1; 
            if len(EX[cl,d])<6: EX[cl,d].append((a,x))
pickle.dump({k:{d:dict(c) for d,c in v.items()} for k,v in C.items()},open(D+'classes.pkl','wb'))
for cl,v in C.items():
    print('##',cl); last=None
    for d in sorted(v):
        c=v[d].most_common(3); sh=c[0][0]-d
        if c[0][1]>=2 and c[0][1]>=.7*sum(v[d].values()):
            if sh!=last: print('  od %X: %+X (n=%d)'%(d,sh,c[0][1])); last=sh
        elif sum(v[d].values())>=2: print('    ? %X %s'%(d,[('%X'%k,n) for k,n in c]))
