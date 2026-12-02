# 1.1.2: opis narzedzia w 1.2.0.9 ma nowy bajt +B4; sciezka ikony +B4 -> +B5. TempTrack: limit listy narzedzi w GUI finalization.
import sys; sys.path.insert(0,'S:/Claude/5 WRSR Ultimate/narzedzia/py/port1209')
import binport
from binport import *
I=Z+'WRSR-UltimatePack/Source/Input/'
def patch(name,sites):
    b=bytearray(open(I+name,'rb').read()); p=struct.unpack_from('<I',b,60)[0]; n=struct.unpack_from('<H',b,p+6)[0]; o=p+24+struct.unpack_from('<H',b,p+20)[0]
    S=[struct.unpack_from('<IIII',b,o+40*i+8) for i in range(n)]
    for rva,old,new in sites:
        f=[rva-va+rp for vs,va,rs,rp in S if va<=rva<va+rs][0]
        seg=bytes(b[f:f+16]); assert len(old)==len(new)
        i=seg.find(old); assert i>=0 and seg.count(old)==1,(hex(rva),seg.hex(),old.hex())
        b[f+i:f+i+len(old)]=new
    fin(b); open(I+name,'wb').write(b); open(OUT+name,'wb').write(b); print(name,len(sites))
d=lambda v:struct.pack('<i',v)
patch('temporary_track.dll',[(0x3566,d(-0x21C),d(-0x21B)),(0x3577,d(-0x21B),d(-0x21A)),(0x3588,d(-0x21A),d(-0x219)),(0x35A7,d(-0x219),d(-0x218)),(0x35DC,d(-0x21C),d(-0x21B)),
 (0x39E7,d(0xB4),d(0xB5)),(0x39F6,d(0xB5),d(0xB6)),(0x3A10,d(-0xB4),d(-0xB5)),
 (0x3903,d(0x2D02D0),d(0x2D002D0)),(0x390D,d(0x5A02D0),d(0x5A002D0)),(0x3931,bytes.fromhex('FF506085C00F95C0'),bytes.fromhex('B801000000909090'))])
patch('RoadLampDirection.dll',[(0x20A9,d(0xB4),d(0xB5)),(0x20C0,d(0xB5),d(0xB6)),(0x20D8,d(0xB4),d(0xB5)),(0x20F1,d(0xB5),d(0xB6)),(0x212D,d(0xC5),d(0xC6)),(0x2163,d(0xB5),d(0xB6)),(0x2188,d(0xB5),d(0xB6)),(0x20E1,d(0x325B),d(0x325C))])
def ed(p,*rs):
    t=open(Z+p,encoding='utf-8',newline='').read()
    for a,b in rs: assert t.count(a)>=1,(p,a); t=t.replace(a,b)
    open(Z+p,'w',encoding='utf-8',newline='').write(t)
ed('WRSR-PedestrianLampDirection/Source/PedestrianLampDirection.cpp',('TOOL_ICON_PATH         = 0xB4','TOOL_ICON_PATH         = 0xB5'))
ed('WRSR-UltimatePack/Source/UltimatePack.cpp',('PACK_VERSION "1.1.1"','PACK_VERSION "1.1.2"'))
ed('WRSR-UltimatePack/Source/make_rc.py',('1,1,1','1,1,2'),('1.1.1','1.1.2'))
