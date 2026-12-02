import sys;sys.path.insert(0,"S:/Claude/5 WRSR Ultimate/narzedzia/py/port1209")
from ctx import *
K='S:/Claude/5 WRSR Ultimate/kopia_1.1.1.13/zrodla/WRSR-RailManualLaying/src/rail_manual_laying.cpp'
P=K.replace('kopia_1.1.1.13/','')
t=open(K,encoding='utf-8',newline='').read()
e=open('S:/Claude/5 WRSR Ultimate/narzedzia/exe/SOVIET64_1.2.0.9.exe','rb').read(); o=struct.unpack_from('<I',e,60)[0]
ts=struct.unpack_from('<I',e,o+8)[0]; sz=struct.unpack_from('<I',e,o+24+56)[0]
V=dict(kPeTimestamp=ts,kPeImageSize=sz,kRvaBlock=0x171DDD,kRvaNoVehicleJe=0x171E18,kRvaVehiclePath=0x171E1E,kRvaVehicleBack=0x171E23,kRvaSkip=0x172925,kRvaGeneral=0x172931,kRvaInject=0x172CCD,kRvaInjectBack=0x172CD4,
 kRvaCapacity=0x158B65,kRvaCapacityBack=0x158B6C,kRvaClamp=0x15A236,kRvaClampBack=0x15A23D,kRvaUiMax=0x731B6B,kRvaUiMaxBack=0x731B76,kRvaAutoSearch=0x1591FF,kRvaAutoSearchBack=0x159206,
 kRvaVehicleWork=0x171F9B,kRvaVehicleWorkBack=0x171FA1,kRvaAssignOffice=0x17A5E0,kBuildingDefType=0x368,kVehDef=0x1748,kDefSkillsBegin=0x8630,kDefSkillsEnd=0x8638)
for k,v in V.items():
    t,n=re.subn(r'(\b'+k+r'\s*=\s*)0x[0-9A-Fa-f]+',lambda m:m[1]+'0x%X'%v,t,count=1); assert n==1,k
a='0x83, 0xBB, 0x60, 0x03, 0x00, 0x00, 0x1A'; assert t.count(a)==1; t=t.replace(a,a.replace('0x60','0x68'))
a='0x83, 0xB8, 0x60, 0x03, 0x00, 0x00, 0x1C'; assert t.count(a)==2; t=t.replace(a,a.replace('0x60','0x68')).replace('[rax+0x360], 0x1c','[rax+0x368], 0x1c')
t=t.replace('1.1.1.13','1.2.0.9')
open(P,'w',encoding='utf-8',newline='').write(t)
def arr(n):
    m=re.search(r'\b'+n+r'\[[^\]]*\] = \{(.*?)\};',t,re.S); s=re.sub(r'//.*','',m[1]); return bytes(int(x,16) for x in re.findall(r'0x[0-9A-Fa-f]+',s))
print(re.findall(r'const uint8_t (k\w+)\[',t), hex(ts),hex(sz))
for n,v in(('kSkipBytes','kRvaSkip'),('kGeneralBytes','kRvaGeneral'),('kInjectBytes','kRvaInject'),('kCapacityBytes','kRvaCapacity'),('kClampBytes','kRvaClamp'),('kUiMaxBytes','kRvaUiMax'),('kAutoSearchBytes','kRvaAutoSearch'),('kVehicleWorkBytes','kRvaVehicleWork'),('kAssignOfficeBytes','kRvaAssignOffice'),('kBlockBytes','kRvaBlock')):
    try: b=arr(n)
    except Exception as x: print('brak',n); continue
    print(n, bytes(N.img[V[v]:V[v]+len(b)])==b)
show(N,0x731B55,0x731B80)
