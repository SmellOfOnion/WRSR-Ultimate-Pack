# Port binarny DLL bez zrodel: 1.1.1.9 -> 1.2.0.9. Zmienia tylko disp32/imm32 w instrukcjach wg tabel.
import sys;sys.path.insert(0,"S:/Claude/5 WRSR Ultimate/narzedzia/py/port1209")
from dlldis import *
import subprocess,hashlib,os
Z='S:/Claude/5 WRSR Ultimate/zrodla/'
OUT='S:/ClaudeCode/tmp/port1209/'; os.makedirs(OUT,exist_ok=True)
C=PE('S:/Claude/5 WRSR Ultimate/narzedzia/exe/C3DDLL64_1.2.0.9.dll')
def git(repo,path): return subprocess.run(['git','-C',Z+repo,'show','HEAD:'+path],capture_output=True).stdout
def fin(b):
    o=struct.unpack_from('<I',b,60)[0]; f=o+24+64; struct.pack_into('<I',b,f,0)
    t=0; d=bytes(b)+(b'\0' if len(b)&1 else b'')
    for (w,) in struct.iter_unpack('<H',d): t+=w; t=(t&0xFFFF)+(t>>16)
    struct.pack_into('<I',b,f,(t+len(b))&0xFFFFFFFF)
def rng(m,base,new,n=0x40):
    for k in range(n): m[base+k]=new+k
def port(name,data,rva,fields,once=(),c3d=False,cmpbase=None):
    """rva: {stary adres(wlacznie z przesunieciem): nowy}; fields: {pole:nowe} dla disp/imm; once: {(off_pliku): nowe}"""
    src='S:/ClaudeCode/tmp/port1209/_%s'%name; open(src,'wb').write(data)
    d,out=scan(src); b=bytearray(data); stat={}; done=set(); cmpb=0
    for off,k,v,ins in out:
        if k=='imm64' or off in done: continue
        if 'rsp' in ins.op_str and k=='disp' and re.search(r'\[rsp',ins.op_str): continue
        if 'rbp' in ins.op_str and k=='disp' and v in fields and name=='PU' and v<0x1000 : pass
        n=rva.get(v,fields.get(v))
        if off in once: n=once[off]
        if n is None: continue
        assert struct.unpack_from('<I',b,off)[0]==v
        struct.pack_into('<I',b,off,n); done.add(off); stat.setdefault(v,[n,0])[1]+=1
        # porownanie bajtu prologu: wartosc oczekiwana z nowego pliku
        if k=='disp' and v in rva and ins.mnemonic=='cmp' and ins.encoding.imm_size==1:
            p=ins.address; i=off-ins.encoding.disp_offset+ins.encoding.imm_offset
            img=C.img if (c3d and v==c3d) else N.img
            if b[i]!=img[n]: print('   bajt %X->%X: %02X -> %02X'%(v,n,b[i],img[n]),ins.op_str); b[i]=img[n]
            cmpb+=1
    print('==',name,'zmian',len(done),'porownan',cmpb)
    for v,(n,c) in sorted(stat.items()):
        if c and (v<0x20000 or v not in seen(rva)): print('   %X -> %X x%d'%(v,n,c))
    miss=[hex(v) for v in fields if v not in stat]
    print('   nieuzyte pola',miss)
    return b
def seen(r): return ()
GAME={0xF6C:0xF9C,0xF70:0xFA0,0xF74:0xFA4,0xF90:0xFC0,0xF94:0xFC4,0xD280:0xD320,0xD288:0xD328,0xD290:0xD330,0xD298:0xD338,0xD2AC:0xD34C,0xD2B0:0xD350,0xD2B4:0xD354,0xD2B8:0xD358,0xD428:0xD4C8,
 0xF600:0xF6A0,0xF648:0xF6E8,0xF650:0xF6F0,0xF698:0xF738,0xF6A0:0xF740,0xF6C8:0xF768,0xF6D8:0xF778,0xF6E0:0xF780,0xF6E4:0xF784,0xF6E8:0xF788,0xF7A0:0xF840,0xF908:0xF9A8,0xFA18:0xFAB8,0xFA20:0xFAC0,
 0x11778:0x11818,0x11780:0x11820,0xC8C8:0xC968,0xC8D0:0xC970,0x11B08:0x11BB8,0x11B10:0x11BC0,0x14478:0x14530,0x14480:0x14538,0x14488:0x14540,
 0x9D4F10:0xA1EF20,0x9E2190:0xA2C240,0x9E2338:0xA2C3E8,0x9E4818:0xA2E8C8,0x9EACD0:0xA34D90,0xA54B90:0xA9EC50,0x9941F0:0x9DDC88,
 0x997140:0x9E1150,0x997148:0x9E1158,0x997170:0x9E1180,0x997178:0x9E1188}
