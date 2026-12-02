import sys; sys.path.insert(0,'S:/Claude/5 WRSR Ultimate/narzedzia/py/port1209')
from cq import *
import subprocess
Z='S:/Claude/5 WRSR Ultimate/zrodla/'; K='S:/Claude/5 WRSR Ultimate/kopia_1.1.1.13/zrodla/'
FN={0x40BD60:0x42FC30,0x1DE2B0:0x1F8C20,0x67CD20:0x6AF210,0x1512A0:0x169D80,0x6C1620:0x6F5670,0x68A78C:0x6BD164,0x2B5876:0x2D20C2}
def fn(v):
    if v in FN: return FN[v]
    f=O.func(v)
    if f and f[0] in M: return M[v] if f[0]==v else I[v]
    if v in I: return I[v]
    if v in DATA:
        k,n=DATA[v].most_common(1)[0]
        assert n>=.9*sum(DATA[v].values()); return k
    raise SystemExit('brak mapy %X'%v)
MAN={('GAME',0x12868):0x12920,('GAME',0x14488):0x14540,('GAME',0xF78):0xFA8,
 ('VDEF',0x288):0x288,('VDEF',0x9B50):0x9BA0,('VDEF',0x9B54):0x9BA4,('VDEF',0x9B58):0x9BA8,('VDEF',0x9B5C):0x9BAC,('VDEF',0x9F08):0xA0C8,('VDEF',0x9C68):0x9CB8,
 ('TD',0xBE8):0xE98,('TD',0x9D5):0xBE5,('TD',0x9D6):0xBE6,('TD',0x298):0x298,('TD',0x2A0):0x2A0,('TD',0x2A8):0x2A8,('TD',0x6D8):0x8E8,
 ('VEH',0xD3A):0xD78,('ROOT',0xED8):0xF78,('ROOT',0xFF8):0x1098}
def fld(cl,v):
    if (cl,v) in MAN: return MAN[cl,v]
    if v<0x40: return v
    c=C.get(cl,{}).get(v,{})
    if c:
        k,n=max(c.items(),key=lambda t:t[1])
        if n>=2 and n>=.6*sum(c.values()): return k
    g=F.get(v,{})
    if cl=='GAME' and g:
        k,n=max(g.items(),key=lambda t:t[1])
        if n>=.9*sum(g.values()): return k
    if g:
        k,n=max(g.items(),key=lambda t:t[1])
        if n>=.97*sum(g.values()): return k
    print('NIEPEWNE',cl,hex(v),c,g); return v
rep=[]
def port(repo,path,rules,extra=()):
    head=subprocess.run(['git','-C',Z+repo,'show','HEAD:'+path],capture_output=True).stdout.decode('utf-8').replace('\r\n','\n')
    t=open(K+repo+'/'+path,encoding='utf-8',newline='').read(); crlf='\r\n' in t; t=t.replace('\r\n','\n')
    done=0
    print('=====',repo,path)
    for m in re.finditer(r'(?m)^\s*(?:#define\s+(\w+)\s+|(?:static|constexpr)\s[\w ]*?\b(\w+)\s*=\s*)(0x[0-9A-Fa-f]+)(?:u|ull)?\b',head):
        nm=m[1] or m[2]; v=int(m[3],16); cl='='
        for rx,c_ in rules:
            if re.fullmatch(rx,nm): cl=c_; break
        if cl=='=':
            continue
        n=fn(v) if cl=='FN' else fld(cl,v)
        t,k=re.subn(r'(\b'+nm+r'\s*=?\s*)0x[0-9A-Fa-f]+',lambda x:x[1]+'0x%0*X'%(len(m[3])-2,n),t,count=1)
        assert k==1,nm
        print('  %-34s %-4s %X -> %X'%(nm,cl,v,n)); done+=1
    # zamiany jednoprzebiegowe (nowa wartosc jednej reguly nie moze byc zlapana przez nastepna)
    for i,(a,b) in enumerate(extra):
        assert a in t,(repo,a)
        t=t.replace(a,'\x01%d\x02'%i)
    for i,(a,b) in enumerate(extra): t=t.replace('\x01%d\x02'%i,b)
    t=t.replace('1.1.1.13','1.2.0.9')
    open(Z+repo+'/'+path,'w',encoding='utf-8',newline='').write(t.replace('\n','\r\n') if crlf else t)
    print('  zmian:',done)
