R='S:/Claude/5 WRSR Ultimate/zrodla/'
def ed(p,*rs):
    t=open(R+p,encoding='utf-8',newline='').read(); crlf=chr(13)+chr(10) in t
    for a,b,n in rs:
        if crlf: a=a.replace('\n','\r\n'); b=b.replace('\n','\r\n')
        if t.count(b)==n and t.count(a)!=n: print('juz',p); continue
        assert t.count(a)==n,(p,a,t.count(a)); t=t.replace(a,b)
    open(R+p,'w',encoding='utf-8',newline='').write(t)
ed('WRSR-RollingStockRoadTransport/Source/RollingStockRoadTransport.cpp',('0x00001708u','0x00001748u',2))
ed('WRSR-PedestrianLampDirection/Source/PedestrianLampDirection.cpp',
 ('TOOL_DESCRIPTOR_SIZE * 4096ull','TOOL_DESCRIPTOR_SIZE * 262144ull',1),
 ('            g_host->log("pedlamps  toolbar donor lookup failed','''            uintptr_t dbgBegin = read_ptr((u8*)(uintptr_t)mainObject + TOOL_VECTOR_BEGIN);
            uintptr_t dbgEnd = read_ptr((u8*)(uintptr_t)mainObject + TOOL_VECTOR_END);
            g_host->log("pedlamps  tool vector main=%p begin=%p end=%p count=%u", (void*)(uintptr_t)mainObject, (void*)dbgBegin, (void*)dbgEnd, (unsigned)((dbgEnd - dbgBegin) / TOOL_DESCRIPTOR_SIZE));
            g_host->log("pedlamps  toolbar donor lookup failed''',1))
ed('WRSR-UltimatePack/Source/UltimatePack.cpp',('PACK_VERSION "1.1.0"','PACK_VERSION "1.1.1"',1))
ed('WRSR-UltimatePack/Source/make_rc.py',('1,1,0','1,1,1',2),('1.1.0','1.1.1',2))
