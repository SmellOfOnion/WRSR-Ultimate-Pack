# wypisuje w DLL wtyczki wszystkie imm32/disp32 bedace: adresem funkcji/danych starego exe (+-0x40) lub polem struktury, ktore zmienilo polozenie
import sys;sys.path.insert(0,"S:/Claude/5 WRSR Ultimate/narzedzia/py/port1209")
from q import *
import bisect
CL=pickle.load(open(D+'classes.pkl','rb'))
def scan(path,verbose=True):
    pe=PE.__new__(PE); d=open(path,'rb').read(); pe.d=d
    p=struct.unpack_from('<I',d,60)[0]; n=struct.unpack_from('<H',d,p+6)[0]; o=p+24+struct.unpack_from('<H',d,p+20)[0]
    md2=Cs(CS_ARCH_X86,CS_MODE_64); md2.skipdata=True; md2.detail=True
    out=[]
    for i in range(n):
        nm=d[o:o+8].rstrip(b'\0').decode(); vs,va,rs,rp=struct.unpack_from('<IIII',d,o+8); ch=struct.unpack_from('<I',d,o+36)[0]; o+=40
        if not ch&0x20000000: continue
        for ins in md2.disasm(d[rp:rp+min(rs,vs)],va):
            if ins.id==0: continue
            fo=rp+ins.address-va
            enc=ins.encoding
            if enc.disp_size==4 and 'rip' not in ins.op_str:
                v=struct.unpack_from('<i',d,fo+enc.disp_offset)[0]
                if v>=0x40: out.append((fo+enc.disp_offset,'disp',v,ins))
            if enc.imm_size==4 and ins.mnemonic not in('call',) and not ins.mnemonic.startswith('j'):
                v=struct.unpack_from('<i',d,fo+enc.imm_offset)[0]
                if v>=0x80: out.append((fo+enc.imm_offset,'imm',v,ins))
            elif enc.imm_size==8:
                v=struct.unpack_from('<q',d,fo+enc.imm_offset)[0]
                out.append((fo+enc.imm_offset,'imm64',v,ins))
    return d,out
if __name__=='__main__':
    d,out=scan(sys.argv[1])
    for off,k,v,ins in out:
        tag=''
        if k!='imm64' and 'rsp' not in ins.op_str.split('[')[-1][:4]:
            g=F.get(v);
            if v<0x20000:
                im=IMM.get(v)
                ch=[(x,n) for src in (g or {},) for x,n in src.items() if x!=v]
                if g and ch and sum(n for _,n in ch)>.02*sum(g.values()): tag='POLE '+str([('%X'%x,n) for x,n in sorted(g.items(),key=lambda t:-t[1])[:3]])+' '+' '.join('%s:%X'%(c,max(x[v].items(),key=lambda t:t[1])[0]) for c,x in CL.items() if v in x)
                elif im and im.most_common(1)[0][0]!=v: tag='IMM '+str([('%X'%x,n) for x,n in im.most_common(2)])
                elif v>0x2000: tag='?'
            elif v<0xAA0000: tag='RVA '+addr(v)
        if tag: print('%06X %06X %-5s %X | %s %s | %s'%(off,ins.address,k,v,ins.mnemonic,ins.op_str,tag))