def hx(b): return ','.join('0x%02X'%x for x in b)
if __name__=='__main__':
    R=N.img
    port('WRSR-FreeHeliports','Source/free_heliports.cpp',[('RVA_.*','FN'),('B_.*','BLD'),('TD_.*','TD')])
    port('WRSR-PedestrianLampDirection','Source/PedestrianLampDirection.cpp',[('RVA_.*','FN'),('TOOL_VECTOR.*|ACTIVE_TOOL_PTR|ROOT_VECTOR.*|MAIN_.*','GAME')])
    gm=[0xF6C,0xF74,0xF648,0xF650,0xF6A0,0x11DC0,0x11DC8,0xF9C0,0xD2AC,0xD2B0,0xF7A0,0xF968]
    port('WRSR-FactoryConnectionsEnhanced','Source/src/factory_connections_enhanced.c',[('RVA_.*','FN'),('GAME_.*','GAME')],[('0x%08Xu'%v,'0x%08Xu'%fld('GAME',v)) for v in gm])
    port('WRSR-ForceNodes','Source/source/src/Signatures.cpp',[],[('0x%Xu}'%o,'0x%Xu}'%fn(n)) for o,n in((0x2F0E90,0x2F0F10),(0x544660,0x5446D0),(0x53E5C0,0x53E630),(0x551840,0x5518B0),(0x5761F0,0x576260),(0x1E3C0,0x1E3C0),(0x4095A0,0x409660))])
    port('WRSR-ForceNodes','Source/source/src/Core.cpp',[('g_.*Rva','FN'),('g_terrainOffset','ROOT'),('g_(cursor|rawCursor|toolName|systemCount|systemEntries)Offset','GAME')])
    panel=('panel + 0x674c','panel + 0x%x'%(0xA0E7BC-0xA08070))
    port('WRSR-HelicopterDistributionOffice','source/helicopter_distribution_office.cpp',[('G_.*_RVA','FN'),('RVA_.*','FN'),('B_.*','BLD'),('V_TYPE','VDEF'),('V_.*','VEH'),('TD_.*|TYPEDESC_STRIDE','TD'),('G_.*|GAME_.*','GAME')],[panel])
    port('WRSR-DockDistributionOffice','Source/DockDistributionOffice.cpp',[('G_.*_RVA','FN'),('RVA_.*','FN'),('B_.*','BLD'),('V_.*','VEH'),('T_.*','TD'),('G_.*|GAME_.*','GAME')],
         [panel,('0x40,0x55,0x53,0x56,0x57,0x48,0x8D,0xAC,0x24,0xF8,0xE5,0xFF,0xFF',hx(R[0x42FC30:0x42FC3D]))])
    port('WRSR-RollingStockRoadTransport','Source/RollingStockRoadTransport.cpp',[('RVA_.*','FN'),
      ('VEHICLE_(TYPE|CAPACITY|EMPTY_WEIGHT|BBOX.*|RAIL_LENGTH|LINKED_PARTS.*|TOPLEVEL.*|HIDDEN.*|AVAILABLE.*)_OFFSET|DECK_.*OFFSET|VEHICLE_ASSET_STRIDE','VDEF'),
      ('VEHICLE_(ASSET|PARENT|ATTACHED.*|CARRIED.*|ROUTE.*)_OFFSET','VEH'),('BUILDING_(TYPE|SUBTYPE)_OFFSET','TD'),('BUILDING_.*OFFSET','BLD'),('WORLD_.*','GAME')],
     [('0x83,0xB8,0x94,0x02,0x00,0x00','0x83,0xB8,0xB8,0x02,0x00,0x00'),
      ('0x41,0x3B,0xCA,0x75,0x04,0x44,0x0F,0x28,0xC0,\n        0x83,0xF9,0x04','0x41,0x3B,0xD2,0x75,0x04,0x44,0x0F,0x28,0xC0,\n        0x83,0xFA,0x04'),
      ('0x83,0xF9,0x01,0x74,0x08,\n        0x8D,0x41,0xFD','0x83,0xFA,0x01,0x74,0x08,\n        0x8D,0x42,0xFD'),
      ('0x0F,0x85,0x55,0x01,0x00,0x00','0x0F,0x85,0x5D,0x01,0x00,0x00'),('0x0F,0x84,0x48,0x01,0x00,0x00','0x0F,0x84,0x50,0x01,0x00,0x00'),
      ('0x0F,0x87,0x52,0x01,0x00,0x00','0x0F,0x87,0x5A,0x01,0x00,0x00'),
      ('0x83,0xB8,0x60,0x03,0x00,0x00,0x0E','0x83,0xB8,0x68,0x03,0x00,0x00,0x0E'),
      ('0x0F,0x85,0x9E,0x0E,0x00,0x00',hx(R[0x2D20D0:0x2D20D6])),
      ('0x0F,0x85,0xA4,0x0E,0x00,0x00',hx(b'\x0f\x85'+struct.pack('<i',struct.unpack_from('<i',R,0x2D20D2)[0]+7+6-6+0))) if 0 else
      ('0x0F,0x85,0xA4,0x0E,0x00,0x00',hx(b'\x0f\x85'+struct.pack('<i',struct.unpack_from('<i',R,0x2D20D2)[0]+6))),
      ('0xE8,0xF0,0xF4,0x12,0x00',hx(R[0x2CEDEA:0x2CEDEF])),('0x0F,0x84,0xF5,0x00,0x00,0x00',hx(R[0x2CEDF1:0x2CEDF7])),
      ('0xE8,0x63,0xF0,0x12,0x00',hx(R[0x2CF2DD:0x2CF2E2])),('0x0F,0x84,0xFC,0x01,0x00,0x00',hx(R[0x2CF2E4:0x2CF2EA])),
      ('0x10,0x29,0x01,0x00','0xC8,0x29,0x01,0x00'),('0x58,0x28,0x01,0x00','0x10,0x29,0x01,0x00')]
      +[('0x%08Xu'%o,'0x%08Xu'%n) for o,n in((0x294,0x2B8),(0x7C38,0x7C88),(0x7C40,0x7C90),(0x8600,0x8650),(0x8604,0x8654),(0x867C,0x86CC),(0x360,0x368),(0x364,0x36C),(0x12858,0x12910),(0x12840,0x128F8))])
    port('WRSR-CablewayCustomHouse','source/src/CablewayCustomsHouse.cpp',[('P_.*','FN'),('V_(CARGO.*|STATION.*|TRANSFER.*|TYPE_DESC)','VEH'),('B_.*','BLD'),('TD_(TYPE|SUBTYPE|ENGINE_SPEED)','TD'),('VT_CAPACITY_SCALE','VDEF'),('GAME_.*','GAME')],[('{ 0x290, 0x418,','{ 0x290, 0x420,')])