def sub(*k): return {x:GAME[x] for x in k}
def build():
    # --- RoadLampDirection
    r={}
    for o,n,l in((0x3AAA0,0x3D8D0,0x20),(0xB0E90,0x54960,0x20),(0x296110,0x2B1DD0,0x20),(0x51F9C0,0x545FD0,0x20),(0x5205A0,0x546BB0,0x20),(0x4FA070,0x520660,0x20),(0x548B80,0x56F060,0x20),(0x564E20,0x58B300,0x20)): rng(r,o,n,l)
    b=port('RL',open(Z+'WRSR-RoadLampDirection/Source/baseline_1.1.1.9/RoadLampDirection.dll','rb').read(),r,sub(0xD428,0x11778,0x11780,0xC8C8,0xC8D0)); fin(b); open(OUT+'RoadLampDirection.dll','wb').write(b)
    r={0x5858F0+k:0x5ABEA0+k for k in range(0x20)}
    b=port('RLO',open(Z+'WRSR-RoadLampDirection/Source/baseline_1.1.1.9/RoadLampDirectionOverlay.dll','rb').read(),r,sub(0xD428,0xF7A0,0x997140,0x997148,0x997170,0x997178)); fin(b); open(OUT+'RoadLampDirectionOverlay.dll','wb').write(b)
    # --- ParallelUtilities
    r={}
    for o,n in((0x3AEFD0,0x3CE030),(0x3B1980,0x3D09E0),(0x3B4690,0x3D36F0),(0x3B6510,0x3D5570),(0x3B7EA0,0x3D6F00),(0x3B8BE0,0x3D7C40),(0x3B9540,0x3D85A0),(0x2F0F10,0x30DD10),(0x4FCAF0,0x5230E0),(0x51D160,0x543770),(0x3956F0,0x3B4740),(0x80910,0x809F0)): r[o]=n
    rng(r,0x21D5A0,0x2385A0,0x21)
    f=sub(0xF6C,0xF70,0xF74,0xF90,0xD2AC,0xD2B0,0xD2B4,0xD2B8,0xF600,0xF648,0xF650,0xF698,0xF6A0,0xF6C8,0xF6D8,0xF6E0,0xF6E4,0xF6E8,0xF7A0,0xFA18,0xFA20,0xA54B90,0x9941F0); f[0xED8]=0xF78
    b=port('PU',git('WRSR-ParallelUtilities','ModFiles/plugins/ParallelUtilities.dll'),r,f); fin(b); open(OUT+'ParallelUtilities.dll','wb').write(b)
    # --- TemporaryRailTrack
    r={}
    for o,n in((0x1DE20,0x20C00),(0x212750,0x22D7A0),(0x2130D0,0x22E120),(0x296110,0x2B1DD0),(0x2AA830,0x2C6380),(0x3BCF50,0x3DBFB0),(0x3BED90,0x3DDDF0),(0x3CA760,0x3E97C0),(0x449070,0x46DA50),(0x4C4040,0x4EA4B0),(0x4C7160,0x4ED750),(0x4FA970,0x520F60),(0x526C40,0x54D270),(0x527D20,0x54E350),(0x54C260,0x572740)): rng(r,o,n,0x20)
    r[0x2DA616]=0x2F7236; r[0x3C43AE]=0x3E340E; r[0x567C2]=0x5BF86
    f=sub(0xD280,0xD288,0xD290,0xD298,0xD428,0xF908,0x9D4F10,0x9E2190,0x9E2338,0x9E4818,0x9EACD0)
    b=port('TT',git('WRSR-TemporaryRailTrack','ModFiles/plugins/temporary_track.dll'),r,f)
    old=bytes(O.img[0x3BCF50:0x3BCF65]);
    assert b.count(old)==1; i=b.index(old); b[i:i+21]=N.img[0x3DBFB0:0x3DBFB0+21]
    old=bytes(O.img[0x2130D0:0x2130D0+21]); assert b.count(old)==1; i=b.index(old); b[i:i+21]=N.img[0x22E120:0x22E120+21]
    # poprawka 1.0.2 (bez haka IAT GetStringLength): roznica wobec kopii 1.1.1.13
    k=open('S:/Claude/5 WRSR Ultimate/kopia_1.1.1.13/zrodla/WRSR-UltimatePack/Source/Input/temporary_track.dll','rb').read()
    g=git('WRSR-TemporaryRailTrack','ModFiles/plugins/temporary_track.dll')
    p=bytes.fromhex('B00190'); c=[i for i in range(len(g)-2) if g[i:i+3]==bytes.fromhex('FF5048') and k[i:i+3]==p]
    print('   GetStringLength',[hex(x) for x in c]); assert len(c)==1; b[c[0]:c[0]+3]=p
    ch=[i for i in range(len(g)) if g[i]!=k[i] and b[i]==g[i]]; print('   rozne w 1.1.1.13, a nieruszone teraz:',[hex(x) for x in ch])
    fin(b); open(OUT+'temporary_track.dll','wb').write(b)
    # --- ESM
    r={0x139A70:0x1523B0,0x2F0F10:0x30DD10,0x17AF70:0x193C20,0x706C00:0x73CDB0,0x422C30:0x446DF0,0x420350:0x4444C0,0xB1700:0x54B60,0x40BD60:0x42FC30,0x3E350:0x3E410,0x3A050:0x3A0E0,0xA1300:0xA13E0}
    f=sub(0xF6C,0xF70,0xF74,0xF94,0xD280,0xD288,0xD428,0x11B08,0x11B10,0x14478,0x14480,0x14488,0x9941F0)
    f.update({0xFF8:0x1098,0x360:0x368,0x688:0x898,0x690:0x8A0,0x6B8:0x8C8,0x6C0:0x8D0,0x6D8:0x8E8,0x778:0x988,0x780:0x990,0x410:0x418})
    e=open('S:/Claude/5 WRSR Ultimate/narzedzia/esm_test/new.dll','rb').read()
    # 0x1191F5: "or r9,[r11+r10*8+0x780]" to wlasna tablica wtyczki, nie pole szablonu
    d,out=scan(OUT+'../port1209/_TT') if 0 else (None,None)
    b=port('ESM',e,r,f,once={0x185E7:0x780}); open(OUT+'_esm_stage1.dll','wb').write(b); fin(b); open(OUT+'EnhancedStorageManagement.dll','wb').write(b)
if __name__=='__main__': build()
