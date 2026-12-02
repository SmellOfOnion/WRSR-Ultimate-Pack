
ModFiles/plugins/temporary_track.dll:     file format pei-x86-64
ModFiles/plugins/temporary_track.dll
architecture: i386:x86-64, flags 0x0000012f:
HAS_RELOC, EXEC_P, HAS_LINENO, HAS_DEBUG, HAS_LOCALS, D_PAGED
start address 0x0000000000000000

Characteristics 0x2022
	executable
	large address aware
	DLL

Time/Date		Wed Aug 12 03:00:00 2026
Magic			020b	(PE32+)
MajorLinkerVersion	14
MinorLinkerVersion	0
SizeOfCode		0000000000007000
SizeOfInitializedData	0000000000003400
SizeOfUninitializedData	0000000000000000
AddressOfEntryPoint	0000000000000000
BaseOfCode		0000000000001000
ImageBase		0000000180000000
SectionAlignment	00001000
FileAlignment		00000200
MajorOSystemVersion	6
MinorOSystemVersion	0
MajorImageVersion	1
MinorImageVersion	1
MajorSubsystemVersion	6
MinorSubsystemVersion	0
Win32Version		00000000
SizeOfImage		00017000
SizeOfHeaders		00000400
CheckSum		000173b2
Subsystem		00000002	(Windows GUI)
DllCharacteristics	00000160
					HIGH_ENTROPY_VA
					DYNAMIC_BASE
					NX_COMPAT
SizeOfStackReserve	0000000000100000
SizeOfStackCommit	0000000000001000
SizeOfHeapReserve	0000000000100000
SizeOfHeapCommit	0000000000001000
LoaderFlags		00000000
NumberOfRvaAndSizes	00000010

The Data Directory
Entry 0 000000000000a202 0000008b Export Directory [.edata (or where ever we found it)]
Entry 1 0000000000015000 00000028 Import Directory [parts of .idata]
Entry 2 0000000000016000 000003b2 Resource Directory [.rsrc]
Entry 3 0000000000010000 00000180 Exception Directory [.pdata]
Entry 4 0000000000000000 00000000 Security Directory
Entry 5 0000000000011000 00000034 Base Relocation Directory [.reloc]
Entry 6 0000000000000000 00000000 Debug Directory
Entry 7 0000000000000000 00000000 Description Directory
Entry 8 0000000000000000 00000000 Special Directory
Entry 9 0000000000000000 00000000 Thread Storage Directory [.tls]
Entry a 0000000000000000 00000000 Load Configuration Directory
Entry b 0000000000000000 00000000 Bound Import Directory
Entry c 0000000000015050 00000010 Import Address Table Directory
Entry d 0000000000000000 00000000 Delay Import Directory
Entry e 0000000000000000 00000000 CLR Runtime Header
Entry f 0000000000000000 00000000 Reserved

There is an import table in .idata at 0x180015000

The Import Tables (interpreted .idata section contents)
 vma:            Hint    Time      Forward  DLL       First
                 Table   Stamp     Chain    Name      Thunk
 00015000	00015040 00000000 00000000 00015080 00015050

	DLL Name: KERNEL32.dll
	vma:  Hint/Ord Member-Name Bound-To
	15090	    0  GetModuleHandleW

 00015014	00000000 00000000 00000000 00000000 00000000

There is an export table in .rdata at 0x18000a202

The Export Tables (interpreted .rdata section contents)

Export Flags 			0
Time/Date stamp 		0
Major/Minor 			0/0
Name 				000000000000a22a temporary_track.dll
Ordinal Base 			1
Number in:
	Export Address Table 		00000003
	[Name Pointer/Ordinal] Table	00000003
Table Addresses
	Export Address Table 		000000000000a23e
	Name Pointer Table 		000000000000a24a
	Ordinal Table 			000000000000a256

Export Address Table -- Ordinal Base 1
	[   0] +base[   1] 1110 Export RVA
	[   1] +base[   2] 1120 Export RVA
	[   2] +base[   3] 15d0 Export RVA

[Ordinal/Name Pointer] Table
	[   0] TsmPluginApiVersion
	[   1] TsmPluginInit
	[   2] TsmPluginStart

The Function Table (interpreted .pdata section contents)
vma:			BeginAddress	 EndAddress	  UnwindData
 0000000180010000:	0000000180001120 00000001800015cc 000000018000a290
 000000018001000c:	00000001800015d0 000000018000209c 000000018000a2a8
 0000000180010018:	00000001800020a0 000000018000226b 000000018000a2b4
 0000000180010024:	0000000180002270 00000001800023be 000000018000a2bc
 0000000180010030:	00000001800023c0 0000000180002ec3 000000018000a2bc
 000000018001003c:	0000000180002ed0 00000001800031c1 000000018000a2c8
 0000000180010048:	00000001800031d0 000000018000362d 000000018000a2d0
 0000000180010054:	0000000180003630 000000018000381a 000000018000a2e4
 0000000180010060:	0000000180003820 0000000180003b95 000000018000a2f4
 000000018001006c:	0000000180003ba0 0000000180003d22 000000018000a308
 0000000180010078:	0000000180003d30 0000000180003dbf 000000018000a318
 0000000180010084:	0000000180003dc0 0000000180003e7e 000000018000a2b4
 0000000180010090:	0000000180003f20 0000000180003fd3 000000018000a2c8
 000000018001009c:	0000000180003fe0 000000018000414e 000000018000a2e4
 00000001800100a8:	0000000180004150 000000018000446a 000000018000a324
 00000001800100b4:	0000000180004470 00000001800044fd 000000018000a2bc
 00000001800100c0:	0000000180004500 0000000180004584 000000018000a2bc
 00000001800100cc:	0000000180004590 0000000180004686 000000018000a2e4
 00000001800100d8:	0000000180004690 0000000180004927 000000018000a338
 00000001800100e4:	0000000180004930 000000018000508a 000000018000a35c
 00000001800100f0:	0000000180005090 00000001800058de 000000018000a384
 00000001800100fc:	00000001800058e0 0000000180005b50 000000018000a2b4
 0000000180010108:	0000000180005b50 00000001800060fd 000000018000a3ac
 0000000180010114:	0000000180006100 000000018000631a 000000018000a3b8
 0000000180010120:	0000000180006320 0000000180006a30 000000018000a3c4
 000000018001012c:	0000000180006a30 00000001800070b4 000000018000a3d0
 0000000180010138:	0000000180007450 0000000180007884 000000018000a2e4
 0000000180010144:	0000000180007890 0000000180007a6b 000000018000a2e4
 0000000180010150:	0000000180012010 0000000180012086 0000000180013338
 000000018001015c:	0000000180012090 0000000180012160 0000000180013344
 0000000180010168:	0000000180012160 00000001800122d5 000000018001334c
 0000000180010174:	0000000180012300 0000000180012340 000000018000a2a8

Dump of .rdata
 000000018000a290 (rva: 0000a290): 0000000180001120 - 00000001800015cc
	Version: 1, Flags: none
	Nbr codes: 10, Prologue size: 0x13, Frame offset: 0x0, Frame reg: none
	  pc+0x13: alloc large area: rsp = rsp - 0x108
	  pc+0x0c: push rbx
	  pc+0x0b: push rbp
	  pc+0x0a: push rdi
	  pc+0x09: push rsi
	  pc+0x08: push r12
	  pc+0x06: push r13
	  pc+0x04: push r14
	  pc+0x02: push r15
 000000018000a2a8 (rva: 0000a2a8): 00000001800015d0 - 000000018000209c
	Version: 1, Flags: none
	Nbr codes: 4, Prologue size: 0x07, Frame offset: 0x0, Frame reg: none
	  pc+0x07: alloc small area: rsp = rsp - 0x40
	  pc+0x03: push rbx
	  pc+0x02: push rdi
	  pc+0x01: push rsi
 000000018000a2b4 (rva: 0000a2b4): 00000001800020a0 - 000000018000226b
	Version: 1, Flags: none
	Nbr codes: 1, Prologue size: 0x04, Frame offset: 0x0, Frame reg: none
	  pc+0x04: alloc small area: rsp = rsp - 0x28
 000000018000a2bc (rva: 0000a2bc): 0000000180002270 - 00000001800023be
	Version: 1, Flags: none
	Nbr codes: 3, Prologue size: 0x06, Frame offset: 0x0, Frame reg: none
	  pc+0x06: alloc small area: rsp = rsp - 0x28
	  pc+0x02: push rdi
	  pc+0x01: push rsi
 000000018000a2bc also used for function at 00000001800023c0
 000000018000a2c8 (rva: 0000a2c8): 0000000180002ed0 - 00000001800031c1
	Version: 1, Flags: none
	Nbr codes: 1, Prologue size: 0x04, Frame offset: 0x0, Frame reg: none
	  pc+0x04: alloc small area: rsp = rsp - 0x38
 000000018000a2d0 (rva: 0000a2d0): 00000001800031d0 - 000000018000362d
	Version: 1, Flags: none
	Nbr codes: 7, Prologue size: 0x0d, Frame offset: 0x0, Frame reg: none
	  pc+0x0d: alloc small area: rsp = rsp - 0x28
	  pc+0x09: push rbx
	  pc+0x08: push rdi
	  pc+0x07: push rsi
	  pc+0x06: push r12
	  pc+0x04: push r14
	  pc+0x02: push r15
 000000018000a2e4 (rva: 0000a2e4): 0000000180003630 - 000000018000381a
	Version: 1, Flags: none
	Nbr codes: 5, Prologue size: 0x09, Frame offset: 0x0, Frame reg: none
	  pc+0x09: alloc small area: rsp = rsp - 0x28
	  pc+0x05: push rbx
	  pc+0x04: push rdi
	  pc+0x03: push rsi
	  pc+0x02: push r14
 000000018000a2f4 (rva: 0000a2f4): 0000000180003820 - 0000000180003b95
	Version: 1, Flags: none
	Nbr codes: 8, Prologue size: 0x0f, Frame offset: 0x0, Frame reg: none
	  pc+0x0f: alloc small area: rsp = rsp - 0x20
	  pc+0x0b: push rbx
	  pc+0x0a: push rdi
	  pc+0x09: push rsi
	  pc+0x08: push r12
	  pc+0x06: push r13
	  pc+0x04: push r14
	  pc+0x02: push r15
 000000018000a308 (rva: 0000a308): 0000000180003ba0 - 0000000180003d22
	Version: 1, Flags: none
	Nbr codes: 6, Prologue size: 0x0b, Frame offset: 0x0, Frame reg: none
	  pc+0x0b: alloc small area: rsp = rsp - 0x20
	  pc+0x07: push rbx
	  pc+0x06: push rdi
	  pc+0x05: push rsi
	  pc+0x04: push r14
	  pc+0x02: push r15
 000000018000a318 (rva: 0000a318): 0000000180003d30 - 0000000180003dbf
	Version: 1, Flags: none
	Nbr codes: 4, Prologue size: 0x07, Frame offset: 0x0, Frame reg: none
	  pc+0x07: alloc small area: rsp = rsp - 0x20
	  pc+0x03: push rbx
	  pc+0x02: push rdi
	  pc+0x01: push rsi
 000000018000a2b4 (rva: 0000a2b4): 0000000180003dc0 - 0000000180003e7e
	Version: 1, Flags: none
	Nbr codes: 1, Prologue size: 0x04, Frame offset: 0x0, Frame reg: none
	  pc+0x04: alloc small area: rsp = rsp - 0x28
 000000018000a2c8 (rva: 0000a2c8): 0000000180003f20 - 0000000180003fd3
	Version: 1, Flags: none
	Nbr codes: 1, Prologue size: 0x04, Frame offset: 0x0, Frame reg: none
	  pc+0x04: alloc small area: rsp = rsp - 0x38
 000000018000a2e4 (rva: 0000a2e4): 0000000180003fe0 - 000000018000414e
	Version: 1, Flags: none
	Nbr codes: 5, Prologue size: 0x09, Frame offset: 0x0, Frame reg: none
	  pc+0x09: alloc small area: rsp = rsp - 0x28
	  pc+0x05: push rbx
	  pc+0x04: push rdi
	  pc+0x03: push rsi
	  pc+0x02: push r14
 000000018000a324 (rva: 0000a324): 0000000180004150 - 000000018000446a
	Version: 1, Flags: none
	Nbr codes: 7, Prologue size: 0x0c, Frame offset: 0x0, Frame reg: none
	  pc+0x0c: alloc small area: rsp = rsp - 0x28
	  pc+0x08: push rbx
	  pc+0x07: push rbp
	  pc+0x06: push rdi
	  pc+0x05: push rsi
	  pc+0x04: push r14
	  pc+0x02: push r15
 000000018000a2bc (rva: 0000a2bc): 0000000180004470 - 00000001800044fd
	Version: 1, Flags: none
	Nbr codes: 3, Prologue size: 0x06, Frame offset: 0x0, Frame reg: none
	  pc+0x06: alloc small area: rsp = rsp - 0x28
	  pc+0x02: push rdi
	  pc+0x01: push rsi
 000000018000a2bc also used for function at 0000000180004500
 000000018000a2e4 (rva: 0000a2e4): 0000000180004590 - 0000000180004686
	Version: 1, Flags: none
	Nbr codes: 5, Prologue size: 0x09, Frame offset: 0x0, Frame reg: none
	  pc+0x09: alloc small area: rsp = rsp - 0x28
	  pc+0x05: push rbx
	  pc+0x04: push rdi
	  pc+0x03: push rsi
	  pc+0x02: push r14
 000000018000a338 (rva: 0000a338): 0000000180004690 - 0000000180004927
	Version: 1, Flags: none
	Nbr codes: 15, Prologue size: 0x23, Frame offset: 0x0, Frame reg: none
	  pc+0x23: save xmm6 at rsp + 0x20
	  pc+0x1e: save xmm7 at rsp + 0x30
	  pc+0x19: save xmm8 at rsp + 0x40
	  pc+0x13: save xmm9 at rsp + 0x50
	  pc+0x0d: alloc small area: rsp = rsp - 0x68
	  pc+0x09: push rbx
	  pc+0x08: push rdi
	  pc+0x07: push rsi
	  pc+0x06: push r12
	  pc+0x04: push r14
	  pc+0x02: push r15
 000000018000a35c (rva: 0000a35c): 0000000180004930 - 000000018000508a
	Version: 1, Flags: none
	Nbr codes: 18, Prologue size: 0x35, Frame offset: 0x0, Frame reg: none
	  pc+0x35: save xmm6 at rsp + 0xb0
	  pc+0x2d: save xmm7 at rsp + 0xc0
	  pc+0x25: save xmm8 at rsp + 0xd0
	  pc+0x1c: save xmm9 at rsp + 0xe0
	  pc+0x13: alloc large area: rsp = rsp - 0xf8
	  pc+0x0c: push rbx
	  pc+0x0b: push rbp
	  pc+0x0a: push rdi
	  pc+0x09: push rsi
	  pc+0x08: push r12
	  pc+0x06: push r13
	  pc+0x04: push r14
	  pc+0x02: push r15
 000000018000a384 (rva: 0000a384): 0000000180005090 - 00000001800058de
	Version: 1, Flags: none
	Nbr codes: 18, Prologue size: 0x35, Frame offset: 0x0, Frame reg: none
	  pc+0x35: save xmm6 at rsp + 0xe0
	  pc+0x2d: save xmm7 at rsp + 0xf0
	  pc+0x25: save xmm8 at rsp + 0x100
	  pc+0x1c: save xmm9 at rsp + 0x110
	  pc+0x13: alloc large area: rsp = rsp - 0x128
	  pc+0x0c: push rbx
	  pc+0x0b: push rbp
	  pc+0x0a: push rdi
	  pc+0x09: push rsi
	  pc+0x08: push r12
	  pc+0x06: push r13
	  pc+0x04: push r14
	  pc+0x02: push r15
 000000018000a2b4 (rva: 0000a2b4): 00000001800058e0 - 0000000180005b50
	Version: 1, Flags: none
	Nbr codes: 1, Prologue size: 0x04, Frame offset: 0x0, Frame reg: none
	  pc+0x04: alloc small area: rsp = rsp - 0x28
 000000018000a3ac (rva: 0000a3ac): 0000000180005b50 - 00000001800060fd
	Version: 1, Flags: none
	Nbr codes: 3, Prologue size: 0x08, Frame offset: 0x0, Frame reg: none
	  pc+0x08: alloc large area: rsp = rsp - 0x4e0
	  pc+0x01: push rsi
 000000018000a3b8 (rva: 0000a3b8): 0000000180006100 - 000000018000631a
	Version: 1, Flags: none
	Nbr codes: 3, Prologue size: 0x08, Frame offset: 0x0, Frame reg: none
	  pc+0x08: alloc large area: rsp = rsp - 0x320
	  pc+0x01: push rsi
 000000018000a3c4 (rva: 0000a3c4): 0000000180006320 - 0000000180006a30
	Version: 1, Flags: none
	Nbr codes: 4, Prologue size: 0x09, Frame offset: 0x0, Frame reg: none
	  pc+0x09: alloc large area: rsp = rsp - 0x628
	  pc+0x02: push rdi
	  pc+0x01: push rsi
 000000018000a3d0 (rva: 0000a3d0): 0000000180006a30 - 00000001800070b4
warning: xdata section corrupt
	Version: 1, Flags: none
	Nbr codes: 7, Prologue size: 0x0e, Frame offset: 0x0, Frame reg: none
	  pc+0x0e: alloc large area: rsp = rsp - 0x520
	  pc+0x07: push rbx
	  pc+0x06: push rdi
	  pc+0x05: push rsi
	  pc+0x04: push r14
	  pc+0x02: push r15
 000000018000a2e4 (rva: 0000a2e4): 0000000180007450 - 0000000180007884
	Version: 1, Flags: none
	Nbr codes: 5, Prologue size: 0x09, Frame offset: 0x0, Frame reg: none
	  pc+0x09: alloc small area: rsp = rsp - 0x28
	  pc+0x05: push rbx
	  pc+0x04: push rdi
	  pc+0x03: push rsi
	  pc+0x02: push r14
 000000018000a2e4 also used for function at 0000000180007890
 0000000180013338 (rva: 00013338): 0000000180012010 - 0000000180012086
warning: xdata section corrupt
 0000000180013344 (rva: 00013344): 0000000180012090 - 0000000180012160
warning: xdata section corrupt
 000000018001334c (rva: 0001334c): 0000000180012160 - 00000001800122d5
warning: xdata section corrupt
 000000018000a2a8 (rva: 0000a2a8): 0000000180012300 - 0000000180012340
	Version: 1, Flags: none
	Nbr codes: 4, Prologue size: 0x07, Frame offset: 0x0, Frame reg: none
	  pc+0x07: alloc small area: rsp = rsp - 0x40
	  pc+0x03: push rbx
	  pc+0x02: push rdi
	  pc+0x01: push rsi


PE File Base Relocations (interpreted .reloc section contents)

Virtual Address: 00008000 Chunk size 52 (0x34) Number of fixups 22
	reloc    0 offset  4e0 [84e0] DIR64
	reloc    1 offset  4e8 [84e8] DIR64
	reloc    2 offset  4f0 [84f0] DIR64
	reloc    3 offset  4f8 [84f8] DIR64
	reloc    4 offset  500 [8500] DIR64
	reloc    5 offset  508 [8508] DIR64
	reloc    6 offset  510 [8510] DIR64
	reloc    7 offset  518 [8518] DIR64
	reloc    8 offset  520 [8520] DIR64
	reloc    9 offset  528 [8528] DIR64
	reloc   10 offset  530 [8530] DIR64
	reloc   11 offset  538 [8538] DIR64
	reloc   12 offset  540 [8540] DIR64
	reloc   13 offset  548 [8548] DIR64
	reloc   14 offset  550 [8550] DIR64
	reloc   15 offset  558 [8558] DIR64
	reloc   16 offset  560 [8560] DIR64
	reloc   17 offset  568 [8568] DIR64
	reloc   18 offset  570 [8570] DIR64
	reloc   19 offset  578 [8578] DIR64
	reloc   20 offset  580 [8580] DIR64
	reloc   21 offset  588 [8588] DIR64

The .rsrc Resource Directory section:
000  Type Table: Char: 0, Time: 6a7bb780, Ver: 0/0, Num Names: 0, IDs: 1
010   Entry: ID: 0x000010, Value: 0x80000018
018    Name Table: Char: 0, Time: 6a7bb780, Ver: 0/0, Num Names: 0, IDs: 1
028     Entry: ID: 0x000001, Value: 0x80000030
030      Language Table: Char: 0, Time: 6a7bb780, Ver: 0/0, Num Names: 0, IDs: 1
040       Entry: ID: 0x000409, Value: 0x000048
048        Leaf: Addr: 0x016060, Size: 0x000352, Codepage: 1200
 Resources start at offset: 0x60

Sections:
Idx Name          Size      VMA               LMA               File off  Algn
  0 .text         00006c00  0000000180001000  0000000180001000  00000400  2**4
                  CONTENTS, ALLOC, LOAD, READONLY, CODE
  1 .rdata        000023e4  0000000180008000  0000000180008000  00007000  2**4
                  CONTENTS, ALLOC, LOAD, READONLY, DATA
  2 .data         00000200  000000018000b000  000000018000b000  00009400  2**4
                  CONTENTS, ALLOC, LOAD, DATA
  3 .pdata        00000180  0000000180010000  0000000180010000  00009600  2**2
                  CONTENTS, ALLOC, LOAD, READONLY, DATA
  4 .reloc        00000034  0000000180011000  0000000180011000  00009800  2**2
                  CONTENTS, ALLOC, LOAD, READONLY, DATA
  5 .utext        00000400  0000000180012000  0000000180012000  00009a00  2**2
                  CONTENTS, ALLOC, LOAD, READONLY, CODE
  6 .urdata       00000360  0000000180013000  0000000180013000  00009e00  2**2
                  CONTENTS, ALLOC, LOAD, READONLY, DATA
  7 .udata        00000000  0000000180014000  0000000180014000  00000000  2**2
                  ALLOC, LOAD, DATA
  8 .idata        000000af  0000000180015000  0000000180015000  0000a200  2**2
                  CONTENTS, ALLOC, LOAD, DATA
  9 .rsrc         000003b2  0000000180016000  0000000180016000  0000a400  2**2
                  CONTENTS, ALLOC, LOAD, READONLY, DATA
SYMBOL TABLE:
no symbols



Disassembly of section .text:

0000000180001000 <.text>:
   180001000:	48 89 c8             	mov    rax,rcx
   180001003:	4d 85 c0             	test   r8,r8
   180001006:	0f 84 f7 00 00 00    	je     0x180001103
   18000100c:	49 83 f8 04          	cmp    r8,0x4
   180001010:	0f 92 c1             	setb   cl
   180001013:	49 89 c1             	mov    r9,rax
   180001016:	49 29 d1             	sub    r9,rdx
   180001019:	49 83 f9 20          	cmp    r9,0x20
   18000101d:	41 0f 92 c1          	setb   r9b
   180001021:	41 08 c9             	or     r9b,cl
   180001024:	74 04                	je     0x18000102a
   180001026:	31 c9                	xor    ecx,ecx
   180001028:	eb 6c                	jmp    0x180001096
   18000102a:	49 83 f8 20          	cmp    r8,0x20
   18000102e:	73 04                	jae    0x180001034
   180001030:	31 c9                	xor    ecx,ecx
   180001032:	eb 3a                	jmp    0x18000106e
   180001034:	4c 89 c1             	mov    rcx,r8
   180001037:	48 83 e1 e0          	and    rcx,0xffffffffffffffe0
   18000103b:	45 31 c9             	xor    r9d,r9d
   18000103e:	66 90                	xchg   ax,ax
   180001040:	42 0f 10 04 0a       	movups xmm0,XMMWORD PTR [rdx+r9*1]
   180001045:	42 0f 10 4c 0a 10    	movups xmm1,XMMWORD PTR [rdx+r9*1+0x10]
   18000104b:	42 0f 11 04 08       	movups XMMWORD PTR [rax+r9*1],xmm0
   180001050:	42 0f 11 4c 08 10    	movups XMMWORD PTR [rax+r9*1+0x10],xmm1
   180001056:	49 83 c1 20          	add    r9,0x20
   18000105a:	4c 39 c9             	cmp    rcx,r9
   18000105d:	75 e1                	jne    0x180001040
   18000105f:	4c 39 c1             	cmp    rcx,r8
   180001062:	0f 84 9b 00 00 00    	je     0x180001103
   180001068:	41 f6 c0 1c          	test   r8b,0x1c
   18000106c:	74 28                	je     0x180001096
   18000106e:	49 89 c9             	mov    r9,rcx
   180001071:	4c 89 c1             	mov    rcx,r8
   180001074:	48 83 e1 fc          	and    rcx,0xfffffffffffffffc
   180001078:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   18000107f:	00 
   180001080:	46 8b 14 0a          	mov    r10d,DWORD PTR [rdx+r9*1]
   180001084:	46 89 14 08          	mov    DWORD PTR [rax+r9*1],r10d
   180001088:	49 83 c1 04          	add    r9,0x4
   18000108c:	4c 39 c9             	cmp    rcx,r9
   18000108f:	75 ef                	jne    0x180001080
   180001091:	4c 39 c1             	cmp    rcx,r8
   180001094:	74 6d                	je     0x180001103
   180001096:	4d 89 c2             	mov    r10,r8
   180001099:	49 89 c9             	mov    r9,rcx
   18000109c:	49 83 e2 03          	and    r10,0x3
   1800010a0:	74 1f                	je     0x1800010c1
   1800010a2:	49 89 c9             	mov    r9,rcx
   1800010a5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1800010ac:	00 00 00 00 
   1800010b0:	46 0f b6 1c 0a       	movzx  r11d,BYTE PTR [rdx+r9*1]
   1800010b5:	46 88 1c 08          	mov    BYTE PTR [rax+r9*1],r11b
   1800010b9:	49 ff c1             	inc    r9
   1800010bc:	49 ff ca             	dec    r10
   1800010bf:	75 ef                	jne    0x1800010b0
   1800010c1:	4c 29 c1             	sub    rcx,r8
   1800010c4:	48 83 f9 fc          	cmp    rcx,0xfffffffffffffffc
   1800010c8:	77 39                	ja     0x180001103
   1800010ca:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   1800010d0:	42 0f b6 0c 0a       	movzx  ecx,BYTE PTR [rdx+r9*1]
   1800010d5:	42 88 0c 08          	mov    BYTE PTR [rax+r9*1],cl
   1800010d9:	42 0f b6 4c 0a 01    	movzx  ecx,BYTE PTR [rdx+r9*1+0x1]
   1800010df:	42 88 4c 08 01       	mov    BYTE PTR [rax+r9*1+0x1],cl
   1800010e4:	42 0f b6 4c 0a 02    	movzx  ecx,BYTE PTR [rdx+r9*1+0x2]
   1800010ea:	42 88 4c 08 02       	mov    BYTE PTR [rax+r9*1+0x2],cl
   1800010ef:	42 0f b6 4c 0a 03    	movzx  ecx,BYTE PTR [rdx+r9*1+0x3]
   1800010f5:	42 88 4c 08 03       	mov    BYTE PTR [rax+r9*1+0x3],cl
   1800010fa:	49 83 c1 04          	add    r9,0x4
   1800010fe:	4d 39 c8             	cmp    r8,r9
   180001101:	75 cd                	jne    0x1800010d0
   180001103:	c3                   	ret
   180001104:	cc                   	int3
   180001105:	cc                   	int3
   180001106:	cc                   	int3
   180001107:	cc                   	int3
   180001108:	cc                   	int3
   180001109:	cc                   	int3
   18000110a:	cc                   	int3
   18000110b:	cc                   	int3
   18000110c:	cc                   	int3
   18000110d:	cc                   	int3
   18000110e:	cc                   	int3
   18000110f:	cc                   	int3
   180001110:	b8 04 00 00 00       	mov    eax,0x4
   180001115:	c3                   	ret
   180001116:	cc                   	int3
   180001117:	cc                   	int3
   180001118:	cc                   	int3
   180001119:	cc                   	int3
   18000111a:	cc                   	int3
   18000111b:	cc                   	int3
   18000111c:	cc                   	int3
   18000111d:	cc                   	int3
   18000111e:	cc                   	int3
   18000111f:	cc                   	int3
   180001120:	41 57                	push   r15
   180001122:	41 56                	push   r14
   180001124:	41 55                	push   r13
   180001126:	41 54                	push   r12
   180001128:	56                   	push   rsi
   180001129:	57                   	push   rdi
   18000112a:	55                   	push   rbp
   18000112b:	53                   	push   rbx
   18000112c:	48 81 ec 08 01 00 00 	sub    rsp,0x108
   180001133:	48 89 0d 0e 9f 00 00 	mov    QWORD PTR [rip+0x9f0e],rcx        # 0x18000b048
   18000113a:	48 85 c9             	test   rcx,rcx
   18000113d:	0f 84 f1 00 00 00    	je     0x180001234
   180001143:	48 8b 41 10          	mov    rax,QWORD PTR [rcx+0x10]
   180001147:	48 89 05 02 9f 00 00 	mov    QWORD PTR [rip+0x9f02],rax        # 0x18000b050
   18000114e:	48 85 d2             	test   rdx,rdx
   180001151:	74 15                	je     0x180001168
   180001153:	48 8d 05 6f 81 00 00 	lea    rax,[rip+0x816f]        # 0x1800092c9
   18000115a:	48 89 02             	mov    QWORD PTR [rdx],rax
   18000115d:	48 8d 05 25 89 00 00 	lea    rax,[rip+0x8925]        # 0x180009a89
   180001164:	48 89 42 08          	mov    QWORD PTR [rdx+0x8],rax
   180001168:	b8 01 00 00 00       	mov    eax,0x1
   18000116d:	48 85 c9             	test   rcx,rcx
   180001170:	0f 84 42 04 00 00    	je     0x1800015b8
   180001176:	83 39 04             	cmp    DWORD PTR [rcx],0x4
   180001179:	0f 85 39 04 00 00    	jne    0x1800015b8
   18000117f:	48 8d 35 8a 6e 00 00 	lea    rsi,[rip+0x6e8a]        # 0x180008010
   180001186:	48 8d 3d 73 6e 00 00 	lea    rdi,[rip+0x6e73]        # 0x180008000
   18000118d:	4c 8d 05 35 87 00 00 	lea    r8,[rip+0x8735]        # 0x1800098c9
   180001194:	41 bd 01 00 00 00    	mov    r13d,0x1
   18000119a:	48 89 c8             	mov    rax,rcx
   18000119d:	48 89 f1             	mov    rcx,rsi
   1800011a0:	48 89 fa             	mov    rdx,rdi
   1800011a3:	41 b9 01 00 00 00    	mov    r9d,0x1
   1800011a9:	ff 50 70             	call   QWORD PTR [rax+0x70]
   1800011ac:	89 05 4e 9e 00 00    	mov    DWORD PTR [rip+0x9e4e],eax        # 0x18000b000
   1800011b2:	48 8b 05 8f 9e 00 00 	mov    rax,QWORD PTR [rip+0x9e8f]        # 0x18000b048
   1800011b9:	48 8d 0d 19 81 00 00 	lea    rcx,[rip+0x8119]        # 0x1800092d9
   1800011c0:	48 89 4c 24 28       	mov    QWORD PTR [rsp+0x28],rcx
   1800011c5:	c7 44 24 20 80 00 00 	mov    DWORD PTR [rsp+0x20],0x80
   1800011cc:	00 
   1800011cd:	4c 8d 05 81 82 00 00 	lea    r8,[rip+0x8281]        # 0x180009455
   1800011d4:	4c 8d 8c 24 80 00 00 	lea    r9,[rsp+0x80]
   1800011db:	00 
   1800011dc:	48 89 f1             	mov    rcx,rsi
   1800011df:	48 89 fa             	mov    rdx,rdi
   1800011e2:	ff 50 78             	call   QWORD PTR [rax+0x78]
   1800011e5:	0f b6 94 24 80 00 00 	movzx  edx,BYTE PTR [rsp+0x80]
   1800011ec:	00 
   1800011ed:	45 31 e4             	xor    r12d,r12d
   1800011f0:	84 d2                	test   dl,dl
   1800011f2:	74 57                	je     0x18000124b
   1800011f4:	31 c0                	xor    eax,eax
   1800011f6:	48 8d 0d 63 9e 00 00 	lea    rcx,[rip+0x9e63]        # 0x18000b060
   1800011fd:	0f 1f 00             	nop    DWORD PTR [rax]
   180001200:	0f b6 d2             	movzx  edx,dl
   180001203:	66 89 14 41          	mov    WORD PTR [rcx+rax*2],dx
   180001207:	0f b6 94 04 81 00 00 	movzx  edx,BYTE PTR [rsp+rax*1+0x81]
   18000120e:	00 
   18000120f:	66 85 d2             	test   dx,dx
   180001212:	74 3c                	je     0x180001250
   180001214:	48 83 f8 7e          	cmp    rax,0x7e
   180001218:	74 3e                	je     0x180001258
   18000121a:	4c 8d 40 02          	lea    r8,[rax+0x2]
   18000121e:	66 89 54 41 02       	mov    WORD PTR [rcx+rax*2+0x2],dx
   180001223:	0f b6 94 04 82 00 00 	movzx  edx,BYTE PTR [rsp+rax*1+0x82]
   18000122a:	00 
   18000122b:	4c 89 c0             	mov    rax,r8
   18000122e:	84 d2                	test   dl,dl
   180001230:	75 ce                	jne    0x180001200
   180001232:	eb 2a                	jmp    0x18000125e
   180001234:	31 c0                	xor    eax,eax
   180001236:	48 89 05 13 9e 00 00 	mov    QWORD PTR [rip+0x9e13],rax        # 0x18000b050
   18000123d:	48 85 d2             	test   rdx,rdx
   180001240:	0f 85 0d ff ff ff    	jne    0x180001153
   180001246:	e9 1d ff ff ff       	jmp    0x180001168
   18000124b:	45 31 c0             	xor    r8d,r8d
   18000124e:	eb 0e                	jmp    0x18000125e
   180001250:	48 ff c0             	inc    rax
   180001253:	49 89 c0             	mov    r8,rax
   180001256:	eb 06                	jmp    0x18000125e
   180001258:	41 b8 7f 00 00 00    	mov    r8d,0x7f
   18000125e:	48 8d 05 fb 9d 00 00 	lea    rax,[rip+0x9dfb]        # 0x18000b060
   180001265:	66 42 c7 04 40 00 00 	mov    WORD PTR [rax+r8*2],0x0
   18000126c:	48 8b 05 d5 9d 00 00 	mov    rax,QWORD PTR [rip+0x9dd5]        # 0x18000b048
   180001273:	4c 8d 35 96 6d 00 00 	lea    r14,[rip+0x6d96]        # 0x180008010
   18000127a:	4c 8d 3d 7f 6d 00 00 	lea    r15,[rip+0x6d7f]        # 0x180008000
   180001281:	4c 8d 05 93 80 00 00 	lea    r8,[rip+0x8093]        # 0x18000931b
   180001288:	4c 89 f1             	mov    rcx,r14
   18000128b:	4c 89 fa             	mov    rdx,r15
   18000128e:	41 b9 14 00 00 00    	mov    r9d,0x14
   180001294:	ff 50 70             	call   QWORD PTR [rax+0x70]
   180001297:	89 c5                	mov    ebp,eax
   180001299:	48 8b 05 a8 9d 00 00 	mov    rax,QWORD PTR [rip+0x9da8]        # 0x18000b048
   1800012a0:	4c 8d 05 a4 75 00 00 	lea    r8,[rip+0x75a4]        # 0x18000884b
   1800012a7:	4c 89 f1             	mov    rcx,r14
   1800012aa:	4c 89 fa             	mov    rdx,r15
   1800012ad:	41 b9 0f 00 00 00    	mov    r9d,0xf
   1800012b3:	ff 50 70             	call   QWORD PTR [rax+0x70]
   1800012b6:	89 c6                	mov    esi,eax
   1800012b8:	48 8b 05 89 9d 00 00 	mov    rax,QWORD PTR [rip+0x9d89]        # 0x18000b048
   1800012bf:	4c 8d 05 a5 75 00 00 	lea    r8,[rip+0x75a5]        # 0x18000886b
   1800012c6:	4c 89 f1             	mov    rcx,r14
   1800012c9:	4c 89 fa             	mov    rdx,r15
   1800012cc:	41 b9 0a 00 00 00    	mov    r9d,0xa
   1800012d2:	ff 50 70             	call   QWORD PTR [rax+0x70]
   1800012d5:	89 c7                	mov    edi,eax
   1800012d7:	48 8b 05 6a 9d 00 00 	mov    rax,QWORD PTR [rip+0x9d6a]        # 0x18000b048
   1800012de:	4c 8d 05 77 75 00 00 	lea    r8,[rip+0x7577]        # 0x18000885c
   1800012e5:	4c 89 f1             	mov    rcx,r14
   1800012e8:	4c 89 fa             	mov    rdx,r15
   1800012eb:	41 b9 64 00 00 00    	mov    r9d,0x64
   1800012f1:	ff 50 70             	call   QWORD PTR [rax+0x70]
   1800012f4:	89 c3                	mov    ebx,eax
   1800012f6:	48 8b 05 4b 9d 00 00 	mov    rax,QWORD PTR [rip+0x9d4b]        # 0x18000b048
   1800012fd:	4c 8d 05 76 75 00 00 	lea    r8,[rip+0x7576]        # 0x18000887a
   180001304:	4c 89 f1             	mov    rcx,r14
   180001307:	4c 89 fa             	mov    rdx,r15
   18000130a:	41 b9 32 00 00 00    	mov    r9d,0x32
   180001310:	ff 50 70             	call   QWORD PTR [rax+0x70]
   180001313:	83 fd 02             	cmp    ebp,0x2
   180001316:	44 0f 4d ed          	cmovge r13d,ebp
   18000131a:	41 83 fd 46          	cmp    r13d,0x46
   18000131e:	ba 46 00 00 00       	mov    edx,0x46
   180001323:	41 0f 4c d5          	cmovl  edx,r13d
   180001327:	85 f6                	test   esi,esi
   180001329:	41 0f 4e f4          	cmovle esi,r12d
   18000132d:	81 fe c8 00 00 00    	cmp    esi,0xc8
   180001333:	b9 c8 00 00 00       	mov    ecx,0xc8
   180001338:	0f 4d f1             	cmovge esi,ecx
   18000133b:	85 ff                	test   edi,edi
   18000133d:	41 0f 4e fc          	cmovle edi,r12d
   180001341:	81 ff c8 00 00 00    	cmp    edi,0xc8
   180001347:	0f 4d f9             	cmovge edi,ecx
   18000134a:	85 db                	test   ebx,ebx
   18000134c:	41 0f 4e dc          	cmovle ebx,r12d
   180001350:	81 fb c8 00 00 00    	cmp    ebx,0xc8
   180001356:	0f 4d d9             	cmovge ebx,ecx
   180001359:	85 c0                	test   eax,eax
   18000135b:	44 0f 4f e0          	cmovg  r12d,eax
   18000135f:	41 81 fc c8 00 00 00 	cmp    r12d,0xc8
   180001366:	44 0f 4d e1          	cmovge r12d,ecx
   18000136a:	f3 0f 2a c2          	cvtsi2ss xmm0,edx
   18000136e:	f3 0f 2a ce          	cvtsi2ss xmm1,esi
   180001372:	f3 0f 11 05 8a 9c 00 	movss  DWORD PTR [rip+0x9c8a],xmm0        # 0x18000b004
   180001379:	00 
   18000137a:	f3 0f 10 05 0e 72 00 	movss  xmm0,DWORD PTR [rip+0x720e]        # 0x180008590
   180001381:	00 
   180001382:	f3 0f 5e c8          	divss  xmm1,xmm0
   180001386:	f3 0f 11 0d 7a 9c 00 	movss  DWORD PTR [rip+0x9c7a],xmm1        # 0x18000b008
   18000138d:	00 
   18000138e:	0f 57 c9             	xorps  xmm1,xmm1
   180001391:	f3 0f 2a cf          	cvtsi2ss xmm1,edi
   180001395:	f3 0f 5e c8          	divss  xmm1,xmm0
   180001399:	f3 0f 2a d3          	cvtsi2ss xmm2,ebx
   18000139d:	f3 0f 11 0d 67 9c 00 	movss  DWORD PTR [rip+0x9c67],xmm1        # 0x18000b00c
   1800013a4:	00 
   1800013a5:	0f 57 c9             	xorps  xmm1,xmm1
   1800013a8:	f3 41 0f 2a cc       	cvtsi2ss xmm1,r12d
   1800013ad:	f3 0f 5e d0          	divss  xmm2,xmm0
   1800013b1:	f3 0f 11 15 57 9c 00 	movss  DWORD PTR [rip+0x9c57],xmm2        # 0x18000b010
   1800013b8:	00 
   1800013b9:	f3 0f 5e c8          	divss  xmm1,xmm0
   1800013bd:	f3 0f 11 0d 4f 9c 00 	movss  DWORD PTR [rip+0x9c4f],xmm1        # 0x18000b014
   1800013c4:	00 
   1800013c5:	48 b8 61 78 2e 20 73 	movabs rax,0x65657073202e7861
   1800013cc:	70 65 65 
   1800013cf:	48 89 44 24 41       	mov    QWORD PTR [rsp+0x41],rax
   1800013d4:	66 c7 44 24 49 64 3a 	mov    WORD PTR [rsp+0x49],0x3a64
   1800013db:	c6 44 24 4b 20       	mov    BYTE PTR [rsp+0x4b],0x20
   1800013e0:	41 b3 01             	mov    r11b,0x1
   1800013e3:	b8 0c 00 00 00       	mov    eax,0xc
   1800013e8:	41 b8 cd cc cc cc    	mov    r8d,0xcccccccd
   1800013ee:	41 89 d1             	mov    r9d,edx
   1800013f1:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nop WORD PTR [rax+rax*1+0x0]
   1800013f8:	0f 1f 84 00 00 00 00 
   1800013ff:	00 
   180001400:	44 89 d9             	mov    ecx,r11d
   180001403:	4c 8d 58 f4          	lea    r11,[rax-0xc]
   180001407:	45 89 ca             	mov    r10d,r9d
   18000140a:	4d 0f af d0          	imul   r10,r8
   18000140e:	49 c1 ea 23          	shr    r10,0x23
   180001412:	47 8d 34 12          	lea    r14d,[r10+r10*1]
   180001416:	43 8d 2c b6          	lea    ebp,[r14+r14*4]
   18000141a:	45 89 ce             	mov    r14d,r9d
   18000141d:	41 29 ee             	sub    r14d,ebp
   180001420:	41 80 ce 30          	or     r14b,0x30
   180001424:	44 88 74 04 28       	mov    BYTE PTR [rsp+rax*1+0x28],r14b
   180001429:	48 ff c0             	inc    rax
   18000142c:	49 83 fb 0a          	cmp    r11,0xa
   180001430:	77 0d                	ja     0x18000143f
   180001432:	44 8d 59 01          	lea    r11d,[rcx+0x1]
   180001436:	41 83 f9 09          	cmp    r9d,0x9
   18000143a:	45 89 d1             	mov    r9d,r10d
   18000143d:	77 c1                	ja     0x180001400
   18000143f:	4c 8d 50 f4          	lea    r10,[rax-0xc]
   180001443:	4c 8d 40 f3          	lea    r8,[rax-0xd]
   180001447:	49 83 f8 03          	cmp    r8,0x3
   18000144b:	73 1a                	jae    0x180001467
   18000144d:	41 b9 0c 00 00 00    	mov    r9d,0xc
   180001453:	41 bb 0d 00 00 00    	mov    r11d,0xd
   180001459:	4d 89 d6             	mov    r14,r10
   18000145c:	41 f6 c2 03          	test   r10b,0x3
   180001460:	75 5f                	jne    0x1800014c1
   180001462:	e9 91 00 00 00       	jmp    0x1800014f8
   180001467:	4d 89 d3             	mov    r11,r10
   18000146a:	49 83 e3 fc          	and    r11,0xfffffffffffffffc
   18000146e:	49 f7 db             	neg    r11
   180001471:	41 b9 0c 00 00 00    	mov    r9d,0xc
   180001477:	4d 89 d6             	mov    r14,r10
   18000147a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   180001480:	42 0f b7 6c 34 30    	movzx  ebp,WORD PTR [rsp+r14*1+0x30]
   180001486:	46 0f b7 7c 34 32    	movzx  r15d,WORD PTR [rsp+r14*1+0x32]
   18000148c:	66 41 c1 c7 08       	rol    r15w,0x8
   180001491:	66 46 89 7c 0c 40    	mov    WORD PTR [rsp+r9*1+0x40],r15w
   180001497:	66 c1 c5 08          	rol    bp,0x8
   18000149b:	66 42 89 6c 0c 42    	mov    WORD PTR [rsp+r9*1+0x42],bp
   1800014a1:	49 83 c6 fc          	add    r14,0xfffffffffffffffc
   1800014a5:	4f 8d 3c 0b          	lea    r15,[r11+r9*1]
   1800014a9:	49 83 c7 04          	add    r15,0x4
   1800014ad:	49 83 c1 04          	add    r9,0x4
   1800014b1:	49 83 ff 0c          	cmp    r15,0xc
   1800014b5:	75 c9                	jne    0x180001480
   1800014b7:	4d 8d 59 01          	lea    r11,[r9+0x1]
   1800014bb:	41 f6 c2 03          	test   r10b,0x3
   1800014bf:	74 37                	je     0x1800014f8
   1800014c1:	4c 8d 54 24 34       	lea    r10,[rsp+0x34]
   1800014c6:	4d 01 f2             	add    r10,r14
   1800014c9:	49 ff ca             	dec    r10
   1800014cc:	0f b6 c9             	movzx  ecx,cl
   1800014cf:	83 e1 03             	and    ecx,0x3
   1800014d2:	48 f7 d9             	neg    rcx
   1800014d5:	45 31 f6             	xor    r14d,r14d
   1800014d8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   1800014df:	00 
   1800014e0:	43 0f b6 2c 32       	movzx  ebp,BYTE PTR [r10+r14*1]
   1800014e5:	42 88 6c 0c 40       	mov    BYTE PTR [rsp+r9*1+0x40],bpl
   1800014ea:	4d 89 d9             	mov    r9,r11
   1800014ed:	49 ff c3             	inc    r11
   1800014f0:	49 ff ce             	dec    r14
   1800014f3:	4c 39 f1             	cmp    rcx,r14
   1800014f6:	75 e8                	jne    0x1800014e0
   1800014f8:	49 83 f8 31          	cmp    r8,0x31
   1800014fc:	77 1b                	ja     0x180001519
   1800014fe:	c6 44 04 40 20       	mov    BYTE PTR [rsp+rax*1+0x40],0x20
   180001503:	42 c6 44 1c 40 6b    	mov    BYTE PTR [rsp+r11*1+0x40],0x6b
   180001509:	66 c7 44 04 42 6d 2f 	mov    WORD PTR [rsp+rax*1+0x42],0x2f6d
   180001510:	c6 44 04 44 68       	mov    BYTE PTR [rsp+rax*1+0x44],0x68
   180001515:	48 83 c0 05          	add    rax,0x5
   180001519:	c6 44 04 40 00       	mov    BYTE PTR [rsp+rax*1+0x40],0x0
   18000151e:	41 b0 4d             	mov    r8b,0x4d
   180001521:	31 c9                	xor    ecx,ecx
   180001523:	48 8d 05 56 9c 00 00 	lea    rax,[rip+0x9c56]        # 0x18000b180
   18000152a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   180001530:	45 0f b6 c0          	movzx  r8d,r8b
   180001534:	66 44 89 04 48       	mov    WORD PTR [rax+rcx*2],r8w
   180001539:	44 0f b6 44 0c 41    	movzx  r8d,BYTE PTR [rsp+rcx*1+0x41]
   18000153f:	66 45 85 c0          	test   r8w,r8w
   180001543:	74 20                	je     0x180001565
   180001545:	48 83 f9 3e          	cmp    rcx,0x3e
   180001549:	74 22                	je     0x18000156d
   18000154b:	4c 8d 49 02          	lea    r9,[rcx+0x2]
   18000154f:	66 44 89 44 48 02    	mov    WORD PTR [rax+rcx*2+0x2],r8w
   180001555:	44 0f b6 44 0c 42    	movzx  r8d,BYTE PTR [rsp+rcx*1+0x42]
   18000155b:	4c 89 c9             	mov    rcx,r9
   18000155e:	45 84 c0             	test   r8b,r8b
   180001561:	75 cd                	jne    0x180001530
   180001563:	eb 0e                	jmp    0x180001573
   180001565:	48 ff c1             	inc    rcx
   180001568:	49 89 c9             	mov    r9,rcx
   18000156b:	eb 06                	jmp    0x180001573
   18000156d:	41 b9 3f 00 00 00    	mov    r9d,0x3f
   180001573:	66 42 c7 04 48 00 00 	mov    WORD PTR [rax+r9*2],0x0
   18000157a:	83 3d 7f 9a 00 00 00 	cmp    DWORD PTR [rip+0x9a7f],0x0        # 0x18000b000
   180001581:	48 8b 05 c0 9a 00 00 	mov    rax,QWORD PTR [rip+0x9ac0]        # 0x18000b048
   180001588:	48 8b 40 38          	mov    rax,QWORD PTR [rax+0x38]
   18000158c:	74 1c                	je     0x1800015aa
   18000158e:	44 89 64 24 28       	mov    DWORD PTR [rsp+0x28],r12d
   180001593:	89 5c 24 20          	mov    DWORD PTR [rsp+0x20],ebx
   180001597:	48 8d 0d d5 85 00 00 	lea    rcx,[rip+0x85d5]        # 0x180009b73
   18000159e:	41 89 f0             	mov    r8d,esi
   1800015a1:	41 89 f9             	mov    r9d,edi
   1800015a4:	ff d0                	call   rax
   1800015a6:	31 c0                	xor    eax,eax
   1800015a8:	eb 0e                	jmp    0x1800015b8
   1800015aa:	48 8d 0d fe 82 00 00 	lea    rcx,[rip+0x82fe]        # 0x1800098af
   1800015b1:	ff d0                	call   rax
   1800015b3:	b8 01 00 00 00       	mov    eax,0x1
   1800015b8:	48 81 c4 08 01 00 00 	add    rsp,0x108
   1800015bf:	5b                   	pop    rbx
   1800015c0:	5d                   	pop    rbp
   1800015c1:	5f                   	pop    rdi
   1800015c2:	5e                   	pop    rsi
   1800015c3:	41 5c                	pop    r12
   1800015c5:	41 5d                	pop    r13
   1800015c7:	41 5e                	pop    r14
   1800015c9:	41 5f                	pop    r15
   1800015cb:	c3                   	ret
   1800015cc:	cc                   	int3
   1800015cd:	cc                   	int3
   1800015ce:	cc                   	int3
   1800015cf:	cc                   	int3
   1800015d0:	56                   	push   rsi
   1800015d1:	57                   	push   rdi
   1800015d2:	53                   	push   rbx
   1800015d3:	48 83 ec 40          	sub    rsp,0x40
   1800015d7:	e9 24 0d 01 00       	jmp    0x180012300
   1800015dc:	90                   	nop
   1800015dd:	90                   	nop
   1800015de:	90                   	nop
   1800015df:	90                   	nop
   1800015e0:	90                   	nop
   1800015e1:	90                   	nop
   1800015e2:	90                   	nop
   1800015e3:	90                   	nop
   1800015e4:	90                   	nop
   1800015e5:	90                   	nop
   1800015e6:	90                   	nop
   1800015e7:	83 38 04             	cmp    DWORD PTR [rax],0x4
   1800015ea:	0f 94 c1             	sete   cl
   1800015ed:	48 8b 3d 5c 9a 00 00 	mov    rdi,QWORD PTR [rip+0x9a5c]        # 0x18000b050
   1800015f4:	48 85 ff             	test   rdi,rdi
   1800015f7:	0f 95 c2             	setne  dl
   1800015fa:	20 ca                	and    dl,cl
   1800015fc:	80 fa 01             	cmp    dl,0x1
   1800015ff:	0f 85 25 04 00 00    	jne    0x180001a2a
   180001605:	48 83 78 50 00       	cmp    QWORD PTR [rax+0x50],0x0
   18000160a:	0f 84 1a 04 00 00    	je     0x180001a2a
   180001610:	4c 8b 40 60          	mov    r8,QWORD PTR [rax+0x60]
   180001614:	4d 85 c0             	test   r8,r8
   180001617:	0f 84 0d 04 00 00    	je     0x180001a2a
   18000161d:	48 83 78 58 00       	cmp    QWORD PTR [rax+0x58],0x0
   180001622:	0f 84 02 04 00 00    	je     0x180001a2a
   180001628:	48 81 78 18 84 90 44 	cmp    QWORD PTR [rax+0x18],0x449084
   18000162f:	00 
   180001630:	0f 82 f4 03 00 00    	jb     0x180001a2a
   180001636:	48 8d b7 70 90 44 00 	lea    rsi,[rdi+0x449070]
   18000163d:	ba 14 00 00 00       	mov    edx,0x14
   180001642:	48 89 f1             	mov    rcx,rsi
   180001645:	41 ff d0             	call   r8
   180001648:	85 c0                	test   eax,eax
   18000164a:	0f 84 da 03 00 00    	je     0x180001a2a
   180001650:	80 3e 40             	cmp    BYTE PTR [rsi],0x40
   180001653:	0f 85 d1 03 00 00    	jne    0x180001a2a
   180001659:	80 bf 71 90 44 00 57 	cmp    BYTE PTR [rdi+0x449071],0x57
   180001660:	0f 85 c4 03 00 00    	jne    0x180001a2a
   180001666:	80 bf 72 90 44 00 48 	cmp    BYTE PTR [rdi+0x449072],0x48
   18000166d:	0f 85 b7 03 00 00    	jne    0x180001a2a
   180001673:	80 bf 73 90 44 00 83 	cmp    BYTE PTR [rdi+0x449073],0x83
   18000167a:	0f 85 aa 03 00 00    	jne    0x180001a2a
   180001680:	80 bf 74 90 44 00 ec 	cmp    BYTE PTR [rdi+0x449074],0xec
   180001687:	0f 85 9d 03 00 00    	jne    0x180001a2a
   18000168d:	80 bf 75 90 44 00 30 	cmp    BYTE PTR [rdi+0x449075],0x30
   180001694:	0f 85 90 03 00 00    	jne    0x180001a2a
   18000169a:	80 bf 76 90 44 00 48 	cmp    BYTE PTR [rdi+0x449076],0x48
   1800016a1:	0f 85 83 03 00 00    	jne    0x180001a2a
   1800016a7:	80 bf 77 90 44 00 c7 	cmp    BYTE PTR [rdi+0x449077],0xc7
   1800016ae:	0f 85 76 03 00 00    	jne    0x180001a2a
   1800016b4:	80 bf 78 90 44 00 44 	cmp    BYTE PTR [rdi+0x449078],0x44
   1800016bb:	0f 85 69 03 00 00    	jne    0x180001a2a
   1800016c1:	80 bf 79 90 44 00 24 	cmp    BYTE PTR [rdi+0x449079],0x24
   1800016c8:	0f 85 5c 03 00 00    	jne    0x180001a2a
   1800016ce:	80 bf 7a 90 44 00 20 	cmp    BYTE PTR [rdi+0x44907a],0x20
   1800016d5:	0f 85 4f 03 00 00    	jne    0x180001a2a
   1800016db:	80 bf 7b 90 44 00 fe 	cmp    BYTE PTR [rdi+0x44907b],0xfe
   1800016e2:	0f 85 42 03 00 00    	jne    0x180001a2a
   1800016e8:	80 bf 7c 90 44 00 ff 	cmp    BYTE PTR [rdi+0x44907c],0xff
   1800016ef:	0f 85 35 03 00 00    	jne    0x180001a2a
   1800016f5:	80 bf 7d 90 44 00 ff 	cmp    BYTE PTR [rdi+0x44907d],0xff
   1800016fc:	0f 85 28 03 00 00    	jne    0x180001a2a
   180001702:	80 bf 7e 90 44 00 ff 	cmp    BYTE PTR [rdi+0x44907e],0xff
   180001709:	0f 85 1b 03 00 00    	jne    0x180001a2a
   18000170f:	80 bf 7f 90 44 00 48 	cmp    BYTE PTR [rdi+0x44907f],0x48
   180001716:	0f 85 0e 03 00 00    	jne    0x180001a2a
   18000171c:	80 bf 80 90 44 00 89 	cmp    BYTE PTR [rdi+0x449080],0x89
   180001723:	0f 85 01 03 00 00    	jne    0x180001a2a
   180001729:	80 bf 81 90 44 00 5c 	cmp    BYTE PTR [rdi+0x449081],0x5c
   180001730:	0f 85 f4 02 00 00    	jne    0x180001a2a
   180001736:	80 bf 82 90 44 00 24 	cmp    BYTE PTR [rdi+0x449082],0x24
   18000173d:	0f 85 e7 02 00 00    	jne    0x180001a2a
   180001743:	80 bf 83 90 44 00 50 	cmp    BYTE PTR [rdi+0x449083],0x50
   18000174a:	0f 85 da 02 00 00    	jne    0x180001a2a
   180001750:	48 8b 05 f1 98 00 00 	mov    rax,QWORD PTR [rip+0x98f1]        # 0x18000b048
   180001757:	48 85 c0             	test   rax,rax
   18000175a:	0f 95 c1             	setne  cl
   18000175d:	48 8b 3d ec 98 00 00 	mov    rdi,QWORD PTR [rip+0x98ec]        # 0x18000b050
   180001764:	48 85 ff             	test   rdi,rdi
   180001767:	0f 95 c2             	setne  dl
   18000176a:	20 ca                	and    dl,cl
   18000176c:	80 fa 01             	cmp    dl,0x1
   18000176f:	0f 85 b5 02 00 00    	jne    0x180001a2a
   180001775:	48 81 78 18 2e de 01 	cmp    QWORD PTR [rax+0x18],0x1de2e
   18000177c:	00 
   18000177d:	0f 82 a7 02 00 00    	jb     0x180001a2a
   180001783:	48 8d b7 20 de 01 00 	lea    rsi,[rdi+0x1de20]
   18000178a:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   18000178e:	48 85 c0             	test   rax,rax
   180001791:	74 12                	je     0x1800017a5
   180001793:	ba 0e 00 00 00       	mov    edx,0xe
   180001798:	48 89 f1             	mov    rcx,rsi
   18000179b:	ff d0                	call   rax
   18000179d:	85 c0                	test   eax,eax
   18000179f:	0f 84 85 02 00 00    	je     0x180001a2a
   1800017a5:	80 3e 48             	cmp    BYTE PTR [rsi],0x48
   1800017a8:	0f 85 7c 02 00 00    	jne    0x180001a2a
   1800017ae:	80 bf 21 de 01 00 89 	cmp    BYTE PTR [rdi+0x1de21],0x89
   1800017b5:	0f 85 6f 02 00 00    	jne    0x180001a2a
   1800017bb:	80 bf 22 de 01 00 5c 	cmp    BYTE PTR [rdi+0x1de22],0x5c
   1800017c2:	0f 85 62 02 00 00    	jne    0x180001a2a
   1800017c8:	80 bf 23 de 01 00 24 	cmp    BYTE PTR [rdi+0x1de23],0x24
   1800017cf:	0f 85 55 02 00 00    	jne    0x180001a2a
   1800017d5:	80 bf 24 de 01 00 08 	cmp    BYTE PTR [rdi+0x1de24],0x8
   1800017dc:	0f 85 48 02 00 00    	jne    0x180001a2a
   1800017e2:	80 bf 25 de 01 00 57 	cmp    BYTE PTR [rdi+0x1de25],0x57
   1800017e9:	0f 85 3b 02 00 00    	jne    0x180001a2a
   1800017ef:	80 bf 26 de 01 00 48 	cmp    BYTE PTR [rdi+0x1de26],0x48
   1800017f6:	0f 85 2e 02 00 00    	jne    0x180001a2a
   1800017fc:	80 bf 27 de 01 00 83 	cmp    BYTE PTR [rdi+0x1de27],0x83
   180001803:	0f 85 21 02 00 00    	jne    0x180001a2a
   180001809:	80 bf 28 de 01 00 ec 	cmp    BYTE PTR [rdi+0x1de28],0xec
   180001810:	0f 85 14 02 00 00    	jne    0x180001a2a
   180001816:	80 bf 29 de 01 00 20 	cmp    BYTE PTR [rdi+0x1de29],0x20
   18000181d:	0f 85 07 02 00 00    	jne    0x180001a2a
   180001823:	80 bf 2a de 01 00 48 	cmp    BYTE PTR [rdi+0x1de2a],0x48
   18000182a:	0f 85 fa 01 00 00    	jne    0x180001a2a
   180001830:	80 bf 2b de 01 00 8b 	cmp    BYTE PTR [rdi+0x1de2b],0x8b
   180001837:	0f 85 ed 01 00 00    	jne    0x180001a2a
   18000183d:	80 bf 2c de 01 00 41 	cmp    BYTE PTR [rdi+0x1de2c],0x41
   180001844:	0f 85 e0 01 00 00    	jne    0x180001a2a
   18000184a:	80 bf 2d de 01 00 08 	cmp    BYTE PTR [rdi+0x1de2d],0x8
   180001851:	0f 85 d3 01 00 00    	jne    0x180001a2a
   180001857:	48 8b 05 ea 97 00 00 	mov    rax,QWORD PTR [rip+0x97ea]        # 0x18000b048
   18000185e:	48 85 c0             	test   rax,rax
   180001861:	0f 95 c1             	setne  cl
   180001864:	48 8b 3d e5 97 00 00 	mov    rdi,QWORD PTR [rip+0x97e5]        # 0x18000b050
   18000186b:	48 85 ff             	test   rdi,rdi
   18000186e:	0f 95 c2             	setne  dl
   180001871:	20 ca                	and    dl,cl
   180001873:	80 fa 01             	cmp    dl,0x1
   180001876:	0f 85 ae 01 00 00    	jne    0x180001a2a
   18000187c:	48 81 78 18 20 61 29 	cmp    QWORD PTR [rax+0x18],0x296120
   180001883:	00 
   180001884:	0f 82 a0 01 00 00    	jb     0x180001a2a
   18000188a:	48 8d b7 10 61 29 00 	lea    rsi,[rdi+0x296110]
   180001891:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   180001895:	48 85 c0             	test   rax,rax
   180001898:	74 12                	je     0x1800018ac
   18000189a:	ba 10 00 00 00       	mov    edx,0x10
   18000189f:	48 89 f1             	mov    rcx,rsi
   1800018a2:	ff d0                	call   rax
   1800018a4:	85 c0                	test   eax,eax
   1800018a6:	0f 84 7e 01 00 00    	je     0x180001a2a
   1800018ac:	80 3e 4c             	cmp    BYTE PTR [rsi],0x4c
   1800018af:	0f 85 75 01 00 00    	jne    0x180001a2a
   1800018b5:	80 bf 11 61 29 00 8b 	cmp    BYTE PTR [rdi+0x296111],0x8b
   1800018bc:	0f 85 68 01 00 00    	jne    0x180001a2a
   1800018c2:	80 bf 12 61 29 00 dc 	cmp    BYTE PTR [rdi+0x296112],0xdc
   1800018c9:	0f 85 5b 01 00 00    	jne    0x180001a2a
   1800018cf:	80 bf 13 61 29 00 55 	cmp    BYTE PTR [rdi+0x296113],0x55
   1800018d6:	0f 85 4e 01 00 00    	jne    0x180001a2a
   1800018dc:	80 bf 14 61 29 00 53 	cmp    BYTE PTR [rdi+0x296114],0x53
   1800018e3:	0f 85 41 01 00 00    	jne    0x180001a2a
   1800018e9:	80 bf 15 61 29 00 56 	cmp    BYTE PTR [rdi+0x296115],0x56
   1800018f0:	0f 85 34 01 00 00    	jne    0x180001a2a
   1800018f6:	80 bf 16 61 29 00 57 	cmp    BYTE PTR [rdi+0x296116],0x57
   1800018fd:	0f 85 27 01 00 00    	jne    0x180001a2a
   180001903:	80 bf 17 61 29 00 41 	cmp    BYTE PTR [rdi+0x296117],0x41
   18000190a:	0f 85 1a 01 00 00    	jne    0x180001a2a
   180001910:	80 bf 18 61 29 00 55 	cmp    BYTE PTR [rdi+0x296118],0x55
   180001917:	0f 85 0d 01 00 00    	jne    0x180001a2a
   18000191d:	80 bf 19 61 29 00 49 	cmp    BYTE PTR [rdi+0x296119],0x49
   180001924:	0f 85 00 01 00 00    	jne    0x180001a2a
   18000192a:	80 bf 1a 61 29 00 8d 	cmp    BYTE PTR [rdi+0x29611a],0x8d
   180001931:	0f 85 f3 00 00 00    	jne    0x180001a2a
   180001937:	80 bf 1b 61 29 00 ab 	cmp    BYTE PTR [rdi+0x29611b],0xab
   18000193e:	0f 85 e6 00 00 00    	jne    0x180001a2a
   180001944:	80 bf 1c 61 29 00 18 	cmp    BYTE PTR [rdi+0x29611c],0x18
   18000194b:	0f 85 d9 00 00 00    	jne    0x180001a2a
   180001951:	80 bf 1d 61 29 00 fc 	cmp    BYTE PTR [rdi+0x29611d],0xfc
   180001958:	0f 85 cc 00 00 00    	jne    0x180001a2a
   18000195e:	80 bf 1e 61 29 00 ff 	cmp    BYTE PTR [rdi+0x29611e],0xff
   180001965:	0f 85 bf 00 00 00    	jne    0x180001a2a
   18000196b:	80 bf 1f 61 29 00 ff 	cmp    BYTE PTR [rdi+0x29611f],0xff
   180001972:	0f 85 b2 00 00 00    	jne    0x180001a2a
   180001978:	48 8d 15 f1 66 00 00 	lea    rdx,[rip+0x66f1]        # 0x180008070
   18000197f:	41 b8 15 00 00 00    	mov    r8d,0x15
   180001985:	b9 d0 30 21 00       	mov    ecx,0x2130d0
   18000198a:	e8 a1 23 00 00       	call   0x180003d30
   18000198f:	85 c0                	test   eax,eax
   180001991:	0f 84 93 00 00 00    	je     0x180001a2a
   180001997:	e8 04 07 00 00       	call   0x1800020a0
   18000199c:	48 8b 15 a5 96 00 00 	mov    rdx,QWORD PTR [rip+0x96a5]        # 0x18000b048
   1800019a3:	85 c0                	test   eax,eax
   1800019a5:	0f 84 9d 00 00 00    	je     0x180001a48
   1800019ab:	48 8b 42 48          	mov    rax,QWORD PTR [rdx+0x48]
   1800019af:	48 85 c0             	test   rax,rax
   1800019b2:	74 6d                	je     0x180001a21
   1800019b4:	48 8b 4a 08          	mov    rcx,QWORD PTR [rdx+0x8]
   1800019b8:	48 8d 15 68 71 00 00 	lea    rdx,[rip+0x7168]        # 0x180008b27
   1800019bf:	48 89 54 24 28       	mov    QWORD PTR [rsp+0x28],rdx
   1800019c4:	48 8d 15 6d 98 00 00 	lea    rdx,[rip+0x986d]        # 0x18000b238
   1800019cb:	48 89 54 24 20       	mov    QWORD PTR [rsp+0x20],rdx
   1800019d0:	48 8d 15 69 68 00 00 	lea    rdx,[rip+0x6869]        # 0x180008240
   1800019d7:	4c 8d 05 2b 75 00 00 	lea    r8,[rip+0x752b]        # 0x180008f09
   1800019de:	4c 8d 0d db 23 00 00 	lea    r9,[rip+0x23db]        # 0x180003dc0
   1800019e5:	ff d0                	call   rax
   1800019e7:	85 c0                	test   eax,eax
   1800019e9:	0f 94 c0             	sete   al
   1800019ec:	48 83 3d 44 98 00 00 	cmp    QWORD PTR [rip+0x9844],0x0        # 0x18000b238
   1800019f3:	00 
   1800019f4:	0f 94 c3             	sete   bl
   1800019f7:	08 c3                	or     bl,al
   1800019f9:	48 8b 05 48 96 00 00 	mov    rax,QWORD PTR [rip+0x9648]        # 0x18000b048
   180001a00:	48 8d 15 ae 6c 00 00 	lea    rdx,[rip+0x6cae]        # 0x1800086b5
   180001a07:	48 8d 0d 81 6f 00 00 	lea    rcx,[rip+0x6f81]        # 0x18000898f
   180001a0e:	48 0f 45 ca          	cmovne rcx,rdx
   180001a12:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180001a15:	80 fb 01             	cmp    bl,0x1
   180001a18:	75 3a                	jne    0x180001a54
   180001a1a:	48 8b 15 27 96 00 00 	mov    rdx,QWORD PTR [rip+0x9627]        # 0x18000b048
   180001a21:	48 8d 0d 7e 74 00 00 	lea    rcx,[rip+0x747e]        # 0x180008ea6
   180001a28:	eb 25                	jmp    0x180001a4f
   180001a2a:	48 8b 05 17 96 00 00 	mov    rax,QWORD PTR [rip+0x9617]        # 0x18000b048
   180001a31:	48 8d 0d e4 6e 00 00 	lea    rcx,[rip+0x6ee4]        # 0x18000891c
   180001a38:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180001a3b:	b8 01 00 00 00       	mov    eax,0x1
   180001a40:	48 83 c4 40          	add    rsp,0x40
   180001a44:	5b                   	pop    rbx
   180001a45:	5f                   	pop    rdi
   180001a46:	5e                   	pop    rsi
   180001a47:	c3                   	ret
   180001a48:	48 8d 0d 13 7a 00 00 	lea    rcx,[rip+0x7a13]        # 0x180009462
   180001a4f:	ff 52 38             	call   QWORD PTR [rdx+0x38]
   180001a52:	eb e7                	jmp    0x180001a3b
   180001a54:	e8 17 08 00 00       	call   0x180002270
   180001a59:	85 c0                	test   eax,eax
   180001a5b:	0f 84 b8 05 00 00    	je     0x180002019
   180001a61:	e8 5a 09 00 00       	call   0x1800023c0
   180001a66:	85 c0                	test   eax,eax
   180001a68:	0f 84 ab 05 00 00    	je     0x180002019
   180001a6e:	48 8b 0d d3 95 00 00 	mov    rcx,QWORD PTR [rip+0x95d3]        # 0x18000b048
   180001a75:	48 8b 41 48          	mov    rax,QWORD PTR [rcx+0x48]
   180001a79:	48 85 c0             	test   rax,rax
   180001a7c:	0f 84 a1 00 00 00    	je     0x180001b23
   180001a82:	48 8b 49 08          	mov    rcx,QWORD PTR [rcx+0x8]
   180001a86:	48 8d 15 fa 78 00 00 	lea    rdx,[rip+0x78fa]        # 0x180009387
   180001a8d:	48 89 54 24 28       	mov    QWORD PTR [rsp+0x28],rdx
   180001a92:	48 8d 15 af 97 00 00 	lea    rdx,[rip+0x97af]        # 0x18000b248
   180001a99:	48 89 54 24 20       	mov    QWORD PTR [rsp+0x20],rdx
   180001a9e:	48 8d 35 14 66 00 00 	lea    rsi,[rip+0x6614]        # 0x1800080b9
   180001aa5:	4c 8d 05 c4 68 00 00 	lea    r8,[rip+0x68c4]        # 0x180008370
   180001aac:	4c 8d 0d cd 23 00 00 	lea    r9,[rip+0x23cd]        # 0x180003e80
   180001ab3:	48 89 f2             	mov    rdx,rsi
   180001ab6:	ff d0                	call   rax
   180001ab8:	89 c7                	mov    edi,eax
   180001aba:	48 8b 05 87 95 00 00 	mov    rax,QWORD PTR [rip+0x9587]        # 0x18000b048
   180001ac1:	48 8b 48 08          	mov    rcx,QWORD PTR [rax+0x8]
   180001ac5:	48 8d 15 2b 78 00 00 	lea    rdx,[rip+0x782b]        # 0x1800092f7
   180001acc:	48 89 54 24 28       	mov    QWORD PTR [rsp+0x28],rdx
   180001ad1:	48 8d 15 78 97 00 00 	lea    rdx,[rip+0x9778]        # 0x18000b250
   180001ad8:	48 89 54 24 20       	mov    QWORD PTR [rsp+0x20],rdx
   180001add:	4c 8d 05 bc 68 00 00 	lea    r8,[rip+0x68bc]        # 0x1800083a0
   180001ae4:	4c 8d 0d f5 23 00 00 	lea    r9,[rip+0x23f5]        # 0x180003ee0
   180001aeb:	48 89 f2             	mov    rdx,rsi
   180001aee:	ff 50 48             	call   QWORD PTR [rax+0x48]
   180001af1:	85 c0                	test   eax,eax
   180001af3:	48 8d 15 3e 6c 00 00 	lea    rdx,[rip+0x6c3e]        # 0x180008738
   180001afa:	48 8d 05 31 77 00 00 	lea    rax,[rip+0x7731]        # 0x180009232
   180001b01:	48 0f 44 d0          	cmove  rdx,rax
   180001b05:	4c 8b 0d 3c 95 00 00 	mov    r9,QWORD PTR [rip+0x953c]        # 0x18000b048
   180001b0c:	85 ff                	test   edi,edi
   180001b0e:	48 0f 44 d0          	cmove  rdx,rax
   180001b12:	48 8d 0d 27 85 00 00 	lea    rcx,[rip+0x8527]        # 0x18000a040
   180001b19:	41 b8 51 06 15 00    	mov    r8d,0x150651
   180001b1f:	41 ff 51 38          	call   QWORD PTR [r9+0x38]
   180001b23:	80 3d 32 97 00 00 00 	cmp    BYTE PTR [rip+0x9732],0x0        # 0x18000b25c
   180001b2a:	0f 85 a5 03 00 00    	jne    0x180001ed5
   180001b30:	e8 3b 07 00 00       	call   0x180002270
   180001b35:	48 8b 15 0c 95 00 00 	mov    rdx,QWORD PTR [rip+0x950c]        # 0x18000b048
   180001b3c:	85 c0                	test   eax,eax
   180001b3e:	0f 84 e8 04 00 00    	je     0x18000202c
   180001b44:	48 8b 42 58          	mov    rax,QWORD PTR [rdx+0x58]
   180001b48:	48 85 c0             	test   rax,rax
   180001b4b:	0f 84 4b 01 00 00    	je     0x180001c9c
   180001b51:	48 8b 1d f8 94 00 00 	mov    rbx,QWORD PTR [rip+0x94f8]        # 0x18000b050
   180001b58:	48 8d 8b 50 cf 3b 00 	lea    rcx,[rbx+0x3bcf50]
   180001b5f:	ba 40 00 00 00       	mov    edx,0x40
   180001b64:	ff d0                	call   rax
   180001b66:	48 85 c0             	test   rax,rax
   180001b69:	0f 84 2d 01 00 00    	je     0x180001c9c
   180001b6f:	48 89 c6             	mov    rsi,rax
   180001b72:	c6 40 04 28          	mov    BYTE PTR [rax+0x4],0x28
   180001b76:	c7 00 0f b6 44 24    	mov    DWORD PTR [rax],0x2444b60f
   180001b7c:	48 63 83 59 cf 3b 00 	movsxd rax,DWORD PTR [rbx+0x3bcf59]
   180001b83:	48 63 93 61 cf 3b 00 	movsxd rdx,DWORD PTR [rbx+0x3bcf61]
   180001b8a:	48 8d 0c 03          	lea    rcx,[rbx+rax*1]
   180001b8e:	48 81 c1 5d cf 3b 00 	add    rcx,0x3bcf5d
   180001b95:	48 8d 04 13          	lea    rax,[rbx+rdx*1]
   180001b99:	48 05 65 cf 3b 00    	add    rax,0x3bcf65
   180001b9f:	48 81 c3 65 cf 3b 00 	add    rbx,0x3bcf65
   180001ba6:	66 c7 46 05 49 bb    	mov    WORD PTR [rsi+0x5],0xbb49
   180001bac:	88 4e 07             	mov    BYTE PTR [rsi+0x7],cl
   180001baf:	88 6e 08             	mov    BYTE PTR [rsi+0x8],ch
   180001bb2:	89 ca                	mov    edx,ecx
   180001bb4:	c1 ea 10             	shr    edx,0x10
   180001bb7:	88 56 09             	mov    BYTE PTR [rsi+0x9],dl
   180001bba:	89 ca                	mov    edx,ecx
   180001bbc:	c1 ea 18             	shr    edx,0x18
   180001bbf:	88 56 0a             	mov    BYTE PTR [rsi+0xa],dl
   180001bc2:	48 89 ca             	mov    rdx,rcx
   180001bc5:	48 c1 ea 20          	shr    rdx,0x20
   180001bc9:	88 56 0b             	mov    BYTE PTR [rsi+0xb],dl
   180001bcc:	48 89 ca             	mov    rdx,rcx
   180001bcf:	48 c1 ea 28          	shr    rdx,0x28
   180001bd3:	88 56 0c             	mov    BYTE PTR [rsi+0xc],dl
   180001bd6:	48 89 ca             	mov    rdx,rcx
   180001bd9:	48 c1 ea 30          	shr    rdx,0x30
   180001bdd:	88 56 0d             	mov    BYTE PTR [rsi+0xd],dl
   180001be0:	48 c1 e9 38          	shr    rcx,0x38
   180001be4:	88 4e 0e             	mov    BYTE PTR [rsi+0xe],cl
   180001be7:	c7 46 0f f3 41 0f 10 	mov    DWORD PTR [rsi+0xf],0x100f41f3
   180001bee:	c6 46 13 13          	mov    BYTE PTR [rsi+0x13],0x13
   180001bf2:	66 c7 46 14 49 bb    	mov    WORD PTR [rsi+0x14],0xbb49
   180001bf8:	88 46 16             	mov    BYTE PTR [rsi+0x16],al
   180001bfb:	88 66 17             	mov    BYTE PTR [rsi+0x17],ah
   180001bfe:	89 c1                	mov    ecx,eax
   180001c00:	c1 e9 10             	shr    ecx,0x10
   180001c03:	88 4e 18             	mov    BYTE PTR [rsi+0x18],cl
   180001c06:	89 c1                	mov    ecx,eax
   180001c08:	c1 e9 18             	shr    ecx,0x18
   180001c0b:	88 4e 19             	mov    BYTE PTR [rsi+0x19],cl
   180001c0e:	48 89 c1             	mov    rcx,rax
   180001c11:	48 c1 e9 20          	shr    rcx,0x20
   180001c15:	88 4e 1a             	mov    BYTE PTR [rsi+0x1a],cl
   180001c18:	48 89 c1             	mov    rcx,rax
   180001c1b:	48 c1 e9 28          	shr    rcx,0x28
   180001c1f:	88 4e 1b             	mov    BYTE PTR [rsi+0x1b],cl
   180001c22:	48 89 c1             	mov    rcx,rax
   180001c25:	48 c1 e9 30          	shr    rcx,0x30
   180001c29:	88 4e 1c             	mov    BYTE PTR [rsi+0x1c],cl
   180001c2c:	48 c1 e8 38          	shr    rax,0x38
   180001c30:	88 46 1d             	mov    BYTE PTR [rsi+0x1d],al
   180001c33:	c6 46 22 0b          	mov    BYTE PTR [rsi+0x22],0xb
   180001c37:	c7 46 1e f3 41 0f 10 	mov    DWORD PTR [rsi+0x1e],0x100f41f3
   180001c3e:	66 c7 46 23 49 bb    	mov    WORD PTR [rsi+0x23],0xbb49
   180001c44:	88 5e 25             	mov    BYTE PTR [rsi+0x25],bl
   180001c47:	88 7e 26             	mov    BYTE PTR [rsi+0x26],bh
   180001c4a:	89 d8                	mov    eax,ebx
   180001c4c:	c1 e8 10             	shr    eax,0x10
   180001c4f:	88 46 27             	mov    BYTE PTR [rsi+0x27],al
   180001c52:	89 d8                	mov    eax,ebx
   180001c54:	c1 e8 18             	shr    eax,0x18
   180001c57:	88 46 28             	mov    BYTE PTR [rsi+0x28],al
   180001c5a:	48 89 d8             	mov    rax,rbx
   180001c5d:	48 c1 e8 20          	shr    rax,0x20
   180001c61:	88 46 29             	mov    BYTE PTR [rsi+0x29],al
   180001c64:	48 89 d8             	mov    rax,rbx
   180001c67:	48 c1 e8 28          	shr    rax,0x28
   180001c6b:	88 46 2a             	mov    BYTE PTR [rsi+0x2a],al
   180001c6e:	48 89 d8             	mov    rax,rbx
   180001c71:	48 c1 e8 30          	shr    rax,0x30
   180001c75:	88 46 2b             	mov    BYTE PTR [rsi+0x2b],al
   180001c78:	48 c1 eb 38          	shr    rbx,0x38
   180001c7c:	88 5e 2c             	mov    BYTE PTR [rsi+0x2c],bl
   180001c7f:	66 c7 46 2d 41 ff    	mov    WORD PTR [rsi+0x2d],0xff41
   180001c85:	c6 46 2f e3          	mov    BYTE PTR [rsi+0x2f],0xe3
   180001c89:	48 8b 05 b8 93 00 00 	mov    rax,QWORD PTR [rip+0x93b8]        # 0x18000b048
   180001c90:	48 8d 0d 73 6a 00 00 	lea    rcx,[rip+0x6a73]        # 0x18000870a
   180001c97:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180001c9a:	eb 02                	jmp    0x180001c9e
   180001c9c:	31 f6                	xor    esi,esi
   180001c9e:	48 8b 05 a3 93 00 00 	mov    rax,QWORD PTR [rip+0x93a3]        # 0x18000b048
   180001ca5:	4c 8b 40 58          	mov    r8,QWORD PTR [rax+0x58]
   180001ca9:	4d 85 c0             	test   r8,r8
   180001cac:	0f 84 86 03 00 00    	je     0x180002038
   180001cb2:	b9 50 cf 3b 00       	mov    ecx,0x3bcf50
   180001cb7:	48 03 0d 92 93 00 00 	add    rcx,QWORD PTR [rip+0x9392]        # 0x18000b050
   180001cbe:	ba e0 00 00 00       	mov    edx,0xe0
   180001cc3:	41 ff d0             	call   r8
   180001cc6:	48 89 c7             	mov    rdi,rax
   180001cc9:	48 8b 05 78 93 00 00 	mov    rax,QWORD PTR [rip+0x9378]        # 0x18000b048
   180001cd0:	48 85 ff             	test   rdi,rdi
   180001cd3:	0f 84 5f 03 00 00    	je     0x180002038
   180001cd9:	48 b9 a8 00 00 00 48 	movabs rcx,0x244c8948000000a8
   180001ce0:	89 4c 24 
   180001ce3:	48 89 4f 03          	mov    QWORD PTR [rdi+0x3],rcx
   180001ce7:	c7 07 48 81 ec a8    	mov    DWORD PTR [rdi],0xa8ec8148
   180001ced:	c6 47 0b 30          	mov    BYTE PTR [rdi+0xb],0x30
   180001cf1:	c7 47 0c 48 89 54 24 	mov    DWORD PTR [rdi+0xc],0x24548948
   180001cf8:	c6 47 10 38          	mov    BYTE PTR [rdi+0x10],0x38
   180001cfc:	c7 47 11 4c 89 44 24 	mov    DWORD PTR [rdi+0x11],0x2444894c
   180001d03:	c6 47 15 40          	mov    BYTE PTR [rdi+0x15],0x40
   180001d07:	c7 47 16 4c 89 4c 24 	mov    DWORD PTR [rdi+0x16],0x244c894c
   180001d0e:	c6 47 1a 48          	mov    BYTE PTR [rdi+0x1a],0x48
   180001d12:	c7 47 1b 4c 89 54 24 	mov    DWORD PTR [rdi+0x1b],0x2454894c
   180001d19:	c6 47 1f 50          	mov    BYTE PTR [rdi+0x1f],0x50
   180001d1d:	c7 47 20 4c 89 5c 24 	mov    DWORD PTR [rdi+0x20],0x245c894c
   180001d24:	c6 47 24 58          	mov    BYTE PTR [rdi+0x24],0x58
   180001d28:	c6 47 29 60          	mov    BYTE PTR [rdi+0x29],0x60
   180001d2c:	c7 47 25 0f 29 5c 24 	mov    DWORD PTR [rdi+0x25],0x245c290f
   180001d33:	c6 47 2e 70          	mov    BYTE PTR [rdi+0x2e],0x70
   180001d37:	c7 47 2a 0f 29 64 24 	mov    DWORD PTR [rdi+0x2a],0x2464290f
   180001d3e:	48 b9 0f 28 ac 24 80 	movabs rcx,0x8024ac280f
   180001d45:	00 00 00 
   180001d48:	48 8d 91 00 01 00 00 	lea    rdx,[rcx+0x100]
   180001d4f:	48 89 57 2f          	mov    QWORD PTR [rdi+0x2f],rdx
   180001d53:	48 ba 48 8b 84 24 d0 	movabs rdx,0xd024848b48
   180001d5a:	00 00 00 
   180001d5d:	48 89 57 37          	mov    QWORD PTR [rdi+0x37],rdx
   180001d61:	c7 47 3f 48 89 44 24 	mov    DWORD PTR [rdi+0x3f],0x24448948
   180001d68:	c6 47 43 20          	mov    BYTE PTR [rdi+0x43],0x20
   180001d6c:	48 ba 48 8b 84 24 d8 	movabs rdx,0xd824848b48
   180001d73:	00 00 00 
   180001d76:	48 89 57 44          	mov    QWORD PTR [rdi+0x44],rdx
   180001d7a:	c7 47 4c 48 89 44 24 	mov    DWORD PTR [rdi+0x4c],0x24448948
   180001d81:	c6 47 50 28          	mov    BYTE PTR [rdi+0x50],0x28
   180001d85:	66 c7 47 51 48 b8    	mov    WORD PTR [rdi+0x51],0xb848
   180001d8b:	48 8d 15 8e 21 00 00 	lea    rdx,[rip+0x218e]        # 0x180003f20
   180001d92:	88 57 53             	mov    BYTE PTR [rdi+0x53],dl
   180001d95:	88 77 54             	mov    BYTE PTR [rdi+0x54],dh
   180001d98:	41 89 d0             	mov    r8d,edx
   180001d9b:	41 c1 e8 10          	shr    r8d,0x10
   180001d9f:	44 88 47 55          	mov    BYTE PTR [rdi+0x55],r8b
   180001da3:	41 89 d0             	mov    r8d,edx
   180001da6:	41 c1 e8 18          	shr    r8d,0x18
   180001daa:	44 88 47 56          	mov    BYTE PTR [rdi+0x56],r8b
   180001dae:	49 89 d0             	mov    r8,rdx
   180001db1:	49 c1 e8 20          	shr    r8,0x20
   180001db5:	44 88 47 57          	mov    BYTE PTR [rdi+0x57],r8b
   180001db9:	49 89 d0             	mov    r8,rdx
   180001dbc:	49 c1 e8 28          	shr    r8,0x28
   180001dc0:	44 88 47 58          	mov    BYTE PTR [rdi+0x58],r8b
   180001dc4:	49 89 d0             	mov    r8,rdx
   180001dc7:	49 c1 e8 30          	shr    r8,0x30
   180001dcb:	44 88 47 59          	mov    BYTE PTR [rdi+0x59],r8b
   180001dcf:	48 c1 ea 38          	shr    rdx,0x38
   180001dd3:	88 57 5a             	mov    BYTE PTR [rdi+0x5a],dl
   180001dd6:	66 c7 47 5b ff d0    	mov    WORD PTR [rdi+0x5b],0xd0ff
   180001ddc:	c6 47 61 60          	mov    BYTE PTR [rdi+0x61],0x60
   180001de0:	c7 47 5d 0f 28 5c 24 	mov    DWORD PTR [rdi+0x5d],0x245c280f
   180001de7:	c6 47 66 70          	mov    BYTE PTR [rdi+0x66],0x70
   180001deb:	c7 47 62 0f 28 64 24 	mov    DWORD PTR [rdi+0x62],0x2464280f
   180001df2:	48 89 4f 67          	mov    QWORD PTR [rdi+0x67],rcx
   180001df6:	c6 47 73 30          	mov    BYTE PTR [rdi+0x73],0x30
   180001dfa:	c7 47 6f 48 8b 4c 24 	mov    DWORD PTR [rdi+0x6f],0x244c8b48
   180001e01:	c6 47 78 38          	mov    BYTE PTR [rdi+0x78],0x38
   180001e05:	c7 47 74 48 8b 54 24 	mov    DWORD PTR [rdi+0x74],0x24548b48
   180001e0c:	c6 47 7d 40          	mov    BYTE PTR [rdi+0x7d],0x40
   180001e10:	c7 47 79 4c 8b 44 24 	mov    DWORD PTR [rdi+0x79],0x24448b4c
   180001e17:	c6 87 82 00 00 00 48 	mov    BYTE PTR [rdi+0x82],0x48
   180001e1e:	c7 47 7e 4c 8b 4c 24 	mov    DWORD PTR [rdi+0x7e],0x244c8b4c
   180001e25:	c6 87 87 00 00 00 50 	mov    BYTE PTR [rdi+0x87],0x50
   180001e2c:	c7 87 83 00 00 00 4c 	mov    DWORD PTR [rdi+0x83],0x24548b4c
   180001e33:	8b 54 24 
   180001e36:	c6 87 8c 00 00 00 58 	mov    BYTE PTR [rdi+0x8c],0x58
   180001e3d:	c7 87 88 00 00 00 4c 	mov    DWORD PTR [rdi+0x88],0x245c8b4c
   180001e44:	8b 5c 24 
   180001e47:	48 b9 48 81 c4 a8 00 	movabs rcx,0xc3000000a8c48148
   180001e4e:	00 00 c3 
   180001e51:	48 89 8f 8d 00 00 00 	mov    QWORD PTR [rdi+0x8d],rcx
   180001e58:	48 8d 0d 8d 7f 00 00 	lea    rcx,[rip+0x7f8d]        # 0x180009dec
   180001e5f:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180001e62:	48 8b 05 df 91 00 00 	mov    rax,QWORD PTR [rip+0x91df]        # 0x18000b048
   180001e69:	48 85 f6             	test   rsi,rsi
   180001e6c:	0f 84 c6 01 00 00    	je     0x180002038
   180001e72:	48 c7 44 24 38 00 00 	mov    QWORD PTR [rsp+0x38],0x0
   180001e79:	00 00 
   180001e7b:	b9 50 cf 3b 00       	mov    ecx,0x3bcf50
   180001e80:	48 03 0d c9 91 00 00 	add    rcx,QWORD PTR [rip+0x91c9]        # 0x18000b050
   180001e87:	48 8d 15 a4 7a 00 00 	lea    rdx,[rip+0x7aa4]        # 0x180009932
   180001e8e:	48 89 54 24 28       	mov    QWORD PTR [rsp+0x28],rdx
   180001e93:	48 c7 44 24 20 15 00 	mov    QWORD PTR [rsp+0x20],0x15
   180001e9a:	00 00 
   180001e9c:	4c 8d 0d dd 63 00 00 	lea    r9,[rip+0x63dd]        # 0x180008280
   180001ea3:	4c 8d 44 24 38       	lea    r8,[rsp+0x38]
   180001ea8:	48 89 fa             	mov    rdx,rdi
   180001eab:	ff 50 50             	call   QWORD PTR [rax+0x50]
   180001eae:	85 c0                	test   eax,eax
   180001eb0:	0f 84 8c 01 00 00    	je     0x180002042
   180001eb6:	48 89 35 a3 93 00 00 	mov    QWORD PTR [rip+0x93a3],rsi        # 0x18000b260
   180001ebd:	c6 05 98 93 00 00 01 	mov    BYTE PTR [rip+0x9398],0x1        # 0x18000b25c
   180001ec4:	48 8b 05 7d 91 00 00 	mov    rax,QWORD PTR [rip+0x917d]        # 0x18000b048
   180001ecb:	48 8d 0d 6c 68 00 00 	lea    rcx,[rip+0x686c]        # 0x18000873e
   180001ed2:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180001ed5:	e8 f6 0f 00 00       	call   0x180002ed0
   180001eda:	4c 8b 15 67 91 00 00 	mov    r10,QWORD PTR [rip+0x9167]        # 0x18000b048
   180001ee1:	85 c0                	test   eax,eax
   180001ee3:	0f 84 6c 01 00 00    	je     0x180002055
   180001ee9:	b9 70 90 44 00       	mov    ecx,0x449070
   180001eee:	48 03 0d 5b 91 00 00 	add    rcx,QWORD PTR [rip+0x915b]        # 0x18000b050
   180001ef5:	48 8d 05 62 70 00 00 	lea    rax,[rip+0x7062]        # 0x180008f5e
   180001efc:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
   180001f01:	48 c7 44 24 20 14 00 	mov    QWORD PTR [rsp+0x20],0x14
   180001f08:	00 00 
   180001f0a:	48 8d 15 bf 12 00 00 	lea    rdx,[rip+0x12bf]        # 0x1800031d0
   180001f11:	4c 8d 05 48 92 00 00 	lea    r8,[rip+0x9248]        # 0x18000b160
   180001f18:	4c 8d 0d 11 61 00 00 	lea    r9,[rip+0x6111]        # 0x180008030
   180001f1f:	41 ff 52 50          	call   QWORD PTR [r10+0x50]
   180001f23:	89 c6                	mov    esi,eax
   180001f25:	85 c0                	test   eax,eax
   180001f27:	0f 84 38 01 00 00    	je     0x180002065
   180001f2d:	48 8b 05 14 91 00 00 	mov    rax,QWORD PTR [rip+0x9114]        # 0x18000b048
   180001f34:	b9 20 de 01 00       	mov    ecx,0x1de20
   180001f39:	48 03 0d 10 91 00 00 	add    rcx,QWORD PTR [rip+0x9110]        # 0x18000b050
   180001f40:	48 8d 15 ed 6f 00 00 	lea    rdx,[rip+0x6fed]        # 0x180008f34
   180001f47:	48 89 54 24 28       	mov    QWORD PTR [rsp+0x28],rdx
   180001f4c:	48 c7 44 24 20 0e 00 	mov    QWORD PTR [rsp+0x20],0xe
   180001f53:	00 00 
   180001f55:	48 8d 15 d4 16 00 00 	lea    rdx,[rip+0x16d4]        # 0x180003630
   180001f5c:	4c 8d 05 05 92 00 00 	lea    r8,[rip+0x9205]        # 0x18000b168
   180001f63:	4c 8d 0d da 60 00 00 	lea    r9,[rip+0x60da]        # 0x180008044
   180001f6a:	ff 50 50             	call   QWORD PTR [rax+0x50]
   180001f6d:	85 c0                	test   eax,eax
   180001f6f:	0f 84 f4 00 00 00    	je     0x180002069
   180001f75:	48 8b 05 cc 90 00 00 	mov    rax,QWORD PTR [rip+0x90cc]        # 0x18000b048
   180001f7c:	b9 10 61 29 00       	mov    ecx,0x296110
   180001f81:	48 03 0d c8 90 00 00 	add    rcx,QWORD PTR [rip+0x90c8]        # 0x18000b050
   180001f88:	48 8d 15 f5 6f 00 00 	lea    rdx,[rip+0x6ff5]        # 0x180008f84
   180001f8f:	48 89 54 24 28       	mov    QWORD PTR [rsp+0x28],rdx
   180001f94:	48 c7 44 24 20 10 00 	mov    QWORD PTR [rsp+0x20],0x10
   180001f9b:	00 00 
   180001f9d:	48 8d 15 7c 18 00 00 	lea    rdx,[rip+0x187c]        # 0x180003820
   180001fa4:	4c 8d 05 c5 91 00 00 	lea    r8,[rip+0x91c5]        # 0x18000b170
   180001fab:	4c 8d 0d ae 60 00 00 	lea    r9,[rip+0x60ae]        # 0x180008060
   180001fb2:	ff 50 50             	call   QWORD PTR [rax+0x50]
   180001fb5:	85 c0                	test   eax,eax
   180001fb7:	0f 84 b3 00 00 00    	je     0x180002070
   180001fbd:	48 8b 05 84 90 00 00 	mov    rax,QWORD PTR [rip+0x9084]        # 0x18000b048
   180001fc4:	b9 d0 30 21 00       	mov    ecx,0x2130d0
   180001fc9:	48 03 0d 80 90 00 00 	add    rcx,QWORD PTR [rip+0x9080]        # 0x18000b050
   180001fd0:	48 8d 15 39 6f 00 00 	lea    rdx,[rip+0x6f39]        # 0x180008f10
   180001fd7:	48 89 54 24 28       	mov    QWORD PTR [rsp+0x28],rdx
   180001fdc:	48 c7 44 24 20 15 00 	mov    QWORD PTR [rsp+0x20],0x15
   180001fe3:	00 00 
   180001fe5:	48 8d 15 b4 1b 00 00 	lea    rdx,[rip+0x1bb4]        # 0x180003ba0
   180001fec:	4c 8d 05 85 91 00 00 	lea    r8,[rip+0x9185]        # 0x18000b178
   180001ff3:	4c 8d 0d 76 60 00 00 	lea    r9,[rip+0x6076]        # 0x180008070
   180001ffa:	ff 50 50             	call   QWORD PTR [rax+0x50]
   180001ffd:	85 c0                	test   eax,eax
   180001fff:	74 76                	je     0x180002077
   180002001:	48 8b 05 40 90 00 00 	mov    rax,QWORD PTR [rip+0x9040]        # 0x18000b048
   180002008:	48 8d 0d 49 7c 00 00 	lea    rcx,[rip+0x7c49]        # 0x180009c58
   18000200f:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180002012:	31 c0                	xor    eax,eax
   180002014:	e9 27 fa ff ff       	jmp    0x180001a40
   180002019:	48 8b 05 28 90 00 00 	mov    rax,QWORD PTR [rip+0x9028]        # 0x18000b048
   180002020:	48 8d 0d c4 70 00 00 	lea    rcx,[rip+0x70c4]        # 0x1800090eb
   180002027:	e9 0c fa ff ff       	jmp    0x180001a38
   18000202c:	48 8d 0d 83 75 00 00 	lea    rcx,[rip+0x7583]        # 0x1800095b6
   180002033:	ff 52 38             	call   QWORD PTR [rdx+0x38]
   180002036:	eb 0a                	jmp    0x180002042
   180002038:	48 8d 0d fb 71 00 00 	lea    rcx,[rip+0x71fb]        # 0x18000923a
   18000203f:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180002042:	48 8b 05 ff 8f 00 00 	mov    rax,QWORD PTR [rip+0x8fff]        # 0x18000b048
   180002049:	48 8d 0d c9 7a 00 00 	lea    rcx,[rip+0x7ac9]        # 0x180009b19
   180002050:	e9 e3 f9 ff ff       	jmp    0x180001a38
   180002055:	48 8d 0d f0 70 00 00 	lea    rcx,[rip+0x70f0]        # 0x18000914c
   18000205c:	41 ff 52 38          	call   QWORD PTR [r10+0x38]
   180002060:	e9 d6 f9 ff ff       	jmp    0x180001a3b
   180002065:	31 d2                	xor    edx,edx
   180002067:	eb 13                	jmp    0x18000207c
   180002069:	ba 01 00 00 00       	mov    edx,0x1
   18000206e:	eb 0c                	jmp    0x18000207c
   180002070:	ba 02 00 00 00       	mov    edx,0x2
   180002075:	eb 05                	jmp    0x18000207c
   180002077:	ba 03 00 00 00       	mov    edx,0x3
   18000207c:	31 ff                	xor    edi,edi
   18000207e:	85 f6                	test   esi,esi
   180002080:	40 0f 94 c7          	sete   dil
   180002084:	48 8b 05 bd 8f 00 00 	mov    rax,QWORD PTR [rip+0x8fbd]        # 0x18000b048
   18000208b:	48 8d 0d dc 76 00 00 	lea    rcx,[rip+0x76dc]        # 0x18000976e
   180002092:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180002095:	89 f8                	mov    eax,edi
   180002097:	e9 a4 f9 ff ff       	jmp    0x180001a40
   18000209c:	cc                   	int3
   18000209d:	cc                   	int3
   18000209e:	cc                   	int3
   18000209f:	cc                   	int3
   1800020a0:	48 83 ec 28          	sub    rsp,0x28
   1800020a4:	48 8b 0d 9d 8f 00 00 	mov    rcx,QWORD PTR [rip+0x8f9d]        # 0x18000b048
   1800020ab:	31 c0                	xor    eax,eax
   1800020ad:	48 85 c9             	test   rcx,rcx
   1800020b0:	0f 84 b0 01 00 00    	je     0x180002266
   1800020b6:	4c 8b 49 40          	mov    r9,QWORD PTR [rcx+0x40]
   1800020ba:	4d 85 c9             	test   r9,r9
   1800020bd:	0f 84 a3 01 00 00    	je     0x180002266
   1800020c3:	48 8b 49 08          	mov    rcx,QWORD PTR [rcx+0x8]
   1800020c7:	48 8d 15 eb 5f 00 00 	lea    rdx,[rip+0x5feb]        # 0x1800080b9
   1800020ce:	4c 8d 05 bb 5f 00 00 	lea    r8,[rip+0x5fbb]        # 0x180008090
   1800020d5:	41 ff d1             	call   r9
   1800020d8:	48 85 c0             	test   rax,rax
   1800020db:	74 0a                	je     0x1800020e7
   1800020dd:	48 8b 00             	mov    rax,QWORD PTR [rax]
   1800020e0:	48 89 05 19 91 00 00 	mov    QWORD PTR [rip+0x9119],rax        # 0x18000b200
   1800020e7:	48 8b 05 5a 8f 00 00 	mov    rax,QWORD PTR [rip+0x8f5a]        # 0x18000b048
   1800020ee:	48 8b 48 08          	mov    rcx,QWORD PTR [rax+0x8]
   1800020f2:	48 8d 15 c0 5f 00 00 	lea    rdx,[rip+0x5fc0]        # 0x1800080b9
   1800020f9:	4c 8d 05 d0 5f 00 00 	lea    r8,[rip+0x5fd0]        # 0x1800080d0
   180002100:	ff 50 40             	call   QWORD PTR [rax+0x40]
   180002103:	48 85 c0             	test   rax,rax
   180002106:	74 0a                	je     0x180002112
   180002108:	48 8b 00             	mov    rax,QWORD PTR [rax]
   18000210b:	48 89 05 f6 90 00 00 	mov    QWORD PTR [rip+0x90f6],rax        # 0x18000b208
   180002112:	48 8b 05 2f 8f 00 00 	mov    rax,QWORD PTR [rip+0x8f2f]        # 0x18000b048
   180002119:	48 8b 48 08          	mov    rcx,QWORD PTR [rax+0x8]
   18000211d:	48 8d 15 95 5f 00 00 	lea    rdx,[rip+0x5f95]        # 0x1800080b9
   180002124:	4c 8d 05 f5 5f 00 00 	lea    r8,[rip+0x5ff5]        # 0x180008120
   18000212b:	ff 50 40             	call   QWORD PTR [rax+0x40]
   18000212e:	48 85 c0             	test   rax,rax
   180002131:	74 0a                	je     0x18000213d
   180002133:	48 8b 00             	mov    rax,QWORD PTR [rax]
   180002136:	48 89 05 d3 90 00 00 	mov    QWORD PTR [rip+0x90d3],rax        # 0x18000b210
   18000213d:	48 8b 05 04 8f 00 00 	mov    rax,QWORD PTR [rip+0x8f04]        # 0x18000b048
   180002144:	48 8b 48 08          	mov    rcx,QWORD PTR [rax+0x8]
   180002148:	48 8d 15 6a 5f 00 00 	lea    rdx,[rip+0x5f6a]        # 0x1800080b9
   18000214f:	4c 8d 05 0a 60 00 00 	lea    r8,[rip+0x600a]        # 0x180008160
   180002156:	ff 50 40             	call   QWORD PTR [rax+0x40]
   180002159:	48 85 c0             	test   rax,rax
   18000215c:	74 0a                	je     0x180002168
   18000215e:	48 8b 00             	mov    rax,QWORD PTR [rax]
   180002161:	48 89 05 b0 90 00 00 	mov    QWORD PTR [rip+0x90b0],rax        # 0x18000b218
   180002168:	48 8b 05 d9 8e 00 00 	mov    rax,QWORD PTR [rip+0x8ed9]        # 0x18000b048
   18000216f:	48 8b 48 08          	mov    rcx,QWORD PTR [rax+0x8]
   180002173:	48 8d 15 3f 5f 00 00 	lea    rdx,[rip+0x5f3f]        # 0x1800080b9
   18000217a:	4c 8d 05 0f 60 00 00 	lea    r8,[rip+0x600f]        # 0x180008190
   180002181:	ff 50 40             	call   QWORD PTR [rax+0x40]
   180002184:	48 85 c0             	test   rax,rax
   180002187:	74 0a                	je     0x180002193
   180002189:	48 8b 00             	mov    rax,QWORD PTR [rax]
   18000218c:	48 89 05 8d 90 00 00 	mov    QWORD PTR [rip+0x908d],rax        # 0x18000b220
   180002193:	48 8b 05 ae 8e 00 00 	mov    rax,QWORD PTR [rip+0x8eae]        # 0x18000b048
   18000219a:	48 8b 48 08          	mov    rcx,QWORD PTR [rax+0x8]
   18000219e:	48 8d 15 14 5f 00 00 	lea    rdx,[rip+0x5f14]        # 0x1800080b9
   1800021a5:	4c 8d 05 24 60 00 00 	lea    r8,[rip+0x6024]        # 0x1800081d0
   1800021ac:	ff 50 40             	call   QWORD PTR [rax+0x40]
   1800021af:	48 85 c0             	test   rax,rax
   1800021b2:	74 0a                	je     0x1800021be
   1800021b4:	48 8b 00             	mov    rax,QWORD PTR [rax]
   1800021b7:	48 89 05 6a 90 00 00 	mov    QWORD PTR [rip+0x906a],rax        # 0x18000b228
   1800021be:	48 8b 05 83 8e 00 00 	mov    rax,QWORD PTR [rip+0x8e83]        # 0x18000b048
   1800021c5:	48 8b 48 08          	mov    rcx,QWORD PTR [rax+0x8]
   1800021c9:	48 8d 15 e9 5e 00 00 	lea    rdx,[rip+0x5ee9]        # 0x1800080b9
   1800021d0:	4c 8d 05 39 60 00 00 	lea    r8,[rip+0x6039]        # 0x180008210
   1800021d7:	ff 50 40             	call   QWORD PTR [rax+0x40]
   1800021da:	48 85 c0             	test   rax,rax
   1800021dd:	74 0c                	je     0x1800021eb
   1800021df:	48 8b 00             	mov    rax,QWORD PTR [rax]
   1800021e2:	48 89 05 47 90 00 00 	mov    QWORD PTR [rip+0x9047],rax        # 0x18000b230
   1800021e9:	eb 07                	jmp    0x1800021f2
   1800021eb:	48 8b 05 3e 90 00 00 	mov    rax,QWORD PTR [rip+0x903e]        # 0x18000b230
   1800021f2:	f3 0f 7e 05 0e 90 00 	movq   xmm0,QWORD PTR [rip+0x900e]        # 0x18000b208
   1800021f9:	00 
   1800021fa:	f3 0f 7e 0d fe 8f 00 	movq   xmm1,QWORD PTR [rip+0x8ffe]        # 0x18000b200
   180002201:	00 
   180002202:	66 0f 6c c8          	punpcklqdq xmm1,xmm0
   180002206:	f3 0f 7e 05 0a 90 00 	movq   xmm0,QWORD PTR [rip+0x900a]        # 0x18000b218
   18000220d:	00 
   18000220e:	f3 0f 7e 15 fa 8f 00 	movq   xmm2,QWORD PTR [rip+0x8ffa]        # 0x18000b210
   180002215:	00 
   180002216:	66 0f 6c d0          	punpcklqdq xmm2,xmm0
   18000221a:	48 83 3d fe 8f 00 00 	cmp    QWORD PTR [rip+0x8ffe],0x0        # 0x18000b220
   180002221:	00 
   180002222:	0f 95 c1             	setne  cl
   180002225:	48 83 3d fb 8f 00 00 	cmp    QWORD PTR [rip+0x8ffb],0x0        # 0x18000b228
   18000222c:	00 
   18000222d:	0f 95 c2             	setne  dl
   180002230:	48 85 c0             	test   rax,rax
   180002233:	0f 95 c0             	setne  al
   180002236:	66 0f ef c0          	pxor   xmm0,xmm0
   18000223a:	66 0f 76 d0          	pcmpeqd xmm2,xmm0
   18000223e:	66 0f 76 c8          	pcmpeqd xmm1,xmm0
   180002242:	66 0f 6f c1          	movdqa xmm0,xmm1
   180002246:	0f c6 c2 dd          	shufps xmm0,xmm2,0xdd
   18000224a:	0f c6 ca 88          	shufps xmm1,xmm2,0x88
   18000224e:	0f 54 c8             	andps  xmm1,xmm0
   180002251:	44 0f 50 c1          	movmskps r8d,xmm1
   180002255:	45 85 c0             	test   r8d,r8d
   180002258:	41 0f 94 c0          	sete   r8b
   18000225c:	20 ca                	and    dl,cl
   18000225e:	44 20 c2             	and    dl,r8b
   180002261:	20 c2                	and    dl,al
   180002263:	0f b6 c2             	movzx  eax,dl
   180002266:	48 83 c4 28          	add    rsp,0x28
   18000226a:	c3                   	ret
   18000226b:	cc                   	int3
   18000226c:	cc                   	int3
   18000226d:	cc                   	int3
   18000226e:	cc                   	int3
   18000226f:	cc                   	int3
   180002270:	56                   	push   rsi
   180002271:	57                   	push   rdi
   180002272:	48 83 ec 28          	sub    rsp,0x28
   180002276:	48 8b 0d cb 8d 00 00 	mov    rcx,QWORD PTR [rip+0x8dcb]        # 0x18000b048
   18000227d:	48 85 c9             	test   rcx,rcx
   180002280:	0f 95 c0             	setne  al
   180002283:	48 8b 3d c6 8d 00 00 	mov    rdi,QWORD PTR [rip+0x8dc6]        # 0x18000b050
   18000228a:	48 85 ff             	test   rdi,rdi
   18000228d:	0f 95 c2             	setne  dl
   180002290:	20 c2                	and    dl,al
   180002292:	31 c0                	xor    eax,eax
   180002294:	80 fa 01             	cmp    dl,0x1
   180002297:	0f 85 1a 01 00 00    	jne    0x1800023b7
   18000229d:	48 81 79 18 65 cf 3b 	cmp    QWORD PTR [rcx+0x18],0x3bcf65
   1800022a4:	00 
   1800022a5:	0f 82 0c 01 00 00    	jb     0x1800023b7
   1800022ab:	48 8d b7 50 cf 3b 00 	lea    rsi,[rdi+0x3bcf50]
   1800022b2:	4c 8b 41 60          	mov    r8,QWORD PTR [rcx+0x60]
   1800022b6:	4d 85 c0             	test   r8,r8
   1800022b9:	74 17                	je     0x1800022d2
   1800022bb:	ba 15 00 00 00       	mov    edx,0x15
   1800022c0:	48 89 f1             	mov    rcx,rsi
   1800022c3:	41 ff d0             	call   r8
   1800022c6:	89 c1                	mov    ecx,eax
   1800022c8:	31 c0                	xor    eax,eax
   1800022ca:	85 c9                	test   ecx,ecx
   1800022cc:	0f 84 e5 00 00 00    	je     0x1800023b7
   1800022d2:	80 3e 0f             	cmp    BYTE PTR [rsi],0xf
   1800022d5:	0f 85 dc 00 00 00    	jne    0x1800023b7
   1800022db:	80 bf 51 cf 3b 00 b6 	cmp    BYTE PTR [rdi+0x3bcf51],0xb6
   1800022e2:	0f 85 cf 00 00 00    	jne    0x1800023b7
   1800022e8:	80 bf 52 cf 3b 00 44 	cmp    BYTE PTR [rdi+0x3bcf52],0x44
   1800022ef:	0f 85 c2 00 00 00    	jne    0x1800023b7
   1800022f5:	80 bf 53 cf 3b 00 24 	cmp    BYTE PTR [rdi+0x3bcf53],0x24
   1800022fc:	0f 85 b5 00 00 00    	jne    0x1800023b7
   180002302:	80 bf 54 cf 3b 00 28 	cmp    BYTE PTR [rdi+0x3bcf54],0x28
   180002309:	0f 85 a8 00 00 00    	jne    0x1800023b7
   18000230f:	80 bf 55 cf 3b 00 f3 	cmp    BYTE PTR [rdi+0x3bcf55],0xf3
   180002316:	0f 85 9b 00 00 00    	jne    0x1800023b7
   18000231c:	80 bf 56 cf 3b 00 0f 	cmp    BYTE PTR [rdi+0x3bcf56],0xf
   180002323:	0f 85 8e 00 00 00    	jne    0x1800023b7
   180002329:	80 bf 57 cf 3b 00 10 	cmp    BYTE PTR [rdi+0x3bcf57],0x10
   180002330:	0f 85 81 00 00 00    	jne    0x1800023b7
   180002336:	80 bf 58 cf 3b 00 15 	cmp    BYTE PTR [rdi+0x3bcf58],0x15
   18000233d:	75 78                	jne    0x1800023b7
   18000233f:	80 bf 59 cf 3b 00 5f 	cmp    BYTE PTR [rdi+0x3bcf59],0x5f
   180002346:	75 6f                	jne    0x1800023b7
   180002348:	80 bf 5a cf 3b 00 dc 	cmp    BYTE PTR [rdi+0x3bcf5a],0xdc
   18000234f:	75 66                	jne    0x1800023b7
   180002351:	80 bf 5b cf 3b 00 54 	cmp    BYTE PTR [rdi+0x3bcf5b],0x54
   180002358:	75 5d                	jne    0x1800023b7
   18000235a:	80 bf 5c cf 3b 00 00 	cmp    BYTE PTR [rdi+0x3bcf5c],0x0
   180002361:	75 52                	jne    0x1800023b5
   180002363:	80 bf 5d cf 3b 00 f3 	cmp    BYTE PTR [rdi+0x3bcf5d],0xf3
   18000236a:	75 49                	jne    0x1800023b5
   18000236c:	80 bf 5e cf 3b 00 0f 	cmp    BYTE PTR [rdi+0x3bcf5e],0xf
   180002373:	75 40                	jne    0x1800023b5
   180002375:	80 bf 5f cf 3b 00 10 	cmp    BYTE PTR [rdi+0x3bcf5f],0x10
   18000237c:	75 37                	jne    0x1800023b5
   18000237e:	80 bf 60 cf 3b 00 0d 	cmp    BYTE PTR [rdi+0x3bcf60],0xd
   180002385:	75 2e                	jne    0x1800023b5
   180002387:	80 bf 61 cf 3b 00 f3 	cmp    BYTE PTR [rdi+0x3bcf61],0xf3
   18000238e:	75 25                	jne    0x1800023b5
   180002390:	80 bf 62 cf 3b 00 cf 	cmp    BYTE PTR [rdi+0x3bcf62],0xcf
   180002397:	75 1c                	jne    0x1800023b5
   180002399:	80 bf 63 cf 3b 00 54 	cmp    BYTE PTR [rdi+0x3bcf63],0x54
   1800023a0:	b8 00 00 00 00       	mov    eax,0x0
   1800023a5:	75 10                	jne    0x1800023b7
   1800023a7:	31 c0                	xor    eax,eax
   1800023a9:	80 bf 64 cf 3b 00 00 	cmp    BYTE PTR [rdi+0x3bcf64],0x0
   1800023b0:	0f 94 c0             	sete   al
   1800023b3:	eb 02                	jmp    0x1800023b7
   1800023b5:	31 c0                	xor    eax,eax
   1800023b7:	48 83 c4 28          	add    rsp,0x28
   1800023bb:	5f                   	pop    rdi
   1800023bc:	5e                   	pop    rsi
   1800023bd:	c3                   	ret
   1800023be:	cc                   	int3
   1800023bf:	cc                   	int3
   1800023c0:	56                   	push   rsi
   1800023c1:	57                   	push   rdi
   1800023c2:	48 83 ec 28          	sub    rsp,0x28
   1800023c6:	48 8b 0d 7b 8c 00 00 	mov    rcx,QWORD PTR [rip+0x8c7b]        # 0x18000b048
   1800023cd:	48 85 c9             	test   rcx,rcx
   1800023d0:	0f 95 c0             	setne  al
   1800023d3:	48 8b 3d 76 8c 00 00 	mov    rdi,QWORD PTR [rip+0x8c76]        # 0x18000b050
   1800023da:	48 85 ff             	test   rdi,rdi
   1800023dd:	0f 95 c2             	setne  dl
   1800023e0:	20 c2                	and    dl,al
   1800023e2:	31 c0                	xor    eax,eax
   1800023e4:	80 fa 01             	cmp    dl,0x1
   1800023e7:	0f 85 cb 0a 00 00    	jne    0x180002eb8
   1800023ed:	48 81 79 18 44 a8 2a 	cmp    QWORD PTR [rcx+0x18],0x2aa844
   1800023f4:	00 
   1800023f5:	0f 82 bd 0a 00 00    	jb     0x180002eb8
   1800023fb:	48 8d b7 30 a8 2a 00 	lea    rsi,[rdi+0x2aa830]
   180002402:	4c 8b 41 60          	mov    r8,QWORD PTR [rcx+0x60]
   180002406:	4d 85 c0             	test   r8,r8
   180002409:	74 17                	je     0x180002422
   18000240b:	ba 14 00 00 00       	mov    edx,0x14
   180002410:	48 89 f1             	mov    rcx,rsi
   180002413:	41 ff d0             	call   r8
   180002416:	89 c1                	mov    ecx,eax
   180002418:	31 c0                	xor    eax,eax
   18000241a:	85 c9                	test   ecx,ecx
   18000241c:	0f 84 96 0a 00 00    	je     0x180002eb8
   180002422:	80 3e 40             	cmp    BYTE PTR [rsi],0x40
   180002425:	0f 85 8d 0a 00 00    	jne    0x180002eb8
   18000242b:	80 bf 31 a8 2a 00 55 	cmp    BYTE PTR [rdi+0x2aa831],0x55
   180002432:	0f 85 80 0a 00 00    	jne    0x180002eb8
   180002438:	80 bf 32 a8 2a 00 57 	cmp    BYTE PTR [rdi+0x2aa832],0x57
   18000243f:	0f 85 73 0a 00 00    	jne    0x180002eb8
   180002445:	80 bf 33 a8 2a 00 41 	cmp    BYTE PTR [rdi+0x2aa833],0x41
   18000244c:	0f 85 66 0a 00 00    	jne    0x180002eb8
   180002452:	80 bf 34 a8 2a 00 56 	cmp    BYTE PTR [rdi+0x2aa834],0x56
   180002459:	0f 85 59 0a 00 00    	jne    0x180002eb8
   18000245f:	80 bf 35 a8 2a 00 48 	cmp    BYTE PTR [rdi+0x2aa835],0x48
   180002466:	0f 85 4c 0a 00 00    	jne    0x180002eb8
   18000246c:	80 bf 36 a8 2a 00 8b 	cmp    BYTE PTR [rdi+0x2aa836],0x8b
   180002473:	0f 85 3f 0a 00 00    	jne    0x180002eb8
   180002479:	80 bf 37 a8 2a 00 ec 	cmp    BYTE PTR [rdi+0x2aa837],0xec
   180002480:	0f 85 32 0a 00 00    	jne    0x180002eb8
   180002486:	80 bf 38 a8 2a 00 48 	cmp    BYTE PTR [rdi+0x2aa838],0x48
   18000248d:	0f 85 25 0a 00 00    	jne    0x180002eb8
   180002493:	80 bf 39 a8 2a 00 83 	cmp    BYTE PTR [rdi+0x2aa839],0x83
   18000249a:	0f 85 18 0a 00 00    	jne    0x180002eb8
   1800024a0:	80 bf 3a a8 2a 00 ec 	cmp    BYTE PTR [rdi+0x2aa83a],0xec
   1800024a7:	0f 85 0b 0a 00 00    	jne    0x180002eb8
   1800024ad:	80 bf 3b a8 2a 00 40 	cmp    BYTE PTR [rdi+0x2aa83b],0x40
   1800024b4:	0f 85 fe 09 00 00    	jne    0x180002eb8
   1800024ba:	80 bf 3c a8 2a 00 48 	cmp    BYTE PTR [rdi+0x2aa83c],0x48
   1800024c1:	0f 85 ef 09 00 00    	jne    0x180002eb6
   1800024c7:	80 bf 3d a8 2a 00 c7 	cmp    BYTE PTR [rdi+0x2aa83d],0xc7
   1800024ce:	0f 85 e2 09 00 00    	jne    0x180002eb6
   1800024d4:	80 bf 3e a8 2a 00 45 	cmp    BYTE PTR [rdi+0x2aa83e],0x45
   1800024db:	0f 85 d5 09 00 00    	jne    0x180002eb6
   1800024e1:	80 bf 3f a8 2a 00 e0 	cmp    BYTE PTR [rdi+0x2aa83f],0xe0
   1800024e8:	0f 85 c8 09 00 00    	jne    0x180002eb6
   1800024ee:	80 bf 40 a8 2a 00 fe 	cmp    BYTE PTR [rdi+0x2aa840],0xfe
   1800024f5:	0f 85 bb 09 00 00    	jne    0x180002eb6
   1800024fb:	80 bf 41 a8 2a 00 ff 	cmp    BYTE PTR [rdi+0x2aa841],0xff
   180002502:	0f 85 ae 09 00 00    	jne    0x180002eb6
   180002508:	80 bf 42 a8 2a 00 ff 	cmp    BYTE PTR [rdi+0x2aa842],0xff
   18000250f:	0f 85 a1 09 00 00    	jne    0x180002eb6
   180002515:	80 bf 43 a8 2a 00 ff 	cmp    BYTE PTR [rdi+0x2aa843],0xff
   18000251c:	0f 85 94 09 00 00    	jne    0x180002eb6
   180002522:	48 8b 05 1f 8b 00 00 	mov    rax,QWORD PTR [rip+0x8b1f]        # 0x18000b048
   180002529:	48 85 c0             	test   rax,rax
   18000252c:	0f 95 c1             	setne  cl
   18000252f:	48 8b 3d 1a 8b 00 00 	mov    rdi,QWORD PTR [rip+0x8b1a]        # 0x18000b050
   180002536:	48 85 ff             	test   rdi,rdi
   180002539:	0f 95 c2             	setne  dl
   18000253c:	20 ca                	and    dl,cl
   18000253e:	80 fa 01             	cmp    dl,0x1
   180002541:	0f 85 6f 09 00 00    	jne    0x180002eb6
   180002547:	48 81 78 18 a4 ed 3b 	cmp    QWORD PTR [rax+0x18],0x3beda4
   18000254e:	00 
   18000254f:	0f 82 61 09 00 00    	jb     0x180002eb6
   180002555:	48 8d b7 90 ed 3b 00 	lea    rsi,[rdi+0x3bed90]
   18000255c:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   180002560:	48 85 c0             	test   rax,rax
   180002563:	74 12                	je     0x180002577
   180002565:	ba 14 00 00 00       	mov    edx,0x14
   18000256a:	48 89 f1             	mov    rcx,rsi
   18000256d:	ff d0                	call   rax
   18000256f:	85 c0                	test   eax,eax
   180002571:	0f 84 3f 09 00 00    	je     0x180002eb6
   180002577:	80 3e 40             	cmp    BYTE PTR [rsi],0x40
   18000257a:	0f 85 36 09 00 00    	jne    0x180002eb6
   180002580:	80 bf 91 ed 3b 00 55 	cmp    BYTE PTR [rdi+0x3bed91],0x55
   180002587:	0f 85 29 09 00 00    	jne    0x180002eb6
   18000258d:	80 bf 92 ed 3b 00 56 	cmp    BYTE PTR [rdi+0x3bed92],0x56
   180002594:	0f 85 1c 09 00 00    	jne    0x180002eb6
   18000259a:	80 bf 93 ed 3b 00 57 	cmp    BYTE PTR [rdi+0x3bed93],0x57
   1800025a1:	0f 85 0f 09 00 00    	jne    0x180002eb6
   1800025a7:	80 bf 94 ed 3b 00 41 	cmp    BYTE PTR [rdi+0x3bed94],0x41
   1800025ae:	0f 85 02 09 00 00    	jne    0x180002eb6
   1800025b4:	80 bf 95 ed 3b 00 54 	cmp    BYTE PTR [rdi+0x3bed95],0x54
   1800025bb:	0f 85 f5 08 00 00    	jne    0x180002eb6
   1800025c1:	80 bf 96 ed 3b 00 41 	cmp    BYTE PTR [rdi+0x3bed96],0x41
   1800025c8:	0f 85 e8 08 00 00    	jne    0x180002eb6
   1800025ce:	80 bf 97 ed 3b 00 55 	cmp    BYTE PTR [rdi+0x3bed97],0x55
   1800025d5:	0f 85 db 08 00 00    	jne    0x180002eb6
   1800025db:	80 bf 98 ed 3b 00 41 	cmp    BYTE PTR [rdi+0x3bed98],0x41
   1800025e2:	0f 85 ce 08 00 00    	jne    0x180002eb6
   1800025e8:	80 bf 99 ed 3b 00 56 	cmp    BYTE PTR [rdi+0x3bed99],0x56
   1800025ef:	0f 85 c1 08 00 00    	jne    0x180002eb6
   1800025f5:	80 bf 9a ed 3b 00 41 	cmp    BYTE PTR [rdi+0x3bed9a],0x41
   1800025fc:	0f 85 b4 08 00 00    	jne    0x180002eb6
   180002602:	80 bf 9b ed 3b 00 57 	cmp    BYTE PTR [rdi+0x3bed9b],0x57
   180002609:	0f 85 a7 08 00 00    	jne    0x180002eb6
   18000260f:	80 bf 9c ed 3b 00 48 	cmp    BYTE PTR [rdi+0x3bed9c],0x48
   180002616:	0f 85 9a 08 00 00    	jne    0x180002eb6
   18000261c:	80 bf 9d ed 3b 00 8d 	cmp    BYTE PTR [rdi+0x3bed9d],0x8d
   180002623:	0f 85 8d 08 00 00    	jne    0x180002eb6
   180002629:	80 bf 9e ed 3b 00 ac 	cmp    BYTE PTR [rdi+0x3bed9e],0xac
   180002630:	0f 85 80 08 00 00    	jne    0x180002eb6
   180002636:	80 bf 9f ed 3b 00 24 	cmp    BYTE PTR [rdi+0x3bed9f],0x24
   18000263d:	0f 85 73 08 00 00    	jne    0x180002eb6
   180002643:	80 bf a0 ed 3b 00 00 	cmp    BYTE PTR [rdi+0x3beda0],0x0
   18000264a:	0f 85 66 08 00 00    	jne    0x180002eb6
   180002650:	80 bf a1 ed 3b 00 de 	cmp    BYTE PTR [rdi+0x3beda1],0xde
   180002657:	0f 85 59 08 00 00    	jne    0x180002eb6
   18000265d:	80 bf a2 ed 3b 00 ff 	cmp    BYTE PTR [rdi+0x3beda2],0xff
   180002664:	0f 85 4c 08 00 00    	jne    0x180002eb6
   18000266a:	80 bf a3 ed 3b 00 ff 	cmp    BYTE PTR [rdi+0x3beda3],0xff
   180002671:	0f 85 3f 08 00 00    	jne    0x180002eb6
   180002677:	48 8b 05 ca 89 00 00 	mov    rax,QWORD PTR [rip+0x89ca]        # 0x18000b048
   18000267e:	48 85 c0             	test   rax,rax
   180002681:	0f 95 c1             	setne  cl
   180002684:	48 8b 3d c5 89 00 00 	mov    rdi,QWORD PTR [rip+0x89c5]        # 0x18000b050
   18000268b:	48 85 ff             	test   rdi,rdi
   18000268e:	0f 95 c2             	setne  dl
   180002691:	20 ca                	and    dl,cl
   180002693:	80 fa 01             	cmp    dl,0x1
   180002696:	0f 85 1a 08 00 00    	jne    0x180002eb6
   18000269c:	48 81 78 18 50 40 4c 	cmp    QWORD PTR [rax+0x18],0x4c4050
   1800026a3:	00 
   1800026a4:	0f 82 0c 08 00 00    	jb     0x180002eb6
   1800026aa:	48 8d b7 40 40 4c 00 	lea    rsi,[rdi+0x4c4040]
   1800026b1:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   1800026b5:	48 85 c0             	test   rax,rax
   1800026b8:	74 12                	je     0x1800026cc
   1800026ba:	ba 10 00 00 00       	mov    edx,0x10
   1800026bf:	48 89 f1             	mov    rcx,rsi
   1800026c2:	ff d0                	call   rax
   1800026c4:	85 c0                	test   eax,eax
   1800026c6:	0f 84 ea 07 00 00    	je     0x180002eb6
   1800026cc:	80 3e 48             	cmp    BYTE PTR [rsi],0x48
   1800026cf:	0f 85 e1 07 00 00    	jne    0x180002eb6
   1800026d5:	80 bf 41 40 4c 00 89 	cmp    BYTE PTR [rdi+0x4c4041],0x89
   1800026dc:	0f 85 d4 07 00 00    	jne    0x180002eb6
   1800026e2:	80 bf 42 40 4c 00 5c 	cmp    BYTE PTR [rdi+0x4c4042],0x5c
   1800026e9:	0f 85 c7 07 00 00    	jne    0x180002eb6
   1800026ef:	80 bf 43 40 4c 00 24 	cmp    BYTE PTR [rdi+0x4c4043],0x24
   1800026f6:	0f 85 ba 07 00 00    	jne    0x180002eb6
   1800026fc:	80 bf 44 40 4c 00 08 	cmp    BYTE PTR [rdi+0x4c4044],0x8
   180002703:	0f 85 ad 07 00 00    	jne    0x180002eb6
   180002709:	80 bf 45 40 4c 00 57 	cmp    BYTE PTR [rdi+0x4c4045],0x57
   180002710:	0f 85 a0 07 00 00    	jne    0x180002eb6
   180002716:	80 bf 46 40 4c 00 48 	cmp    BYTE PTR [rdi+0x4c4046],0x48
   18000271d:	0f 85 93 07 00 00    	jne    0x180002eb6
   180002723:	80 bf 47 40 4c 00 83 	cmp    BYTE PTR [rdi+0x4c4047],0x83
   18000272a:	0f 85 86 07 00 00    	jne    0x180002eb6
   180002730:	80 bf 48 40 4c 00 ec 	cmp    BYTE PTR [rdi+0x4c4048],0xec
   180002737:	0f 85 79 07 00 00    	jne    0x180002eb6
   18000273d:	80 bf 49 40 4c 00 20 	cmp    BYTE PTR [rdi+0x4c4049],0x20
   180002744:	0f 85 6c 07 00 00    	jne    0x180002eb6
   18000274a:	80 bf 4a 40 4c 00 45 	cmp    BYTE PTR [rdi+0x4c404a],0x45
   180002751:	0f 85 5f 07 00 00    	jne    0x180002eb6
   180002757:	80 bf 4b 40 4c 00 33 	cmp    BYTE PTR [rdi+0x4c404b],0x33
   18000275e:	0f 85 52 07 00 00    	jne    0x180002eb6
   180002764:	80 bf 4c 40 4c 00 c9 	cmp    BYTE PTR [rdi+0x4c404c],0xc9
   18000276b:	0f 85 45 07 00 00    	jne    0x180002eb6
   180002771:	80 bf 4d 40 4c 00 48 	cmp    BYTE PTR [rdi+0x4c404d],0x48
   180002778:	0f 85 38 07 00 00    	jne    0x180002eb6
   18000277e:	80 bf 4e 40 4c 00 8b 	cmp    BYTE PTR [rdi+0x4c404e],0x8b
   180002785:	0f 85 2b 07 00 00    	jne    0x180002eb6
   18000278b:	80 bf 4f 40 4c 00 d9 	cmp    BYTE PTR [rdi+0x4c404f],0xd9
   180002792:	0f 85 1e 07 00 00    	jne    0x180002eb6
   180002798:	48 8b 05 a9 88 00 00 	mov    rax,QWORD PTR [rip+0x88a9]        # 0x18000b048
   18000279f:	48 85 c0             	test   rax,rax
   1800027a2:	0f 95 c1             	setne  cl
   1800027a5:	48 8b 3d a4 88 00 00 	mov    rdi,QWORD PTR [rip+0x88a4]        # 0x18000b050
   1800027ac:	48 85 ff             	test   rdi,rdi
   1800027af:	0f 95 c2             	setne  dl
   1800027b2:	20 ca                	and    dl,cl
   1800027b4:	80 fa 01             	cmp    dl,0x1
   1800027b7:	0f 85 f9 06 00 00    	jne    0x180002eb6
   1800027bd:	48 81 78 18 70 a7 3c 	cmp    QWORD PTR [rax+0x18],0x3ca770
   1800027c4:	00 
   1800027c5:	0f 82 eb 06 00 00    	jb     0x180002eb6
   1800027cb:	48 8d b7 60 a7 3c 00 	lea    rsi,[rdi+0x3ca760]
   1800027d2:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   1800027d6:	48 85 c0             	test   rax,rax
   1800027d9:	74 12                	je     0x1800027ed
   1800027db:	ba 10 00 00 00       	mov    edx,0x10
   1800027e0:	48 89 f1             	mov    rcx,rsi
   1800027e3:	ff d0                	call   rax
   1800027e5:	85 c0                	test   eax,eax
   1800027e7:	0f 84 c9 06 00 00    	je     0x180002eb6
   1800027ed:	80 3e 48             	cmp    BYTE PTR [rsi],0x48
   1800027f0:	0f 85 c0 06 00 00    	jne    0x180002eb6
   1800027f6:	80 bf 61 a7 3c 00 85 	cmp    BYTE PTR [rdi+0x3ca761],0x85
   1800027fd:	0f 85 b3 06 00 00    	jne    0x180002eb6
   180002803:	80 bf 62 a7 3c 00 d2 	cmp    BYTE PTR [rdi+0x3ca762],0xd2
   18000280a:	0f 85 a6 06 00 00    	jne    0x180002eb6
   180002810:	80 bf 63 a7 3c 00 0f 	cmp    BYTE PTR [rdi+0x3ca763],0xf
   180002817:	0f 85 99 06 00 00    	jne    0x180002eb6
   18000281d:	80 bf 64 a7 3c 00 84 	cmp    BYTE PTR [rdi+0x3ca764],0x84
   180002824:	0f 85 8c 06 00 00    	jne    0x180002eb6
   18000282a:	80 bf 65 a7 3c 00 14 	cmp    BYTE PTR [rdi+0x3ca765],0x14
   180002831:	0f 85 7f 06 00 00    	jne    0x180002eb6
   180002837:	80 bf 66 a7 3c 00 09 	cmp    BYTE PTR [rdi+0x3ca766],0x9
   18000283e:	0f 85 72 06 00 00    	jne    0x180002eb6
   180002844:	80 bf 67 a7 3c 00 00 	cmp    BYTE PTR [rdi+0x3ca767],0x0
   18000284b:	0f 85 65 06 00 00    	jne    0x180002eb6
   180002851:	80 bf 68 a7 3c 00 00 	cmp    BYTE PTR [rdi+0x3ca768],0x0
   180002858:	0f 85 58 06 00 00    	jne    0x180002eb6
   18000285e:	80 bf 69 a7 3c 00 48 	cmp    BYTE PTR [rdi+0x3ca769],0x48
   180002865:	0f 85 4b 06 00 00    	jne    0x180002eb6
   18000286b:	80 bf 6a a7 3c 00 63 	cmp    BYTE PTR [rdi+0x3ca76a],0x63
   180002872:	0f 85 3e 06 00 00    	jne    0x180002eb6
   180002878:	80 bf 6b a7 3c 00 82 	cmp    BYTE PTR [rdi+0x3ca76b],0x82
   18000287f:	0f 85 31 06 00 00    	jne    0x180002eb6
   180002885:	80 bf 6c a7 3c 00 2c 	cmp    BYTE PTR [rdi+0x3ca76c],0x2c
   18000288c:	0f 85 24 06 00 00    	jne    0x180002eb6
   180002892:	80 bf 6d a7 3c 00 01 	cmp    BYTE PTR [rdi+0x3ca76d],0x1
   180002899:	0f 85 17 06 00 00    	jne    0x180002eb6
   18000289f:	80 bf 6e a7 3c 00 00 	cmp    BYTE PTR [rdi+0x3ca76e],0x0
   1800028a6:	0f 85 0a 06 00 00    	jne    0x180002eb6
   1800028ac:	80 bf 6f a7 3c 00 00 	cmp    BYTE PTR [rdi+0x3ca76f],0x0
   1800028b3:	0f 85 fd 05 00 00    	jne    0x180002eb6
   1800028b9:	48 8b 05 88 87 00 00 	mov    rax,QWORD PTR [rip+0x8788]        # 0x18000b048
   1800028c0:	48 85 c0             	test   rax,rax
   1800028c3:	0f 95 c1             	setne  cl
   1800028c6:	48 8b 3d 83 87 00 00 	mov    rdi,QWORD PTR [rip+0x8783]        # 0x18000b050
   1800028cd:	48 85 ff             	test   rdi,rdi
   1800028d0:	0f 95 c2             	setne  dl
   1800028d3:	20 ca                	and    dl,cl
   1800028d5:	80 fa 01             	cmp    dl,0x1
   1800028d8:	0f 85 d8 05 00 00    	jne    0x180002eb6
   1800028de:	48 81 78 18 6f 71 4c 	cmp    QWORD PTR [rax+0x18],0x4c716f
   1800028e5:	00 
   1800028e6:	0f 82 ca 05 00 00    	jb     0x180002eb6
   1800028ec:	48 8d b7 60 71 4c 00 	lea    rsi,[rdi+0x4c7160]
   1800028f3:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   1800028f7:	48 85 c0             	test   rax,rax
   1800028fa:	74 12                	je     0x18000290e
   1800028fc:	ba 0f 00 00 00       	mov    edx,0xf
   180002901:	48 89 f1             	mov    rcx,rsi
   180002904:	ff d0                	call   rax
   180002906:	85 c0                	test   eax,eax
   180002908:	0f 84 a8 05 00 00    	je     0x180002eb6
   18000290e:	80 3e 48             	cmp    BYTE PTR [rsi],0x48
   180002911:	0f 85 9f 05 00 00    	jne    0x180002eb6
   180002917:	80 bf 61 71 4c 00 89 	cmp    BYTE PTR [rdi+0x4c7161],0x89
   18000291e:	0f 85 92 05 00 00    	jne    0x180002eb6
   180002924:	80 bf 62 71 4c 00 5c 	cmp    BYTE PTR [rdi+0x4c7162],0x5c
   18000292b:	0f 85 85 05 00 00    	jne    0x180002eb6
   180002931:	80 bf 63 71 4c 00 24 	cmp    BYTE PTR [rdi+0x4c7163],0x24
   180002938:	0f 85 78 05 00 00    	jne    0x180002eb6
   18000293e:	80 bf 64 71 4c 00 18 	cmp    BYTE PTR [rdi+0x4c7164],0x18
   180002945:	0f 85 6b 05 00 00    	jne    0x180002eb6
   18000294b:	80 bf 65 71 4c 00 55 	cmp    BYTE PTR [rdi+0x4c7165],0x55
   180002952:	0f 85 5e 05 00 00    	jne    0x180002eb6
   180002958:	80 bf 66 71 4c 00 56 	cmp    BYTE PTR [rdi+0x4c7166],0x56
   18000295f:	0f 85 51 05 00 00    	jne    0x180002eb6
   180002965:	80 bf 67 71 4c 00 57 	cmp    BYTE PTR [rdi+0x4c7167],0x57
   18000296c:	0f 85 44 05 00 00    	jne    0x180002eb6
   180002972:	80 bf 68 71 4c 00 48 	cmp    BYTE PTR [rdi+0x4c7168],0x48
   180002979:	0f 85 37 05 00 00    	jne    0x180002eb6
   18000297f:	80 bf 69 71 4c 00 83 	cmp    BYTE PTR [rdi+0x4c7169],0x83
   180002986:	0f 85 2a 05 00 00    	jne    0x180002eb6
   18000298c:	80 bf 6a 71 4c 00 ec 	cmp    BYTE PTR [rdi+0x4c716a],0xec
   180002993:	0f 85 1d 05 00 00    	jne    0x180002eb6
   180002999:	80 bf 6b 71 4c 00 40 	cmp    BYTE PTR [rdi+0x4c716b],0x40
   1800029a0:	0f 85 10 05 00 00    	jne    0x180002eb6
   1800029a6:	80 bf 6c 71 4c 00 48 	cmp    BYTE PTR [rdi+0x4c716c],0x48
   1800029ad:	0f 85 03 05 00 00    	jne    0x180002eb6
   1800029b3:	80 bf 6d 71 4c 00 8b 	cmp    BYTE PTR [rdi+0x4c716d],0x8b
   1800029ba:	0f 85 f6 04 00 00    	jne    0x180002eb6
   1800029c0:	80 bf 6e 71 4c 00 f1 	cmp    BYTE PTR [rdi+0x4c716e],0xf1
   1800029c7:	0f 85 e9 04 00 00    	jne    0x180002eb6
   1800029cd:	48 8b 05 74 86 00 00 	mov    rax,QWORD PTR [rip+0x8674]        # 0x18000b048
   1800029d4:	48 85 c0             	test   rax,rax
   1800029d7:	0f 95 c1             	setne  cl
   1800029da:	48 8b 3d 6f 86 00 00 	mov    rdi,QWORD PTR [rip+0x866f]        # 0x18000b050
   1800029e1:	48 85 ff             	test   rdi,rdi
   1800029e4:	0f 95 c2             	setne  dl
   1800029e7:	20 ca                	and    dl,cl
   1800029e9:	80 fa 01             	cmp    dl,0x1
   1800029ec:	0f 85 c4 04 00 00    	jne    0x180002eb6
   1800029f2:	48 81 78 18 72 c2 54 	cmp    QWORD PTR [rax+0x18],0x54c272
   1800029f9:	00 
   1800029fa:	0f 82 b6 04 00 00    	jb     0x180002eb6
   180002a00:	48 8d b7 60 c2 54 00 	lea    rsi,[rdi+0x54c260]
   180002a07:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   180002a0b:	48 85 c0             	test   rax,rax
   180002a0e:	74 12                	je     0x180002a22
   180002a10:	ba 12 00 00 00       	mov    edx,0x12
   180002a15:	48 89 f1             	mov    rcx,rsi
   180002a18:	ff d0                	call   rax
   180002a1a:	85 c0                	test   eax,eax
   180002a1c:	0f 84 94 04 00 00    	je     0x180002eb6
   180002a22:	80 3e 48             	cmp    BYTE PTR [rsi],0x48
   180002a25:	0f 85 8b 04 00 00    	jne    0x180002eb6
   180002a2b:	80 bf 61 c2 54 00 89 	cmp    BYTE PTR [rdi+0x54c261],0x89
   180002a32:	0f 85 7e 04 00 00    	jne    0x180002eb6
   180002a38:	80 bf 62 c2 54 00 4c 	cmp    BYTE PTR [rdi+0x54c262],0x4c
   180002a3f:	0f 85 71 04 00 00    	jne    0x180002eb6
   180002a45:	80 bf 63 c2 54 00 24 	cmp    BYTE PTR [rdi+0x54c263],0x24
   180002a4c:	0f 85 64 04 00 00    	jne    0x180002eb6
   180002a52:	80 bf 64 c2 54 00 08 	cmp    BYTE PTR [rdi+0x54c264],0x8
   180002a59:	0f 85 57 04 00 00    	jne    0x180002eb6
   180002a5f:	80 bf 65 c2 54 00 55 	cmp    BYTE PTR [rdi+0x54c265],0x55
   180002a66:	0f 85 4a 04 00 00    	jne    0x180002eb6
   180002a6c:	80 bf 66 c2 54 00 56 	cmp    BYTE PTR [rdi+0x54c266],0x56
   180002a73:	0f 85 3d 04 00 00    	jne    0x180002eb6
   180002a79:	80 bf 67 c2 54 00 41 	cmp    BYTE PTR [rdi+0x54c267],0x41
   180002a80:	0f 85 30 04 00 00    	jne    0x180002eb6
   180002a86:	80 bf 68 c2 54 00 54 	cmp    BYTE PTR [rdi+0x54c268],0x54
   180002a8d:	0f 85 23 04 00 00    	jne    0x180002eb6
   180002a93:	80 bf 69 c2 54 00 41 	cmp    BYTE PTR [rdi+0x54c269],0x41
   180002a9a:	0f 85 16 04 00 00    	jne    0x180002eb6
   180002aa0:	80 bf 6a c2 54 00 55 	cmp    BYTE PTR [rdi+0x54c26a],0x55
   180002aa7:	0f 85 09 04 00 00    	jne    0x180002eb6
   180002aad:	80 bf 6b c2 54 00 41 	cmp    BYTE PTR [rdi+0x54c26b],0x41
   180002ab4:	0f 85 fc 03 00 00    	jne    0x180002eb6
   180002aba:	80 bf 6c c2 54 00 57 	cmp    BYTE PTR [rdi+0x54c26c],0x57
   180002ac1:	0f 85 ef 03 00 00    	jne    0x180002eb6
   180002ac7:	80 bf 6d c2 54 00 48 	cmp    BYTE PTR [rdi+0x54c26d],0x48
   180002ace:	0f 85 e2 03 00 00    	jne    0x180002eb6
   180002ad4:	80 bf 6e c2 54 00 8d 	cmp    BYTE PTR [rdi+0x54c26e],0x8d
   180002adb:	0f 85 d5 03 00 00    	jne    0x180002eb6
   180002ae1:	80 bf 6f c2 54 00 6c 	cmp    BYTE PTR [rdi+0x54c26f],0x6c
   180002ae8:	0f 85 c8 03 00 00    	jne    0x180002eb6
   180002aee:	80 bf 70 c2 54 00 24 	cmp    BYTE PTR [rdi+0x54c270],0x24
   180002af5:	0f 85 bb 03 00 00    	jne    0x180002eb6
   180002afb:	80 bf 71 c2 54 00 c9 	cmp    BYTE PTR [rdi+0x54c271],0xc9
   180002b02:	0f 85 ae 03 00 00    	jne    0x180002eb6
   180002b08:	48 8b 05 39 85 00 00 	mov    rax,QWORD PTR [rip+0x8539]        # 0x18000b048
   180002b0f:	48 85 c0             	test   rax,rax
   180002b12:	0f 95 c1             	setne  cl
   180002b15:	48 8b 3d 34 85 00 00 	mov    rdi,QWORD PTR [rip+0x8534]        # 0x18000b050
   180002b1c:	48 85 ff             	test   rdi,rdi
   180002b1f:	0f 95 c2             	setne  dl
   180002b22:	20 ca                	and    dl,cl
   180002b24:	80 fa 01             	cmp    dl,0x1
   180002b27:	0f 85 89 03 00 00    	jne    0x180002eb6
   180002b2d:	48 81 78 18 51 6c 52 	cmp    QWORD PTR [rax+0x18],0x526c51
   180002b34:	00 
   180002b35:	0f 82 7b 03 00 00    	jb     0x180002eb6
   180002b3b:	48 8d b7 40 6c 52 00 	lea    rsi,[rdi+0x526c40]
   180002b42:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   180002b46:	48 85 c0             	test   rax,rax
   180002b49:	74 12                	je     0x180002b5d
   180002b4b:	ba 11 00 00 00       	mov    edx,0x11
   180002b50:	48 89 f1             	mov    rcx,rsi
   180002b53:	ff d0                	call   rax
   180002b55:	85 c0                	test   eax,eax
   180002b57:	0f 84 59 03 00 00    	je     0x180002eb6
   180002b5d:	80 3e 48             	cmp    BYTE PTR [rsi],0x48
   180002b60:	0f 85 50 03 00 00    	jne    0x180002eb6
   180002b66:	80 bf 41 6c 52 00 8b 	cmp    BYTE PTR [rdi+0x526c41],0x8b
   180002b6d:	0f 85 43 03 00 00    	jne    0x180002eb6
   180002b73:	80 bf 42 6c 52 00 c4 	cmp    BYTE PTR [rdi+0x526c42],0xc4
   180002b7a:	0f 85 36 03 00 00    	jne    0x180002eb6
   180002b80:	80 bf 43 6c 52 00 48 	cmp    BYTE PTR [rdi+0x526c43],0x48
   180002b87:	0f 85 29 03 00 00    	jne    0x180002eb6
   180002b8d:	80 bf 44 6c 52 00 89 	cmp    BYTE PTR [rdi+0x526c44],0x89
   180002b94:	0f 85 1c 03 00 00    	jne    0x180002eb6
   180002b9a:	80 bf 45 6c 52 00 58 	cmp    BYTE PTR [rdi+0x526c45],0x58
   180002ba1:	0f 85 0f 03 00 00    	jne    0x180002eb6
   180002ba7:	80 bf 46 6c 52 00 20 	cmp    BYTE PTR [rdi+0x526c46],0x20
   180002bae:	0f 85 02 03 00 00    	jne    0x180002eb6
   180002bb4:	80 bf 47 6c 52 00 48 	cmp    BYTE PTR [rdi+0x526c47],0x48
   180002bbb:	0f 85 f5 02 00 00    	jne    0x180002eb6
   180002bc1:	80 bf 48 6c 52 00 89 	cmp    BYTE PTR [rdi+0x526c48],0x89
   180002bc8:	0f 85 e8 02 00 00    	jne    0x180002eb6
   180002bce:	80 bf 49 6c 52 00 50 	cmp    BYTE PTR [rdi+0x526c49],0x50
   180002bd5:	0f 85 db 02 00 00    	jne    0x180002eb6
   180002bdb:	80 bf 4a 6c 52 00 10 	cmp    BYTE PTR [rdi+0x526c4a],0x10
   180002be2:	0f 85 ce 02 00 00    	jne    0x180002eb6
   180002be8:	80 bf 4b 6c 52 00 55 	cmp    BYTE PTR [rdi+0x526c4b],0x55
   180002bef:	0f 85 c1 02 00 00    	jne    0x180002eb6
   180002bf5:	80 bf 4c 6c 52 00 57 	cmp    BYTE PTR [rdi+0x526c4c],0x57
   180002bfc:	0f 85 b4 02 00 00    	jne    0x180002eb6
   180002c02:	80 bf 4d 6c 52 00 41 	cmp    BYTE PTR [rdi+0x526c4d],0x41
   180002c09:	0f 85 a7 02 00 00    	jne    0x180002eb6
   180002c0f:	80 bf 4e 6c 52 00 55 	cmp    BYTE PTR [rdi+0x526c4e],0x55
   180002c16:	0f 85 9a 02 00 00    	jne    0x180002eb6
   180002c1c:	80 bf 4f 6c 52 00 41 	cmp    BYTE PTR [rdi+0x526c4f],0x41
   180002c23:	0f 85 8d 02 00 00    	jne    0x180002eb6
   180002c29:	80 bf 50 6c 52 00 56 	cmp    BYTE PTR [rdi+0x526c50],0x56
   180002c30:	0f 85 80 02 00 00    	jne    0x180002eb6
   180002c36:	48 8b 05 0b 84 00 00 	mov    rax,QWORD PTR [rip+0x840b]        # 0x18000b048
   180002c3d:	48 85 c0             	test   rax,rax
   180002c40:	0f 95 c1             	setne  cl
   180002c43:	48 8b 3d 06 84 00 00 	mov    rdi,QWORD PTR [rip+0x8406]        # 0x18000b050
   180002c4a:	48 85 ff             	test   rdi,rdi
   180002c4d:	0f 95 c2             	setne  dl
   180002c50:	20 ca                	and    dl,cl
   180002c52:	80 fa 01             	cmp    dl,0x1
   180002c55:	0f 85 5b 02 00 00    	jne    0x180002eb6
   180002c5b:	48 81 78 18 34 7d 52 	cmp    QWORD PTR [rax+0x18],0x527d34
   180002c62:	00 
   180002c63:	0f 82 4d 02 00 00    	jb     0x180002eb6
   180002c69:	48 8d b7 20 7d 52 00 	lea    rsi,[rdi+0x527d20]
   180002c70:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   180002c74:	48 85 c0             	test   rax,rax
   180002c77:	74 12                	je     0x180002c8b
   180002c79:	ba 14 00 00 00       	mov    edx,0x14
   180002c7e:	48 89 f1             	mov    rcx,rsi
   180002c81:	ff d0                	call   rax
   180002c83:	85 c0                	test   eax,eax
   180002c85:	0f 84 2b 02 00 00    	je     0x180002eb6
   180002c8b:	80 3e 44             	cmp    BYTE PTR [rsi],0x44
   180002c8e:	0f 85 22 02 00 00    	jne    0x180002eb6
   180002c94:	80 bf 21 7d 52 00 89 	cmp    BYTE PTR [rdi+0x527d21],0x89
   180002c9b:	0f 85 15 02 00 00    	jne    0x180002eb6
   180002ca1:	80 bf 22 7d 52 00 4c 	cmp    BYTE PTR [rdi+0x527d22],0x4c
   180002ca8:	0f 85 08 02 00 00    	jne    0x180002eb6
   180002cae:	80 bf 23 7d 52 00 24 	cmp    BYTE PTR [rdi+0x527d23],0x24
   180002cb5:	0f 85 fb 01 00 00    	jne    0x180002eb6
   180002cbb:	80 bf 24 7d 52 00 20 	cmp    BYTE PTR [rdi+0x527d24],0x20
   180002cc2:	0f 85 ee 01 00 00    	jne    0x180002eb6
   180002cc8:	80 bf 25 7d 52 00 4c 	cmp    BYTE PTR [rdi+0x527d25],0x4c
   180002ccf:	0f 85 e1 01 00 00    	jne    0x180002eb6
   180002cd5:	80 bf 26 7d 52 00 89 	cmp    BYTE PTR [rdi+0x527d26],0x89
   180002cdc:	0f 85 d4 01 00 00    	jne    0x180002eb6
   180002ce2:	80 bf 27 7d 52 00 44 	cmp    BYTE PTR [rdi+0x527d27],0x44
   180002ce9:	0f 85 c7 01 00 00    	jne    0x180002eb6
   180002cef:	80 bf 28 7d 52 00 24 	cmp    BYTE PTR [rdi+0x527d28],0x24
   180002cf6:	0f 85 ba 01 00 00    	jne    0x180002eb6
   180002cfc:	80 bf 29 7d 52 00 18 	cmp    BYTE PTR [rdi+0x527d29],0x18
   180002d03:	0f 85 ad 01 00 00    	jne    0x180002eb6
   180002d09:	80 bf 2a 7d 52 00 48 	cmp    BYTE PTR [rdi+0x527d2a],0x48
   180002d10:	0f 85 a0 01 00 00    	jne    0x180002eb6
   180002d16:	80 bf 2b 7d 52 00 89 	cmp    BYTE PTR [rdi+0x527d2b],0x89
   180002d1d:	0f 85 93 01 00 00    	jne    0x180002eb6
   180002d23:	80 bf 2c 7d 52 00 54 	cmp    BYTE PTR [rdi+0x527d2c],0x54
   180002d2a:	0f 85 86 01 00 00    	jne    0x180002eb6
   180002d30:	80 bf 2d 7d 52 00 24 	cmp    BYTE PTR [rdi+0x527d2d],0x24
   180002d37:	0f 85 79 01 00 00    	jne    0x180002eb6
   180002d3d:	80 bf 2e 7d 52 00 10 	cmp    BYTE PTR [rdi+0x527d2e],0x10
   180002d44:	0f 85 6c 01 00 00    	jne    0x180002eb6
   180002d4a:	80 bf 2f 7d 52 00 48 	cmp    BYTE PTR [rdi+0x527d2f],0x48
   180002d51:	0f 85 5f 01 00 00    	jne    0x180002eb6
   180002d57:	80 bf 30 7d 52 00 89 	cmp    BYTE PTR [rdi+0x527d30],0x89
   180002d5e:	0f 85 52 01 00 00    	jne    0x180002eb6
   180002d64:	80 bf 31 7d 52 00 4c 	cmp    BYTE PTR [rdi+0x527d31],0x4c
   180002d6b:	0f 85 4e 01 00 00    	jne    0x180002ebf
   180002d71:	80 bf 32 7d 52 00 24 	cmp    BYTE PTR [rdi+0x527d32],0x24
   180002d78:	0f 85 41 01 00 00    	jne    0x180002ebf
   180002d7e:	80 bf 33 7d 52 00 08 	cmp    BYTE PTR [rdi+0x527d33],0x8
   180002d85:	0f 85 34 01 00 00    	jne    0x180002ebf
   180002d8b:	48 8b 05 b6 82 00 00 	mov    rax,QWORD PTR [rip+0x82b6]        # 0x18000b048
   180002d92:	48 85 c0             	test   rax,rax
   180002d95:	0f 95 c1             	setne  cl
   180002d98:	48 8b 3d b1 82 00 00 	mov    rdi,QWORD PTR [rip+0x82b1]        # 0x18000b050
   180002d9f:	48 85 ff             	test   rdi,rdi
   180002da2:	0f 95 c2             	setne  dl
   180002da5:	20 ca                	and    dl,cl
   180002da7:	80 fa 01             	cmp    dl,0x1
   180002daa:	0f 85 0f 01 00 00    	jne    0x180002ebf
   180002db0:	48 81 78 18 64 27 21 	cmp    QWORD PTR [rax+0x18],0x212764
   180002db7:	00 
   180002db8:	0f 82 01 01 00 00    	jb     0x180002ebf
   180002dbe:	48 8d b7 50 27 21 00 	lea    rsi,[rdi+0x212750]
   180002dc5:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   180002dc9:	48 85 c0             	test   rax,rax
   180002dcc:	74 12                	je     0x180002de0
   180002dce:	ba 14 00 00 00       	mov    edx,0x14
   180002dd3:	48 89 f1             	mov    rcx,rsi
   180002dd6:	ff d0                	call   rax
   180002dd8:	85 c0                	test   eax,eax
   180002dda:	0f 84 df 00 00 00    	je     0x180002ebf
   180002de0:	80 3e 48             	cmp    BYTE PTR [rsi],0x48
   180002de3:	0f 85 d6 00 00 00    	jne    0x180002ebf
   180002de9:	80 bf 51 27 21 00 89 	cmp    BYTE PTR [rdi+0x212751],0x89
   180002df0:	0f 85 c9 00 00 00    	jne    0x180002ebf
   180002df6:	80 bf 52 27 21 00 5c 	cmp    BYTE PTR [rdi+0x212752],0x5c
   180002dfd:	0f 85 bc 00 00 00    	jne    0x180002ebf
   180002e03:	80 bf 53 27 21 00 24 	cmp    BYTE PTR [rdi+0x212753],0x24
   180002e0a:	0f 85 af 00 00 00    	jne    0x180002ebf
   180002e10:	80 bf 54 27 21 00 08 	cmp    BYTE PTR [rdi+0x212754],0x8
   180002e17:	0f 85 a2 00 00 00    	jne    0x180002ebf
   180002e1d:	80 bf 55 27 21 00 48 	cmp    BYTE PTR [rdi+0x212755],0x48
   180002e24:	0f 85 95 00 00 00    	jne    0x180002ebf
   180002e2a:	80 bf 56 27 21 00 89 	cmp    BYTE PTR [rdi+0x212756],0x89
   180002e31:	0f 85 88 00 00 00    	jne    0x180002ebf
   180002e37:	80 bf 57 27 21 00 6c 	cmp    BYTE PTR [rdi+0x212757],0x6c
   180002e3e:	75 7f                	jne    0x180002ebf
   180002e40:	80 bf 58 27 21 00 24 	cmp    BYTE PTR [rdi+0x212758],0x24
   180002e47:	75 76                	jne    0x180002ebf
   180002e49:	80 bf 59 27 21 00 10 	cmp    BYTE PTR [rdi+0x212759],0x10
   180002e50:	75 6d                	jne    0x180002ebf
   180002e52:	80 bf 5a 27 21 00 48 	cmp    BYTE PTR [rdi+0x21275a],0x48
   180002e59:	75 64                	jne    0x180002ebf
   180002e5b:	80 bf 5b 27 21 00 89 	cmp    BYTE PTR [rdi+0x21275b],0x89
   180002e62:	75 5b                	jne    0x180002ebf
   180002e64:	80 bf 5c 27 21 00 74 	cmp    BYTE PTR [rdi+0x21275c],0x74
   180002e6b:	75 52                	jne    0x180002ebf
   180002e6d:	80 bf 5d 27 21 00 24 	cmp    BYTE PTR [rdi+0x21275d],0x24
   180002e74:	75 49                	jne    0x180002ebf
   180002e76:	80 bf 5e 27 21 00 18 	cmp    BYTE PTR [rdi+0x21275e],0x18
   180002e7d:	75 40                	jne    0x180002ebf
   180002e7f:	80 bf 5f 27 21 00 57 	cmp    BYTE PTR [rdi+0x21275f],0x57
   180002e86:	75 37                	jne    0x180002ebf
   180002e88:	80 bf 60 27 21 00 41 	cmp    BYTE PTR [rdi+0x212760],0x41
   180002e8f:	75 2e                	jne    0x180002ebf
   180002e91:	80 bf 61 27 21 00 56 	cmp    BYTE PTR [rdi+0x212761],0x56
   180002e98:	75 25                	jne    0x180002ebf
   180002e9a:	80 bf 62 27 21 00 41 	cmp    BYTE PTR [rdi+0x212762],0x41
   180002ea1:	b8 00 00 00 00       	mov    eax,0x0
   180002ea6:	75 10                	jne    0x180002eb8
   180002ea8:	31 c0                	xor    eax,eax
   180002eaa:	80 bf 63 27 21 00 57 	cmp    BYTE PTR [rdi+0x212763],0x57
   180002eb1:	0f 94 c0             	sete   al
   180002eb4:	eb 02                	jmp    0x180002eb8
   180002eb6:	31 c0                	xor    eax,eax
   180002eb8:	48 83 c4 28          	add    rsp,0x28
   180002ebc:	5f                   	pop    rdi
   180002ebd:	5e                   	pop    rsi
   180002ebe:	c3                   	ret
   180002ebf:	31 c0                	xor    eax,eax
   180002ec1:	eb f5                	jmp    0x180002eb8
   180002ec3:	cc                   	int3
   180002ec4:	cc                   	int3
   180002ec5:	cc                   	int3
   180002ec6:	cc                   	int3
   180002ec7:	cc                   	int3
   180002ec8:	cc                   	int3
   180002ec9:	cc                   	int3
   180002eca:	cc                   	int3
   180002ecb:	cc                   	int3
   180002ecc:	cc                   	int3
   180002ecd:	cc                   	int3
   180002ece:	cc                   	int3
   180002ecf:	cc                   	int3
   180002ed0:	48 83 ec 38          	sub    rsp,0x38
   180002ed4:	b8 01 00 00 00       	mov    eax,0x1
   180002ed9:	80 3d 90 83 00 00 00 	cmp    BYTE PTR [rip+0x8390],0x0        # 0x18000b270
   180002ee0:	0f 85 d6 02 00 00    	jne    0x1800031bc
   180002ee6:	31 c0                	xor    eax,eax
   180002ee8:	80 3d 85 83 00 00 00 	cmp    BYTE PTR [rip+0x8385],0x0        # 0x18000b274
   180002eef:	0f 85 c7 02 00 00    	jne    0x1800031bc
   180002ef5:	c6 05 78 83 00 00 01 	mov    BYTE PTR [rip+0x8378],0x1        # 0x18000b274
   180002efc:	e8 bf f4 ff ff       	call   0x1800023c0
   180002f01:	4c 8b 15 40 81 00 00 	mov    r10,QWORD PTR [rip+0x8140]        # 0x18000b048
   180002f08:	85 c0                	test   eax,eax
   180002f0a:	0f 84 5d 02 00 00    	je     0x18000316d
   180002f10:	b9 50 27 21 00       	mov    ecx,0x212750
   180002f15:	48 03 0d 34 81 00 00 	add    rcx,QWORD PTR [rip+0x8134]        # 0x18000b050
   180002f1c:	48 8d 05 ad 56 00 00 	lea    rax,[rip+0x56ad]        # 0x1800085d0
   180002f23:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
   180002f28:	48 c7 44 24 20 14 00 	mov    QWORD PTR [rsp+0x20],0x14
   180002f2f:	00 00 
   180002f31:	48 8d 15 a8 10 00 00 	lea    rdx,[rip+0x10a8]        # 0x180003fe0
   180002f38:	4c 8d 05 39 83 00 00 	lea    r8,[rip+0x8339]        # 0x18000b278
   180002f3f:	4c 8d 0d 0a 54 00 00 	lea    r9,[rip+0x540a]        # 0x180008350
   180002f46:	41 ff 52 50          	call   QWORD PTR [r10+0x50]
   180002f4a:	ba 00 00 00 00       	mov    edx,0x0
   180002f4f:	85 c0                	test   eax,eax
   180002f51:	0f 84 52 02 00 00    	je     0x1800031a9
   180002f57:	48 8b 05 ea 80 00 00 	mov    rax,QWORD PTR [rip+0x80ea]        # 0x18000b048
   180002f5e:	b9 90 ed 3b 00       	mov    ecx,0x3bed90
   180002f63:	48 03 0d e6 80 00 00 	add    rcx,QWORD PTR [rip+0x80e6]        # 0x18000b050
   180002f6a:	48 8d 15 17 59 00 00 	lea    rdx,[rip+0x5917]        # 0x180008888
   180002f71:	48 89 54 24 28       	mov    QWORD PTR [rsp+0x28],rdx
   180002f76:	48 c7 44 24 20 14 00 	mov    QWORD PTR [rsp+0x20],0x14
   180002f7d:	00 00 
   180002f7f:	48 8d 15 ca 11 00 00 	lea    rdx,[rip+0x11ca]        # 0x180004150
   180002f86:	4c 8d 05 f3 82 00 00 	lea    r8,[rip+0x82f3]        # 0x18000b280
   180002f8d:	4c 8d 0d 0c 53 00 00 	lea    r9,[rip+0x530c]        # 0x1800082a0
   180002f94:	ff 50 50             	call   QWORD PTR [rax+0x50]
   180002f97:	85 c0                	test   eax,eax
   180002f99:	0f 84 db 01 00 00    	je     0x18000317a
   180002f9f:	48 8b 05 a2 80 00 00 	mov    rax,QWORD PTR [rip+0x80a2]        # 0x18000b048
   180002fa6:	b9 40 40 4c 00       	mov    ecx,0x4c4040
   180002fab:	48 03 0d 9e 80 00 00 	add    rcx,QWORD PTR [rip+0x809e]        # 0x18000b050
   180002fb2:	48 8d 15 b7 6a 00 00 	lea    rdx,[rip+0x6ab7]        # 0x180009a70
   180002fb9:	48 89 54 24 28       	mov    QWORD PTR [rsp+0x28],rdx
   180002fbe:	48 c7 44 24 20 10 00 	mov    QWORD PTR [rsp+0x20],0x10
   180002fc5:	00 00 
   180002fc7:	48 8d 15 a2 14 00 00 	lea    rdx,[rip+0x14a2]        # 0x180004470
   180002fce:	4c 8d 05 b3 82 00 00 	lea    r8,[rip+0x82b3]        # 0x18000b288
   180002fd5:	4c 8d 0d e4 52 00 00 	lea    r9,[rip+0x52e4]        # 0x1800082c0
   180002fdc:	ff 50 50             	call   QWORD PTR [rax+0x50]
   180002fdf:	85 c0                	test   eax,eax
   180002fe1:	0f 84 9a 01 00 00    	je     0x180003181
   180002fe7:	48 8b 05 5a 80 00 00 	mov    rax,QWORD PTR [rip+0x805a]        # 0x18000b048
   180002fee:	b9 60 a7 3c 00       	mov    ecx,0x3ca760
   180002ff3:	48 03 0d 56 80 00 00 	add    rcx,QWORD PTR [rip+0x8056]        # 0x18000b050
   180002ffa:	48 8d 15 37 6a 00 00 	lea    rdx,[rip+0x6a37]        # 0x180009a38
   180003001:	48 89 54 24 28       	mov    QWORD PTR [rsp+0x28],rdx
   180003006:	48 c7 44 24 20 10 00 	mov    QWORD PTR [rsp+0x20],0x10
   18000300d:	00 00 
   18000300f:	48 8d 15 ea 14 00 00 	lea    rdx,[rip+0x14ea]        # 0x180004500
   180003016:	4c 8d 05 73 82 00 00 	lea    r8,[rip+0x8273]        # 0x18000b290
   18000301d:	4c 8d 0d ac 52 00 00 	lea    r9,[rip+0x52ac]        # 0x1800082d0
   180003024:	ff 50 50             	call   QWORD PTR [rax+0x50]
   180003027:	85 c0                	test   eax,eax
   180003029:	0f 84 59 01 00 00    	je     0x180003188
   18000302f:	48 8b 05 12 80 00 00 	mov    rax,QWORD PTR [rip+0x8012]        # 0x18000b048
   180003036:	b9 60 71 4c 00       	mov    ecx,0x4c7160
   18000303b:	48 03 0d 0e 80 00 00 	add    rcx,QWORD PTR [rip+0x800e]        # 0x18000b050
   180003042:	48 8d 15 bd 69 00 00 	lea    rdx,[rip+0x69bd]        # 0x180009a06
   180003049:	48 89 54 24 28       	mov    QWORD PTR [rsp+0x28],rdx
   18000304e:	48 c7 44 24 20 0f 00 	mov    QWORD PTR [rsp+0x20],0xf
   180003055:	00 00 
   180003057:	48 8d 15 32 15 00 00 	lea    rdx,[rip+0x1532]        # 0x180004590
   18000305e:	4c 8d 05 33 82 00 00 	lea    r8,[rip+0x8233]        # 0x18000b298
   180003065:	4c 8d 0d 74 52 00 00 	lea    r9,[rip+0x5274]        # 0x1800082e0
   18000306c:	ff 50 50             	call   QWORD PTR [rax+0x50]
   18000306f:	85 c0                	test   eax,eax
   180003071:	0f 84 18 01 00 00    	je     0x18000318f
   180003077:	48 8b 05 ca 7f 00 00 	mov    rax,QWORD PTR [rip+0x7fca]        # 0x18000b048
   18000307e:	b9 60 c2 54 00       	mov    ecx,0x54c260
   180003083:	48 03 0d c6 7f 00 00 	add    rcx,QWORD PTR [rip+0x7fc6]        # 0x18000b050
   18000308a:	48 8d 15 5a 58 00 00 	lea    rdx,[rip+0x585a]        # 0x1800088eb
   180003091:	48 89 54 24 28       	mov    QWORD PTR [rsp+0x28],rdx
   180003096:	48 c7 44 24 20 12 00 	mov    QWORD PTR [rsp+0x20],0x12
   18000309d:	00 00 
   18000309f:	48 8d 15 ea 15 00 00 	lea    rdx,[rip+0x15ea]        # 0x180004690
   1800030a6:	4c 8d 05 f3 81 00 00 	lea    r8,[rip+0x81f3]        # 0x18000b2a0
   1800030ad:	4c 8d 0d 3c 52 00 00 	lea    r9,[rip+0x523c]        # 0x1800082f0
   1800030b4:	ff 50 50             	call   QWORD PTR [rax+0x50]
   1800030b7:	85 c0                	test   eax,eax
   1800030b9:	0f 84 d7 00 00 00    	je     0x180003196
   1800030bf:	48 8b 05 82 7f 00 00 	mov    rax,QWORD PTR [rip+0x7f82]        # 0x18000b048
   1800030c6:	b9 40 6c 52 00       	mov    ecx,0x526c40
   1800030cb:	48 03 0d 7e 7f 00 00 	add    rcx,QWORD PTR [rip+0x7f7e]        # 0x18000b050
   1800030d2:	48 8d 15 78 69 00 00 	lea    rdx,[rip+0x6978]        # 0x180009a51
   1800030d9:	48 89 54 24 28       	mov    QWORD PTR [rsp+0x28],rdx
   1800030de:	48 c7 44 24 20 11 00 	mov    QWORD PTR [rsp+0x20],0x11
   1800030e5:	00 00 
   1800030e7:	48 8d 15 42 18 00 00 	lea    rdx,[rip+0x1842]        # 0x180004930
   1800030ee:	4c 8d 05 b3 81 00 00 	lea    r8,[rip+0x81b3]        # 0x18000b2a8
   1800030f5:	4c 8d 0d 14 52 00 00 	lea    r9,[rip+0x5214]        # 0x180008310
   1800030fc:	ff 50 50             	call   QWORD PTR [rax+0x50]
   1800030ff:	85 c0                	test   eax,eax
   180003101:	0f 84 96 00 00 00    	je     0x18000319d
   180003107:	48 8b 05 3a 7f 00 00 	mov    rax,QWORD PTR [rip+0x7f3a]        # 0x18000b048
   18000310e:	b9 20 7d 52 00       	mov    ecx,0x527d20
   180003113:	48 03 0d 36 7f 00 00 	add    rcx,QWORD PTR [rip+0x7f36]        # 0x18000b050
   18000311a:	48 8d 15 f8 68 00 00 	lea    rdx,[rip+0x68f8]        # 0x180009a19
   180003121:	48 89 54 24 28       	mov    QWORD PTR [rsp+0x28],rdx
   180003126:	48 c7 44 24 20 14 00 	mov    QWORD PTR [rsp+0x20],0x14
   18000312d:	00 00 
   18000312f:	48 8d 15 5a 1f 00 00 	lea    rdx,[rip+0x1f5a]        # 0x180005090
   180003136:	4c 8d 05 73 81 00 00 	lea    r8,[rip+0x8173]        # 0x18000b2b0
   18000313d:	4c 8d 0d ec 51 00 00 	lea    r9,[rip+0x51ec]        # 0x180008330
   180003144:	ff 50 50             	call   QWORD PTR [rax+0x50]
   180003147:	85 c0                	test   eax,eax
   180003149:	74 59                	je     0x1800031a4
   18000314b:	c6 05 1e 81 00 00 01 	mov    BYTE PTR [rip+0x811e],0x1        # 0x18000b270
   180003152:	48 8b 05 ef 7e 00 00 	mov    rax,QWORD PTR [rip+0x7eef]        # 0x18000b048
   180003159:	48 8d 0d eb 6c 00 00 	lea    rcx,[rip+0x6ceb]        # 0x180009e4b
   180003160:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180003163:	b8 01 00 00 00       	mov    eax,0x1
   180003168:	48 83 c4 38          	add    rsp,0x38
   18000316c:	c3                   	ret
   18000316d:	48 8d 0d 01 65 00 00 	lea    rcx,[rip+0x6501]        # 0x180009675
   180003174:	41 ff 52 38          	call   QWORD PTR [r10+0x38]
   180003178:	eb 40                	jmp    0x1800031ba
   18000317a:	ba 01 00 00 00       	mov    edx,0x1
   18000317f:	eb 28                	jmp    0x1800031a9
   180003181:	ba 02 00 00 00       	mov    edx,0x2
   180003186:	eb 21                	jmp    0x1800031a9
   180003188:	ba 03 00 00 00       	mov    edx,0x3
   18000318d:	eb 1a                	jmp    0x1800031a9
   18000318f:	ba 04 00 00 00       	mov    edx,0x4
   180003194:	eb 13                	jmp    0x1800031a9
   180003196:	ba 05 00 00 00       	mov    edx,0x5
   18000319b:	eb 0c                	jmp    0x1800031a9
   18000319d:	ba 06 00 00 00       	mov    edx,0x6
   1800031a2:	eb 05                	jmp    0x1800031a9
   1800031a4:	ba 07 00 00 00       	mov    edx,0x7
   1800031a9:	48 8b 05 98 7e 00 00 	mov    rax,QWORD PTR [rip+0x7e98]        # 0x18000b048
   1800031b0:	48 8d 0d 54 64 00 00 	lea    rcx,[rip+0x6454]        # 0x18000960b
   1800031b7:	ff 50 38             	call   QWORD PTR [rax+0x38]
   1800031ba:	31 c0                	xor    eax,eax
   1800031bc:	48 83 c4 38          	add    rsp,0x38
   1800031c0:	c3                   	ret
   1800031c1:	cc                   	int3
   1800031c2:	cc                   	int3
   1800031c3:	cc                   	int3
   1800031c4:	cc                   	int3
   1800031c5:	cc                   	int3
   1800031c6:	cc                   	int3
   1800031c7:	cc                   	int3
   1800031c8:	cc                   	int3
   1800031c9:	cc                   	int3
   1800031ca:	cc                   	int3
   1800031cb:	cc                   	int3
   1800031cc:	cc                   	int3
   1800031cd:	cc                   	int3
   1800031ce:	cc                   	int3
   1800031cf:	cc                   	int3
   1800031d0:	41 57                	push   r15
   1800031d2:	41 56                	push   r14
   1800031d4:	41 54                	push   r12
   1800031d6:	56                   	push   rsi
   1800031d7:	57                   	push   rdi
   1800031d8:	53                   	push   rbx
   1800031d9:	48 83 ec 28          	sub    rsp,0x28
   1800031dd:	48 8b 05 6c 7e 00 00 	mov    rax,QWORD PTR [rip+0x7e6c]        # 0x18000b050
   1800031e4:	4c 8d 80 90 21 9e 00 	lea    r8,[rax+0x9e2190]
   1800031eb:	49 39 c8             	cmp    r8,rcx
   1800031ee:	41 0f 95 c0          	setne  r8b
   1800031f2:	48 85 d2             	test   rdx,rdx
   1800031f5:	41 0f 94 c1          	sete   r9b
   1800031f9:	45 08 c1             	or     r9b,r8b
   1800031fc:	0f 85 9a 00 00 00    	jne    0x18000329c
   180003202:	80 3a 72             	cmp    BYTE PTR [rdx],0x72
   180003205:	0f 85 91 00 00 00    	jne    0x18000329c
   18000320b:	41 b2 72             	mov    r10b,0x72
   18000320e:	41 b9 01 00 00 00    	mov    r9d,0x1
   180003214:	4c 8d 05 55 50 00 00 	lea    r8,[rip+0x5055]        # 0x180008270
   18000321b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   180003220:	45 84 d2             	test   r10b,r10b
   180003223:	74 14                	je     0x180003239
   180003225:	46 0f b6 14 0a       	movzx  r10d,BYTE PTR [rdx+r9*1]
   18000322a:	4d 8d 59 01          	lea    r11,[r9+0x1]
   18000322e:	47 3a 14 01          	cmp    r10b,BYTE PTR [r9+r8*1]
   180003232:	4d 89 d9             	mov    r9,r11
   180003235:	74 e9                	je     0x180003220
   180003237:	eb 63                	jmp    0x18000329c
   180003239:	80 3d fc c7 00 00 01 	cmp    BYTE PTR [rip+0xc7fc],0x1        # 0x18000fa3c
   180003240:	75 6a                	jne    0x1800032ac
   180003242:	48 05 10 4f 9d 00    	add    rax,0x9d4f10
   180003248:	48 89 ce             	mov    rsi,rcx
   18000324b:	48 89 c1             	mov    rcx,rax
   18000324e:	48 89 d7             	mov    rdi,rdx
   180003251:	e8 3a 46 00 00       	call   0x180007890
   180003256:	48 89 fa             	mov    rdx,rdi
   180003259:	48 89 f1             	mov    rcx,rsi
   18000325c:	48 85 c0             	test   rax,rax
   18000325f:	75 3b                	jne    0x18000329c
   180003261:	e8 1a 48 00 00       	call   0x180007a80
   180003266:	90                   	nop
   180003267:	90                   	nop
   180003268:	c6 05 d1 c7 00 00 00 	mov    BYTE PTR [rip+0xc7d1],0x0        # 0x18000fa40
   18000326f:	48 c7 05 ce c7 00 00 	mov    QWORD PTR [rip+0xc7ce],0x0        # 0x18000fa48
   180003276:	00 00 00 00 
   18000327a:	48 c7 05 cb c7 00 00 	mov    QWORD PTR [rip+0xc7cb],0x0        # 0x18000fa50
   180003281:	00 00 00 00 
   180003285:	48 8b 05 bc 7d 00 00 	mov    rax,QWORD PTR [rip+0x7dbc]        # 0x18000b048
   18000328c:	48 8d 0d be 5b 00 00 	lea    rcx,[rip+0x5bbe]        # 0x180008e51
   180003293:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180003296:	48 89 fa             	mov    rdx,rdi
   180003299:	48 89 f1             	mov    rcx,rsi
   18000329c:	80 3d 99 c7 00 00 00 	cmp    BYTE PTR [rip+0xc799],0x0        # 0x18000fa3c
   1800032a3:	75 72                	jne    0x180003317
   1800032a5:	48 8b 05 a4 7d 00 00 	mov    rax,QWORD PTR [rip+0x7da4]        # 0x18000b050
   1800032ac:	48 85 d2             	test   rdx,rdx
   1800032af:	74 66                	je     0x180003317
   1800032b1:	48 05 90 21 9e 00    	add    rax,0x9e2190
   1800032b7:	48 39 c8             	cmp    rax,rcx
   1800032ba:	75 5b                	jne    0x180003317
   1800032bc:	48 8b 05 85 7d 00 00 	mov    rax,QWORD PTR [rip+0x7d85]        # 0x18000b048
   1800032c3:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   1800032c7:	48 85 c0             	test   rax,rax
   1800032ca:	74 1a                	je     0x1800032e6
   1800032cc:	48 89 d6             	mov    rsi,rdx
   1800032cf:	ba 20 00 00 00       	mov    edx,0x20
   1800032d4:	48 89 cf             	mov    rdi,rcx
   1800032d7:	48 89 f1             	mov    rcx,rsi
   1800032da:	ff d0                	call   rax
   1800032dc:	48 89 f2             	mov    rdx,rsi
   1800032df:	48 89 f9             	mov    rcx,rdi
   1800032e2:	85 c0                	test   eax,eax
   1800032e4:	74 31                	je     0x180003317
   1800032e6:	80 3a 72             	cmp    BYTE PTR [rdx],0x72
   1800032e9:	75 2c                	jne    0x180003317
   1800032eb:	41 b0 72             	mov    r8b,0x72
   1800032ee:	b8 01 00 00 00       	mov    eax,0x1
   1800032f3:	4c 8d 35 76 4f 00 00 	lea    r14,[rip+0x4f76]        # 0x180008270
   1800032fa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   180003300:	45 84 c0             	test   r8b,r8b
   180003303:	74 29                	je     0x18000332e
   180003305:	44 0f b6 04 02       	movzx  r8d,BYTE PTR [rdx+rax*1]
   18000330a:	4c 8d 48 01          	lea    r9,[rax+0x1]
   18000330e:	46 3a 04 30          	cmp    r8b,BYTE PTR [rax+r14*1]
   180003312:	4c 89 c8             	mov    rax,r9
   180003315:	74 e9                	je     0x180003300
   180003317:	48 8b 05 42 7e 00 00 	mov    rax,QWORD PTR [rip+0x7e42]        # 0x18000b160
   18000331e:	48 83 c4 28          	add    rsp,0x28
   180003322:	5b                   	pop    rbx
   180003323:	5f                   	pop    rdi
   180003324:	5e                   	pop    rsi
   180003325:	41 5c                	pop    r12
   180003327:	41 5e                	pop    r14
   180003329:	41 5f                	pop    r15
   18000332b:	48 ff e0             	rex.W jmp rax
   18000332e:	4c 8b 01             	mov    r8,QWORD PTR [rcx]
   180003331:	31 f6                	xor    esi,esi
   180003333:	4d 85 c0             	test   r8,r8
   180003336:	74 4d                	je     0x180003385
   180003338:	48 8b 41 08          	mov    rax,QWORD PTR [rcx+0x8]
   18000333c:	48 85 c0             	test   rax,rax
   18000333f:	74 44                	je     0x180003385
   180003341:	4c 29 c0             	sub    rax,r8
   180003344:	72 3f                	jb     0x180003385
   180003346:	49 b8 a5 4f fa a4 4f 	movabs r8,0x4fa4fa4fa4fa4fa5
   18000334d:	fa a4 4f 
   180003350:	4c 0f af c0          	imul   r8,rax
   180003354:	49 c1 c8 04          	ror    r8,0x4
   180003358:	49 b9 5b b0 05 5b b0 	movabs r9,0x5b05b05b05b05b
   18000335f:	05 5b 00 
   180003362:	4d 39 c8             	cmp    r8,r9
   180003365:	76 04                	jbe    0x18000336b
   180003367:	31 f6                	xor    esi,esi
   180003369:	eb 1a                	jmp    0x180003385
   18000336b:	49 b9 83 2d d8 82 2d 	movabs r9,0x2d82d82d82d82d83
   180003372:	d8 82 2d 
   180003375:	49 89 d0             	mov    r8,rdx
   180003378:	49 f7 e1             	mul    r9
   18000337b:	48 89 d6             	mov    rsi,rdx
   18000337e:	4c 89 c2             	mov    rdx,r8
   180003381:	48 c1 ee 07          	shr    rsi,0x7
   180003385:	48 89 cb             	mov    rbx,rcx
   180003388:	49 89 d4             	mov    r12,rdx
   18000338b:	ff 15 cf 7d 00 00    	call   QWORD PTR [rip+0x7dcf]        # 0x18000b160
   180003391:	83 3d c8 7f 00 00 00 	cmp    DWORD PTR [rip+0x7fc8],0x0        # 0x18000b360
   180003398:	75 13                	jne    0x1800033ad
   18000339a:	e8 b1 27 00 00       	call   0x180005b50
   18000339f:	89 05 bb 7f 00 00    	mov    DWORD PTR [rip+0x7fbb],eax        # 0x18000b360
   1800033a5:	85 c0                	test   eax,eax
   1800033a7:	0f 84 5b 01 00 00    	je     0x180003508
   1800033ad:	4c 8b 3b             	mov    r15,QWORD PTR [rbx]
   1800033b0:	31 ff                	xor    edi,edi
   1800033b2:	4d 85 ff             	test   r15,r15
   1800033b5:	74 36                	je     0x1800033ed
   1800033b7:	48 8b 43 08          	mov    rax,QWORD PTR [rbx+0x8]
   1800033bb:	48 85 c0             	test   rax,rax
   1800033be:	4c 89 e2             	mov    rdx,r12
   1800033c1:	74 46                	je     0x180003409
   1800033c3:	4c 29 f8             	sub    rax,r15
   1800033c6:	72 41                	jb     0x180003409
   1800033c8:	48 b9 a5 4f fa a4 4f 	movabs rcx,0x4fa4fa4fa4fa4fa5
   1800033cf:	fa a4 4f 
   1800033d2:	48 0f af c8          	imul   rcx,rax
   1800033d6:	48 c1 c9 04          	ror    rcx,0x4
   1800033da:	49 b8 5b b0 05 5b b0 	movabs r8,0x5b05b05b05b05b
   1800033e1:	05 5b 00 
   1800033e4:	4c 39 c1             	cmp    rcx,r8
   1800033e7:	76 09                	jbe    0x1800033f2
   1800033e9:	31 ff                	xor    edi,edi
   1800033eb:	eb 1c                	jmp    0x180003409
   1800033ed:	4c 89 e2             	mov    rdx,r12
   1800033f0:	eb 17                	jmp    0x180003409
   1800033f2:	48 b9 83 2d d8 82 2d 	movabs rcx,0x2d82d82d82d82d83
   1800033f9:	d8 82 2d 
   1800033fc:	48 f7 e1             	mul    rcx
   1800033ff:	48 89 d7             	mov    rdi,rdx
   180003402:	4c 89 e2             	mov    rdx,r12
   180003405:	48 c1 ef 07          	shr    rdi,0x7
   180003409:	48 89 d9             	mov    rcx,rbx
   18000340c:	ff 15 4e 7d 00 00    	call   QWORD PTR [rip+0x7d4e]        # 0x18000b160
   180003412:	48 89 d8             	mov    rax,rbx
   180003415:	48 8b 1b             	mov    rbx,QWORD PTR [rbx]
   180003418:	45 31 c9             	xor    r9d,r9d
   18000341b:	48 85 db             	test   rbx,rbx
   18000341e:	74 45                	je     0x180003465
   180003420:	4c 8b 60 08          	mov    r12,QWORD PTR [rax+0x8]
   180003424:	4d 85 e4             	test   r12,r12
   180003427:	74 3c                	je     0x180003465
   180003429:	4c 89 e1             	mov    rcx,r12
   18000342c:	48 29 d9             	sub    rcx,rbx
   18000342f:	72 34                	jb     0x180003465
   180003431:	48 ba 83 2d d8 82 2d 	movabs rdx,0x2d82d82d82d82d83
   180003438:	d8 82 2d 
   18000343b:	48 89 c8             	mov    rax,rcx
   18000343e:	48 f7 e2             	mul    rdx
   180003441:	48 b8 a5 4f fa a4 4f 	movabs rax,0x4fa4fa4fa4fa4fa5
   180003448:	fa a4 4f 
   18000344b:	48 0f af c1          	imul   rax,rcx
   18000344f:	48 c1 c8 04          	ror    rax,0x4
   180003453:	48 b9 5b b0 05 5b b0 	movabs rcx,0x5b05b05b05b05b
   18000345a:	05 5b 00 
   18000345d:	48 39 c8             	cmp    rax,rcx
   180003460:	76 29                	jbe    0x18000348b
   180003462:	45 31 c9             	xor    r9d,r9d
   180003465:	48 8b 05 dc 7b 00 00 	mov    rax,QWORD PTR [rip+0x7bdc]        # 0x18000b048
   18000346c:	48 8d 0d 1f 69 00 00 	lea    rcx,[rip+0x691f]        # 0x180009d92
   180003473:	48 89 f2             	mov    rdx,rsi
   180003476:	49 89 f8             	mov    r8,rdi
   180003479:	ff 50 38             	call   QWORD PTR [rax+0x38]
   18000347c:	90                   	nop
   18000347d:	48 83 c4 28          	add    rsp,0x28
   180003481:	5b                   	pop    rbx
   180003482:	5f                   	pop    rdi
   180003483:	5e                   	pop    rsi
   180003484:	41 5c                	pop    r12
   180003486:	41 5e                	pop    r14
   180003488:	41 5f                	pop    r15
   18000348a:	c3                   	ret
   18000348b:	49 89 d1             	mov    r9,rdx
   18000348e:	49 c1 e9 07          	shr    r9,0x7
   180003492:	48 85 ff             	test   rdi,rdi
   180003495:	74 ce                	je     0x180003465
   180003497:	48 8d 47 01          	lea    rax,[rdi+0x1]
   18000349b:	49 39 c1             	cmp    r9,rax
   18000349e:	75 c5                	jne    0x180003465
   1800034a0:	48 85 f6             	test   rsi,rsi
   1800034a3:	74 09                	je     0x1800034ae
   1800034a5:	48 8d 46 01          	lea    rax,[rsi+0x1]
   1800034a9:	48 39 c7             	cmp    rdi,rax
   1800034ac:	75 b7                	jne    0x180003465
   1800034ae:	49 8d b4 24 30 fd ff 	lea    rsi,[r12-0x2d0]
   1800034b5:	ff 
   1800034b6:	48 8b 05 8b 7b 00 00 	mov    rax,QWORD PTR [rip+0x7b8b]        # 0x18000b048
   1800034bd:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   1800034c1:	48 85 c0             	test   rax,rax
   1800034c4:	74 0e                	je     0x1800034d4
   1800034c6:	ba d0 02 00 00       	mov    edx,0x2d0
   1800034cb:	48 89 f1             	mov    rcx,rsi
   1800034ce:	ff d0                	call   rax
   1800034d0:	85 c0                	test   eax,eax
   1800034d2:	74 24                	je     0x1800034f8
   1800034d4:	80 3e 72             	cmp    BYTE PTR [rsi],0x72
   1800034d7:	75 1f                	jne    0x1800034f8
   1800034d9:	b1 72                	mov    cl,0x72
   1800034db:	31 c0                	xor    eax,eax
   1800034dd:	84 c9                	test   cl,cl
   1800034df:	74 3d                	je     0x18000351e
   1800034e1:	41 0f b6 8c 04 31 fd 	movzx  ecx,BYTE PTR [r12+rax*1-0x2cf]
   1800034e8:	ff ff 
   1800034ea:	48 8d 50 01          	lea    rdx,[rax+0x1]
   1800034ee:	42 3a 4c 30 01       	cmp    cl,BYTE PTR [rax+r14*1+0x1]
   1800034f3:	48 89 d0             	mov    rax,rdx
   1800034f6:	74 e5                	je     0x1800034dd
   1800034f8:	48 8b 05 49 7b 00 00 	mov    rax,QWORD PTR [rip+0x7b49]        # 0x18000b048
   1800034ff:	48 8d 0d 0b 62 00 00 	lea    rcx,[rip+0x620b]        # 0x180009711
   180003506:	eb 0e                	jmp    0x180003516
   180003508:	48 8b 05 39 7b 00 00 	mov    rax,QWORD PTR [rip+0x7b39]        # 0x18000b048
   18000350f:	48 8d 0d 32 64 00 00 	lea    rcx,[rip+0x6432]        # 0x180009948
   180003516:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180003519:	e9 5e ff ff ff       	jmp    0x18000347c
   18000351e:	48 b8 72 61 69 6c 5f 	movabs rax,0x6d65745f6c696172
   180003525:	74 65 6d 
   180003528:	49 89 84 24 30 fd ff 	mov    QWORD PTR [r12-0x2d0],rax
   18000352f:	ff 
   180003530:	41 c7 84 24 38 fd ff 	mov    DWORD PTR [r12-0x2c8],0x61726f70
   180003537:	ff 70 6f 72 61 
   18000353c:	66 41 c7 84 24 3c fd 	mov    WORD PTR [r12-0x2c4],0x7972
   180003543:	ff ff 72 79 
   180003547:	41 c6 84 24 3e fd ff 	mov    BYTE PTR [r12-0x2c2],0x0
   18000354e:	ff 00 
   180003550:	44 0f b6 05 18 80 00 	movzx  r8d,BYTE PTR [rip+0x8018]        # 0x18000b570
   180003557:	00 
   180003558:	45 84 c0             	test   r8b,r8b
   18000355b:	74 62                	je     0x1800035bf
   18000355d:	31 c0                	xor    eax,eax
   18000355f:	48 8d 0d 0a 80 00 00 	lea    rcx,[rip+0x800a]        # 0x18000b570
   180003566:	45 88 84 04 e4 fd ff 	mov    BYTE PTR [r12+rax*1-0x21c],r8b
   18000356d:	ff 
   18000356e:	0f b6 54 08 01       	movzx  edx,BYTE PTR [rax+rcx*1+0x1]
   180003573:	84 d2                	test   dl,dl
   180003575:	74 4c                	je     0x1800035c3
   180003577:	41 88 94 04 e5 fd ff 	mov    BYTE PTR [r12+rax*1-0x21b],dl
   18000357e:	ff 
   18000357f:	0f b6 54 08 02       	movzx  edx,BYTE PTR [rax+rcx*1+0x2]
   180003584:	84 d2                	test   dl,dl
   180003586:	74 40                	je     0x1800035c8
   180003588:	41 88 94 04 e6 fd ff 	mov    BYTE PTR [r12+rax*1-0x21a],dl
   18000358f:	ff 
   180003590:	44 0f b6 44 08 03    	movzx  r8d,BYTE PTR [rax+rcx*1+0x3]
   180003596:	45 84 c0             	test   r8b,r8b
   180003599:	74 33                	je     0x1800035ce
   18000359b:	48 3d fc 01 00 00    	cmp    rax,0x1fc
   1800035a1:	74 34                	je     0x1800035d7
   1800035a3:	48 8d 50 04          	lea    rdx,[rax+0x4]
   1800035a7:	45 88 84 04 e7 fd ff 	mov    BYTE PTR [r12+rax*1-0x219],r8b
   1800035ae:	ff 
   1800035af:	44 0f b6 44 08 04    	movzx  r8d,BYTE PTR [rax+rcx*1+0x4]
   1800035b5:	48 89 d0             	mov    rax,rdx
   1800035b8:	45 84 c0             	test   r8b,r8b
   1800035bb:	75 a9                	jne    0x180003566
   1800035bd:	eb 1d                	jmp    0x1800035dc
   1800035bf:	31 d2                	xor    edx,edx
   1800035c1:	eb 19                	jmp    0x1800035dc
   1800035c3:	48 ff c0             	inc    rax
   1800035c6:	eb 0a                	jmp    0x1800035d2
   1800035c8:	48 83 c0 02          	add    rax,0x2
   1800035cc:	eb 04                	jmp    0x1800035d2
   1800035ce:	48 83 c0 03          	add    rax,0x3
   1800035d2:	48 89 c2             	mov    rdx,rax
   1800035d5:	eb 05                	jmp    0x1800035dc
   1800035d7:	ba ff 01 00 00       	mov    edx,0x1ff
   1800035dc:	41 c6 84 14 e4 fd ff 	mov    BYTE PTR [r12+rdx*1-0x21c],0x0
   1800035e3:	ff 00 
   1800035e5:	49 c7 44 24 f0 03 00 	mov    QWORD PTR [r12-0x10],0x3
   1800035ec:	00 00 
   1800035ee:	41 c7 84 24 70 fd ff 	mov    DWORD PTR [r12-0x290],0x150651
   1800035f5:	ff 51 06 15 00 
   1800035fa:	c6 05 3b c4 00 00 01 	mov    BYTE PTR [rip+0xc43b],0x1        # 0x18000fa3c
   180003601:	c6 05 38 c4 00 00 00 	mov    BYTE PTR [rip+0xc438],0x0        # 0x18000fa40
   180003608:	48 89 35 49 c4 00 00 	mov    QWORD PTR [rip+0xc449],rsi        # 0x18000fa58
   18000360f:	48 8b 05 32 7a 00 00 	mov    rax,QWORD PTR [rip+0x7a32]        # 0x18000b048
   180003616:	31 d2                	xor    edx,edx
   180003618:	4c 39 fb             	cmp    rbx,r15
   18000361b:	0f 95 c2             	setne  dl
   18000361e:	48 8d 0d 4f 6a 00 00 	lea    rcx,[rip+0x6a4f]        # 0x18000a074
   180003625:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180003628:	e9 4f fe ff ff       	jmp    0x18000347c
   18000362d:	cc                   	int3
   18000362e:	cc                   	int3
   18000362f:	cc                   	int3
   180003630:	41 56                	push   r14
   180003632:	56                   	push   rsi
   180003633:	57                   	push   rdi
   180003634:	53                   	push   rbx
   180003635:	48 83 ec 28          	sub    rsp,0x28
   180003639:	48 89 d3             	mov    rbx,rdx
   18000363c:	48 89 ce             	mov    rsi,rcx
   18000363f:	4c 8b 74 24 48       	mov    r14,QWORD PTR [rsp+0x48]
   180003644:	48 85 d2             	test   rdx,rdx
   180003647:	74 23                	je     0x18000366c
   180003649:	48 8b 05 f8 79 00 00 	mov    rax,QWORD PTR [rip+0x79f8]        # 0x18000b048
   180003650:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   180003654:	48 85 c0             	test   rax,rax
   180003657:	74 0e                	je     0x180003667
   180003659:	ba 08 00 00 00       	mov    edx,0x8
   18000365e:	48 89 d9             	mov    rcx,rbx
   180003661:	ff d0                	call   rax
   180003663:	85 c0                	test   eax,eax
   180003665:	74 05                	je     0x18000366c
   180003667:	48 8b 3b             	mov    rdi,QWORD PTR [rbx]
   18000366a:	eb 02                	jmp    0x18000366e
   18000366c:	31 ff                	xor    edi,edi
   18000366e:	48 89 f1             	mov    rcx,rsi
   180003671:	48 89 da             	mov    rdx,rbx
   180003674:	ff 15 ee 7a 00 00    	call   QWORD PTR [rip+0x7aee]        # 0x18000b168
   18000367a:	80 3d bf c3 00 00 00 	cmp    BYTE PTR [rip+0xc3bf],0x0        # 0x18000fa40
   180003681:	0f 85 7e 00 00 00    	jne    0x180003705
   180003687:	f6 05 ae c3 00 00 01 	test   BYTE PTR [rip+0xc3ae],0x1        # 0x18000fa3c
   18000368e:	74 75                	je     0x180003705
   180003690:	b8 c2 67 05 00       	mov    eax,0x567c2
   180003695:	48 03 05 b4 79 00 00 	add    rax,QWORD PTR [rip+0x79b4]        # 0x18000b050
   18000369c:	49 39 c6             	cmp    r14,rax
   18000369f:	75 64                	jne    0x180003705
   1800036a1:	48 85 ff             	test   rdi,rdi
   1800036a4:	74 4e                	je     0x1800036f4
   1800036a6:	48 8b 05 9b 79 00 00 	mov    rax,QWORD PTR [rip+0x799b]        # 0x18000b048
   1800036ad:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   1800036b1:	48 85 c0             	test   rax,rax
   1800036b4:	74 0e                	je     0x1800036c4
   1800036b6:	ba 40 00 00 00       	mov    edx,0x40
   1800036bb:	48 89 f9             	mov    rcx,rdi
   1800036be:	ff d0                	call   rax
   1800036c0:	85 c0                	test   eax,eax
   1800036c2:	74 30                	je     0x1800036f4
   1800036c4:	80 3f 72             	cmp    BYTE PTR [rdi],0x72
   1800036c7:	75 2b                	jne    0x1800036f4
   1800036c9:	b2 72                	mov    dl,0x72
   1800036cb:	b9 01 00 00 00       	mov    ecx,0x1
   1800036d0:	48 8d 05 52 58 00 00 	lea    rax,[rip+0x5852]        # 0x180008f29
   1800036d7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   1800036de:	00 00 
   1800036e0:	84 d2                	test   dl,dl
   1800036e2:	74 2c                	je     0x180003710
   1800036e4:	0f b6 14 0f          	movzx  edx,BYTE PTR [rdi+rcx*1]
   1800036e8:	4c 8d 41 01          	lea    r8,[rcx+0x1]
   1800036ec:	3a 14 01             	cmp    dl,BYTE PTR [rcx+rax*1]
   1800036ef:	4c 89 c1             	mov    rcx,r8
   1800036f2:	74 ec                	je     0x1800036e0
   1800036f4:	48 8b 05 4d 79 00 00 	mov    rax,QWORD PTR [rip+0x794d]        # 0x18000b048
   1800036fb:	48 8d 0d 5d 4f 00 00 	lea    rcx,[rip+0x4f5d]        # 0x18000865f
   180003702:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180003705:	90                   	nop
   180003706:	48 83 c4 28          	add    rsp,0x28
   18000370a:	5b                   	pop    rbx
   18000370b:	5f                   	pop    rdi
   18000370c:	5e                   	pop    rsi
   18000370d:	41 5e                	pop    r14
   18000370f:	c3                   	ret
   180003710:	b9 10 4f 9d 00       	mov    ecx,0x9d4f10
   180003715:	48 03 0d 34 79 00 00 	add    rcx,QWORD PTR [rip+0x7934]        # 0x18000b050
   18000371c:	e8 6f 41 00 00       	call   0x180007890
   180003721:	48 85 c0             	test   rax,rax
   180003724:	0f 84 dd 00 00 00    	je     0x180003807
   18000372a:	48 89 c3             	mov    rbx,rax
   18000372d:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
   180003732:	48 8d 54 24 20       	lea    rdx,[rsp+0x20]
   180003737:	48 89 f1             	mov    rcx,rsi
   18000373a:	ff 15 28 7a 00 00    	call   QWORD PTR [rip+0x7a28]        # 0x18000b168
   180003740:	48 85 f6             	test   rsi,rsi
   180003743:	0f 84 a4 00 00 00    	je     0x1800037ed
   180003749:	48 8b 05 f8 78 00 00 	mov    rax,QWORD PTR [rip+0x78f8]        # 0x18000b048
   180003750:	ba 18 00 00 00       	mov    edx,0x18
   180003755:	48 89 f1             	mov    rcx,rsi
   180003758:	ff 50 60             	call   QWORD PTR [rax+0x60]
   18000375b:	85 c0                	test   eax,eax
   18000375d:	0f 84 8a 00 00 00    	je     0x1800037ed
   180003763:	48 8b 0e             	mov    rcx,QWORD PTR [rsi]
   180003766:	48 8b 7e 08          	mov    rdi,QWORD PTR [rsi+0x8]
   18000376a:	48 8b 46 10          	mov    rax,QWORD PTR [rsi+0x10]
   18000376e:	48 85 c9             	test   rcx,rcx
   180003771:	0f 94 c2             	sete   dl
   180003774:	48 85 ff             	test   rdi,rdi
   180003777:	41 0f 94 c0          	sete   r8b
   18000377b:	41 08 d0             	or     r8b,dl
   18000377e:	48 85 c0             	test   rax,rax
   180003781:	0f 94 c2             	sete   dl
   180003784:	48 39 cf             	cmp    rdi,rcx
   180003787:	41 0f 92 c1          	setb   r9b
   18000378b:	41 08 d1             	or     r9b,dl
   18000378e:	45 08 c1             	or     r9b,r8b
   180003791:	48 39 f8             	cmp    rax,rdi
   180003794:	0f 92 c2             	setb   dl
   180003797:	44 08 ca             	or     dl,r9b
   18000379a:	75 51                	jne    0x1800037ed
   18000379c:	48 29 c8             	sub    rax,rcx
   18000379f:	48 29 cf             	sub    rdi,rcx
   1800037a2:	0f 94 c2             	sete   dl
   1800037a5:	48 81 ff 01 08 00 00 	cmp    rdi,0x801
   1800037ac:	41 0f 93 c0          	setae  r8b
   1800037b0:	48 3d 01 20 00 00    	cmp    rax,0x2001
   1800037b6:	0f 93 c0             	setae  al
   1800037b9:	44 08 c0             	or     al,r8b
   1800037bc:	08 d0                	or     al,dl
   1800037be:	75 2d                	jne    0x1800037ed
   1800037c0:	48 8b 05 81 78 00 00 	mov    rax,QWORD PTR [rip+0x7881]        # 0x18000b048
   1800037c7:	48 89 fa             	mov    rdx,rdi
   1800037ca:	ff 50 60             	call   QWORD PTR [rax+0x60]
   1800037cd:	85 c0                	test   eax,eax
   1800037cf:	74 1c                	je     0x1800037ed
   1800037d1:	48 89 35 70 c2 00 00 	mov    QWORD PTR [rip+0xc270],rsi        # 0x18000fa48
   1800037d8:	48 c1 ef 03          	shr    rdi,0x3
   1800037dc:	48 ff cf             	dec    rdi
   1800037df:	48 89 3d 6a c2 00 00 	mov    QWORD PTR [rip+0xc26a],rdi        # 0x18000fa50
   1800037e6:	48 89 1d 6b c2 00 00 	mov    QWORD PTR [rip+0xc26b],rbx        # 0x18000fa58
   1800037ed:	c6 05 4c c2 00 00 01 	mov    BYTE PTR [rip+0xc24c],0x1        # 0x18000fa40
   1800037f4:	48 8b 05 4d 78 00 00 	mov    rax,QWORD PTR [rip+0x784d]        # 0x18000b048
   1800037fb:	48 8d 0d 8d 4f 00 00 	lea    rcx,[rip+0x4f8d]        # 0x18000878f
   180003802:	e9 fb fe ff ff       	jmp    0x180003702
   180003807:	48 8b 05 3a 78 00 00 	mov    rax,QWORD PTR [rip+0x783a]        # 0x18000b048
   18000380e:	48 8d 0d 74 55 00 00 	lea    rcx,[rip+0x5574]        # 0x180008d89
   180003815:	e9 e8 fe ff ff       	jmp    0x180003702
   18000381a:	cc                   	int3
   18000381b:	cc                   	int3
   18000381c:	cc                   	int3
   18000381d:	cc                   	int3
   18000381e:	cc                   	int3
   18000381f:	cc                   	int3
   180003820:	41 57                	push   r15
   180003822:	41 56                	push   r14
   180003824:	41 55                	push   r13
   180003826:	41 54                	push   r12
   180003828:	56                   	push   rsi
   180003829:	57                   	push   rdi
   18000382a:	53                   	push   rbx
   18000382b:	48 83 ec 20          	sub    rsp,0x20
   18000382f:	48 89 ce             	mov    rsi,rcx
   180003832:	ff 15 38 79 00 00    	call   QWORD PTR [rip+0x7938]        # 0x18000b170
   180003838:	80 3d fd c1 00 00 01 	cmp    BYTE PTR [rip+0xc1fd],0x1        # 0x18000fa3c
   18000383f:	0f 85 a8 02 00 00    	jne    0x180003aed
   180003845:	48 89 f1             	mov    rcx,rsi
   180003848:	e8 43 40 00 00       	call   0x180007890
   18000384d:	48 85 f6             	test   rsi,rsi
   180003850:	0f 84 97 02 00 00    	je     0x180003aed
   180003856:	48 89 c7             	mov    rdi,rax
   180003859:	48 8b 05 e8 77 00 00 	mov    rax,QWORD PTR [rip+0x77e8]        # 0x18000b048
   180003860:	ba 98 d2 00 00       	mov    edx,0xd298
   180003865:	48 89 f1             	mov    rcx,rsi
   180003868:	ff 50 60             	call   QWORD PTR [rax+0x60]
   18000386b:	85 c0                	test   eax,eax
   18000386d:	0f 84 7a 02 00 00    	je     0x180003aed
   180003873:	48 8b 9e 80 d2 00 00 	mov    rbx,QWORD PTR [rsi+0xd280]
   18000387a:	4c 8b b6 88 d2 00 00 	mov    r14,QWORD PTR [rsi+0xd288]
   180003881:	48 8b 8e 90 d2 00 00 	mov    rcx,QWORD PTR [rsi+0xd290]
   180003888:	48 85 db             	test   rbx,rbx
   18000388b:	0f 94 c0             	sete   al
   18000388e:	4d 85 f6             	test   r14,r14
   180003891:	0f 94 c2             	sete   dl
   180003894:	08 c2                	or     dl,al
   180003896:	48 85 c9             	test   rcx,rcx
   180003899:	0f 94 c0             	sete   al
   18000389c:	49 39 de             	cmp    r14,rbx
   18000389f:	41 0f 92 c0          	setb   r8b
   1800038a3:	41 08 c0             	or     r8b,al
   1800038a6:	41 08 d0             	or     r8b,dl
   1800038a9:	4c 39 f1             	cmp    rcx,r14
   1800038ac:	0f 92 c0             	setb   al
   1800038af:	44 08 c0             	or     al,r8b
   1800038b2:	0f 85 35 02 00 00    	jne    0x180003aed
   1800038b8:	48 29 d9             	sub    rcx,rbx
   1800038bb:	4d 89 f0             	mov    r8,r14
   1800038be:	49 29 d8             	sub    r8,rbx
   1800038c1:	41 0f 94 c1          	sete   r9b
   1800038c5:	49 ba 83 2d d8 82 2d 	movabs r10,0x2d82d82d82d82d83
   1800038cc:	d8 82 2d 
   1800038cf:	4c 89 c0             	mov    rax,r8
   1800038d2:	49 f7 e2             	mul    r10
   1800038d5:	48 c1 ea 07          	shr    rdx,0x7
   1800038d9:	48 69 c2 d0 02 00 00 	imul   rax,rdx,0x2d0
   1800038e0:	4d 89 c3             	mov    r11,r8
   1800038e3:	49 29 c3             	sub    r11,rax
   1800038e6:	48 89 c8             	mov    rax,rcx
   1800038e9:	49 f7 e2             	mul    r10
   1800038ec:	48 c1 ea 07          	shr    rdx,0x7
   1800038f0:	48 69 c2 d0 02 00 00 	imul   rax,rdx,0x2d0
   1800038f7:	48 89 ca             	mov    rdx,rcx
   1800038fa:	48 29 c2             	sub    rdx,rax
   1800038fd:	4c 09 da             	or     rdx,r11
   180003900:	0f 95 c0             	setne  al
   180003903:	49 81 f8 d0 02 2d 00 	cmp    r8,0x2d02d0
   18000390a:	0f 93 c2             	setae  dl
   18000390d:	48 81 f9 d0 02 5a 00 	cmp    rcx,0x5a02d0
   180003914:	0f 93 c1             	setae  cl
   180003917:	08 d1                	or     cl,dl
   180003919:	44 08 c9             	or     cl,r9b
   18000391c:	08 c1                	or     cl,al
   18000391e:	0f 85 c9 01 00 00    	jne    0x180003aed
   180003924:	48 8b 05 1d 77 00 00 	mov    rax,QWORD PTR [rip+0x771d]        # 0x18000b048
   18000392b:	48 89 d9             	mov    rcx,rbx
   18000392e:	4c 89 c2             	mov    rdx,r8
   180003931:	ff 50 60             	call   QWORD PTR [rax+0x60]
   180003934:	85 c0                	test   eax,eax
   180003936:	0f 95 c0             	setne  al
   180003939:	4c 39 f3             	cmp    rbx,r14
   18000393c:	0f 92 c1             	setb   cl
   18000393f:	20 c1                	and    cl,al
   180003941:	80 f9 01             	cmp    cl,0x1
   180003944:	0f 85 a3 01 00 00    	jne    0x180003aed
   18000394a:	4c 8d 3d 1f 7c 00 00 	lea    r15,[rip+0x7c1f]        # 0x18000b570
   180003951:	4c 8d 25 09 49 00 00 	lea    r12,[rip+0x4909]        # 0x180008261
   180003958:	4c 8d 2d 11 49 00 00 	lea    r13,[rip+0x4911]        # 0x180008270
   18000395f:	eb 10                	jmp    0x180003971
   180003961:	48 81 c3 d0 02 00 00 	add    rbx,0x2d0
   180003968:	4c 39 f3             	cmp    rbx,r14
   18000396b:	0f 83 7c 01 00 00    	jae    0x180003aed
   180003971:	80 3b 72             	cmp    BYTE PTR [rbx],0x72
   180003974:	75 eb                	jne    0x180003961
   180003976:	b1 72                	mov    cl,0x72
   180003978:	b8 01 00 00 00       	mov    eax,0x1
   18000397d:	0f 1f 00             	nop    DWORD PTR [rax]
   180003980:	84 c9                	test   cl,cl
   180003982:	74 13                	je     0x180003997
   180003984:	0f b6 0c 03          	movzx  ecx,BYTE PTR [rbx+rax*1]
   180003988:	48 8d 50 01          	lea    rdx,[rax+0x1]
   18000398c:	42 3a 0c 28          	cmp    cl,BYTE PTR [rax+r13*1]
   180003990:	48 89 d0             	mov    rax,rdx
   180003993:	74 eb                	je     0x180003980
   180003995:	eb ca                	jmp    0x180003961
   180003997:	80 3d d2 7b 00 00 00 	cmp    BYTE PTR [rip+0x7bd2],0x0        # 0x18000b570
   18000399e:	74 7d                	je     0x180003a1d
   1800039a0:	48 8b 05 a1 76 00 00 	mov    rax,QWORD PTR [rip+0x76a1]        # 0x18000b048
   1800039a7:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   1800039ab:	48 85 c0             	test   rax,rax
   1800039ae:	74 13                	je     0x1800039c3
   1800039b0:	ba d0 02 00 00       	mov    edx,0x2d0
   1800039b5:	48 89 d9             	mov    rcx,rbx
   1800039b8:	ff d0                	call   rax
   1800039ba:	85 c0                	test   eax,eax
   1800039bc:	74 5f                	je     0x180003a1d
   1800039be:	80 3b 72             	cmp    BYTE PTR [rbx],0x72
   1800039c1:	75 5a                	jne    0x180003a1d
   1800039c3:	b1 72                	mov    cl,0x72
   1800039c5:	b8 01 00 00 00       	mov    eax,0x1
   1800039ca:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   1800039d0:	84 c9                	test   cl,cl
   1800039d2:	74 13                	je     0x1800039e7
   1800039d4:	0f b6 0c 03          	movzx  ecx,BYTE PTR [rbx+rax*1]
   1800039d8:	48 8d 50 01          	lea    rdx,[rax+0x1]
   1800039dc:	42 3a 0c 20          	cmp    cl,BYTE PTR [rax+r12*1]
   1800039e0:	48 89 d0             	mov    rax,rdx
   1800039e3:	74 eb                	je     0x1800039d0
   1800039e5:	eb 36                	jmp    0x180003a1d
   1800039e7:	0f b6 83 b4 00 00 00 	movzx  eax,BYTE PTR [rbx+0xb4]
   1800039ee:	3a 05 7c 7b 00 00    	cmp    al,BYTE PTR [rip+0x7b7c]        # 0x18000b570
   1800039f4:	75 27                	jne    0x180003a1d
   1800039f6:	b9 b5 00 00 00       	mov    ecx,0xb5
   1800039fb:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   180003a00:	84 c0                	test   al,al
   180003a02:	0f 84 59 ff ff ff    	je     0x180003961
   180003a08:	0f b6 04 0b          	movzx  eax,BYTE PTR [rbx+rcx*1]
   180003a0c:	48 8d 51 01          	lea    rdx,[rcx+0x1]
   180003a10:	42 3a 84 39 4c ff ff 	cmp    al,BYTE PTR [rcx+r15*1-0xb4]
   180003a17:	ff 
   180003a18:	48 89 d1             	mov    rcx,rdx
   180003a1b:	74 e3                	je     0x180003a00
   180003a1d:	48 85 ff             	test   rdi,rdi
   180003a20:	0f 84 c7 00 00 00    	je     0x180003aed
   180003a26:	48 8b 43 60          	mov    rax,QWORD PTR [rbx+0x60]
   180003a2a:	48 85 c0             	test   rax,rax
   180003a2d:	74 0b                	je     0x180003a3a
   180003a2f:	48 83 7f 60 00       	cmp    QWORD PTR [rdi+0x60],0x0
   180003a34:	75 04                	jne    0x180003a3a
   180003a36:	48 89 47 60          	mov    QWORD PTR [rdi+0x60],rax
   180003a3a:	48 c7 87 c0 02 00 00 	mov    QWORD PTR [rdi+0x2c0],0x3
   180003a41:	03 00 00 00 
   180003a45:	48 8b 1d fc bf 00 00 	mov    rbx,QWORD PTR [rip+0xbffc]        # 0x18000fa48
   180003a4c:	48 85 db             	test   rbx,rbx
   180003a4f:	0f 84 87 00 00 00    	je     0x180003adc
   180003a55:	f6 05 e0 bf 00 00 01 	test   BYTE PTR [rip+0xbfe0],0x1        # 0x18000fa3c
   180003a5c:	74 7e                	je     0x180003adc
   180003a5e:	48 8b 05 e3 75 00 00 	mov    rax,QWORD PTR [rip+0x75e3]        # 0x18000b048
   180003a65:	ba 18 00 00 00       	mov    edx,0x18
   180003a6a:	48 89 d9             	mov    rcx,rbx
   180003a6d:	ff 50 60             	call   QWORD PTR [rax+0x60]
   180003a70:	85 c0                	test   eax,eax
   180003a72:	74 57                	je     0x180003acb
   180003a74:	48 8b 3b             	mov    rdi,QWORD PTR [rbx]
   180003a77:	48 8b 43 08          	mov    rax,QWORD PTR [rbx+0x8]
   180003a7b:	48 8b 4b 10          	mov    rcx,QWORD PTR [rbx+0x10]
   180003a7f:	48 85 ff             	test   rdi,rdi
   180003a82:	0f 94 c2             	sete   dl
   180003a85:	48 85 c0             	test   rax,rax
   180003a88:	41 0f 94 c0          	sete   r8b
   180003a8c:	41 08 d0             	or     r8b,dl
   180003a8f:	48 85 c9             	test   rcx,rcx
   180003a92:	0f 94 c2             	sete   dl
   180003a95:	48 89 c3             	mov    rbx,rax
   180003a98:	48 29 fb             	sub    rbx,rdi
   180003a9b:	41 0f 92 c1          	setb   r9b
   180003a9f:	41 08 d1             	or     r9b,dl
   180003aa2:	45 08 c1             	or     r9b,r8b
   180003aa5:	48 39 c1             	cmp    rcx,rax
   180003aa8:	0f 92 c2             	setb   dl
   180003aab:	44 08 ca             	or     dl,r9b
   180003aae:	75 1b                	jne    0x180003acb
   180003ab0:	48 29 f9             	sub    rcx,rdi
   180003ab3:	48 81 fb 01 08 00 00 	cmp    rbx,0x801
   180003aba:	0f 93 c2             	setae  dl
   180003abd:	48 81 f9 01 20 00 00 	cmp    rcx,0x2001
   180003ac4:	0f 93 c1             	setae  cl
   180003ac7:	08 d1                	or     cl,dl
   180003ac9:	74 33                	je     0x180003afe
   180003acb:	48 8b 05 76 75 00 00 	mov    rax,QWORD PTR [rip+0x7576]        # 0x18000b048
   180003ad2:	48 8d 0d c5 59 00 00 	lea    rcx,[rip+0x59c5]        # 0x18000949e
   180003ad9:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180003adc:	e8 3f 40 00 00       	call   0x180007b20
   180003ae1:	90                   	nop
   180003ae2:	90                   	nop
   180003ae3:	48 8d 0d 36 66 00 00 	lea    rcx,[rip+0x6636]        # 0x18000a120
   180003aea:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180003aed:	90                   	nop
   180003aee:	48 83 c4 20          	add    rsp,0x20
   180003af2:	5b                   	pop    rbx
   180003af3:	5f                   	pop    rdi
   180003af4:	5e                   	pop    rsi
   180003af5:	41 5c                	pop    r12
   180003af7:	41 5d                	pop    r13
   180003af9:	41 5e                	pop    r14
   180003afb:	41 5f                	pop    r15
   180003afd:	c3                   	ret
   180003afe:	48 39 f8             	cmp    rax,rdi
   180003b01:	74 14                	je     0x180003b17
   180003b03:	48 8b 05 3e 75 00 00 	mov    rax,QWORD PTR [rip+0x753e]        # 0x18000b048
   180003b0a:	48 89 f9             	mov    rcx,rdi
   180003b0d:	48 89 da             	mov    rdx,rbx
   180003b10:	ff 50 60             	call   QWORD PTR [rax+0x60]
   180003b13:	85 c0                	test   eax,eax
   180003b15:	74 b4                	je     0x180003acb
   180003b17:	48 c1 eb 03          	shr    rbx,0x3
   180003b1b:	48 8b 15 2e bf 00 00 	mov    rdx,QWORD PTR [rip+0xbf2e]        # 0x18000fa50
   180003b22:	48 39 da             	cmp    rdx,rbx
   180003b25:	73 42                	jae    0x180003b69
   180003b27:	48 89 f1             	mov    rcx,rsi
   180003b2a:	e8 61 3d 00 00       	call   0x180007890
   180003b2f:	48 85 c0             	test   rax,rax
   180003b32:	74 4e                	je     0x180003b82
   180003b34:	48 8b 0d 15 bf 00 00 	mov    rcx,QWORD PTR [rip+0xbf15]        # 0x18000fa50
   180003b3b:	4c 8b 04 cf          	mov    r8,QWORD PTR [rdi+rcx*8]
   180003b3f:	48 89 04 cf          	mov    QWORD PTR [rdi+rcx*8],rax
   180003b43:	48 89 05 0e bf 00 00 	mov    QWORD PTR [rip+0xbf0e],rax        # 0x18000fa58
   180003b4a:	4c 8b 0d f7 74 00 00 	mov    r9,QWORD PTR [rip+0x74f7]        # 0x18000b048
   180003b51:	31 d2                	xor    edx,edx
   180003b53:	49 39 c0             	cmp    r8,rax
   180003b56:	0f 95 c2             	setne  dl
   180003b59:	48 8d 0d 87 64 00 00 	lea    rcx,[rip+0x6487]        # 0x180009fe7
   180003b60:	41 ff 51 38          	call   QWORD PTR [r9+0x38]
   180003b64:	e9 73 ff ff ff       	jmp    0x180003adc
   180003b69:	48 8b 05 d8 74 00 00 	mov    rax,QWORD PTR [rip+0x74d8]        # 0x18000b048
   180003b70:	48 8d 0d 92 4c 00 00 	lea    rcx,[rip+0x4c92]        # 0x180008809
   180003b77:	49 89 d8             	mov    r8,rbx
   180003b7a:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180003b7d:	e9 5a ff ff ff       	jmp    0x180003adc
   180003b82:	48 8b 05 bf 74 00 00 	mov    rax,QWORD PTR [rip+0x74bf]        # 0x18000b048
   180003b89:	48 8d 0d 62 59 00 00 	lea    rcx,[rip+0x5962]        # 0x1800094f2
   180003b90:	e9 44 ff ff ff       	jmp    0x180003ad9
   180003b95:	cc                   	int3
   180003b96:	cc                   	int3
   180003b97:	cc                   	int3
   180003b98:	cc                   	int3
   180003b99:	cc                   	int3
   180003b9a:	cc                   	int3
   180003b9b:	cc                   	int3
   180003b9c:	cc                   	int3
   180003b9d:	cc                   	int3
   180003b9e:	cc                   	int3
   180003b9f:	cc                   	int3
   180003ba0:	41 57                	push   r15
   180003ba2:	41 56                	push   r14
   180003ba4:	56                   	push   rsi
   180003ba5:	57                   	push   rdi
   180003ba6:	53                   	push   rbx
   180003ba7:	48 83 ec 20          	sub    rsp,0x20
   180003bab:	4c 89 ce             	mov    rsi,r9
   180003bae:	4c 89 c7             	mov    rdi,r8
   180003bb1:	48 89 d3             	mov    rbx,rdx
   180003bb4:	49 89 ce             	mov    r14,rcx
   180003bb7:	ff 15 bb 75 00 00    	call   QWORD PTR [rip+0x75bb]        # 0x18000b178
   180003bbd:	4d 85 f6             	test   r14,r14
   180003bc0:	0f 84 4f 01 00 00    	je     0x180003d15
   180003bc6:	48 85 ff             	test   rdi,rdi
   180003bc9:	0f 84 46 01 00 00    	je     0x180003d15
   180003bcf:	48 85 f6             	test   rsi,rsi
   180003bd2:	0f 84 3d 01 00 00    	je     0x180003d15
   180003bd8:	f6 05 5d be 00 00 01 	test   BYTE PTR [rip+0xbe5d],0x1        # 0x18000fa3c
   180003bdf:	0f 84 30 01 00 00    	je     0x180003d15
   180003be5:	48 8b 05 5c 74 00 00 	mov    rax,QWORD PTR [rip+0x745c]        # 0x18000b048
   180003bec:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   180003bf0:	48 85 c0             	test   rax,rax
   180003bf3:	74 16                	je     0x180003c0b
   180003bf5:	49 8d 8e 28 d4 00 00 	lea    rcx,[r14+0xd428]
   180003bfc:	ba 08 00 00 00       	mov    edx,0x8
   180003c01:	ff d0                	call   rax
   180003c03:	85 c0                	test   eax,eax
   180003c05:	0f 84 0a 01 00 00    	je     0x180003d15
   180003c0b:	4d 8b be 28 d4 00 00 	mov    r15,QWORD PTR [r14+0xd428]
   180003c12:	4d 85 ff             	test   r15,r15
   180003c15:	0f 84 fa 00 00 00    	je     0x180003d15
   180003c1b:	48 8b 05 26 74 00 00 	mov    rax,QWORD PTR [rip+0x7426]        # 0x18000b048
   180003c22:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   180003c26:	48 85 c0             	test   rax,rax
   180003c29:	74 12                	je     0x180003c3d
   180003c2b:	ba 01 00 00 00       	mov    edx,0x1
   180003c30:	4c 89 f9             	mov    rcx,r15
   180003c33:	ff d0                	call   rax
   180003c35:	85 c0                	test   eax,eax
   180003c37:	0f 84 d8 00 00 00    	je     0x180003d15
   180003c3d:	41 80 3f 72          	cmp    BYTE PTR [r15],0x72
   180003c41:	0f 85 ce 00 00 00    	jne    0x180003d15
   180003c47:	b2 72                	mov    dl,0x72
   180003c49:	b9 01 00 00 00       	mov    ecx,0x1
   180003c4e:	48 8d 05 0c 46 00 00 	lea    rax,[rip+0x460c]        # 0x180008261
   180003c55:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   180003c5c:	00 00 00 00 
   180003c60:	84 d2                	test   dl,dl
   180003c62:	74 16                	je     0x180003c7a
   180003c64:	41 0f b6 14 0f       	movzx  edx,BYTE PTR [r15+rcx*1]
   180003c69:	4c 8d 41 01          	lea    r8,[rcx+0x1]
   180003c6d:	3a 14 01             	cmp    dl,BYTE PTR [rcx+rax*1]
   180003c70:	4c 89 c1             	mov    rcx,r8
   180003c73:	74 eb                	je     0x180003c60
   180003c75:	e9 9b 00 00 00       	jmp    0x180003d15
   180003c7a:	e8 51 f2 ff ff       	call   0x180002ed0
   180003c7f:	85 c0                	test   eax,eax
   180003c81:	0f 84 8e 00 00 00    	je     0x180003d15
   180003c87:	80 3d 2a 76 00 00 00 	cmp    BYTE PTR [rip+0x762a],0x0        # 0x18000b2b8
   180003c8e:	75 1a                	jne    0x180003caa
   180003c90:	48 8b 05 b1 73 00 00 	mov    rax,QWORD PTR [rip+0x73b1]        # 0x18000b048
   180003c97:	48 8d 0d 00 4c 00 00 	lea    rcx,[rip+0x4c00]        # 0x18000889e
   180003c9e:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180003ca1:	e8 3a 1c 00 00       	call   0x1800058e0
   180003ca6:	85 c0                	test   eax,eax
   180003ca8:	74 30                	je     0x180003cda
   180003caa:	48 85 db             	test   rbx,rbx
   180003cad:	74 39                	je     0x180003ce8
   180003caf:	48 8b 05 92 73 00 00 	mov    rax,QWORD PTR [rip+0x7392]        # 0x18000b048
   180003cb6:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   180003cba:	48 85 c0             	test   rax,rax
   180003cbd:	74 12                	je     0x180003cd1
   180003cbf:	49 8d 8e 08 f9 00 00 	lea    rcx,[r14+0xf908]
   180003cc6:	ba 08 00 00 00       	mov    edx,0x8
   180003ccb:	ff d0                	call   rax
   180003ccd:	85 c0                	test   eax,eax
   180003ccf:	74 12                	je     0x180003ce3
   180003cd1:	49 8b 86 08 f9 00 00 	mov    rax,QWORD PTR [r14+0xf908]
   180003cd8:	eb 0b                	jmp    0x180003ce5
   180003cda:	48 8d 0d e8 59 00 00 	lea    rcx,[rip+0x59e8]        # 0x1800096c9
   180003ce1:	eb 28                	jmp    0x180003d0b
   180003ce3:	31 c0                	xor    eax,eax
   180003ce5:	48 89 03             	mov    QWORD PTR [rbx],rax
   180003ce8:	c7 07 03 00 00 00    	mov    DWORD PTR [rdi],0x3
   180003cee:	c7 06 00 00 00 00    	mov    DWORD PTR [rsi],0x0
   180003cf4:	80 3d 65 bd 00 00 00 	cmp    BYTE PTR [rip+0xbd65],0x0        # 0x18000fa60
   180003cfb:	75 18                	jne    0x180003d15
   180003cfd:	c6 05 5c bd 00 00 01 	mov    BYTE PTR [rip+0xbd5c],0x1        # 0x18000fa60
   180003d04:	48 8d 0d 84 64 00 00 	lea    rcx,[rip+0x6484]        # 0x18000a18f
   180003d0b:	48 8b 05 36 73 00 00 	mov    rax,QWORD PTR [rip+0x7336]        # 0x18000b048
   180003d12:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180003d15:	90                   	nop
   180003d16:	48 83 c4 20          	add    rsp,0x20
   180003d1a:	5b                   	pop    rbx
   180003d1b:	5f                   	pop    rdi
   180003d1c:	5e                   	pop    rsi
   180003d1d:	41 5e                	pop    r14
   180003d1f:	41 5f                	pop    r15
   180003d21:	c3                   	ret
   180003d22:	cc                   	int3
   180003d23:	cc                   	int3
   180003d24:	cc                   	int3
   180003d25:	cc                   	int3
   180003d26:	cc                   	int3
   180003d27:	cc                   	int3
   180003d28:	cc                   	int3
   180003d29:	cc                   	int3
   180003d2a:	cc                   	int3
   180003d2b:	cc                   	int3
   180003d2c:	cc                   	int3
   180003d2d:	cc                   	int3
   180003d2e:	cc                   	int3
   180003d2f:	cc                   	int3
   180003d30:	56                   	push   rsi
   180003d31:	57                   	push   rdi
   180003d32:	53                   	push   rbx
   180003d33:	48 83 ec 20          	sub    rsp,0x20
   180003d37:	31 c0                	xor    eax,eax
   180003d39:	48 85 d2             	test   rdx,rdx
   180003d3c:	74 79                	je     0x180003db7
   180003d3e:	4c 8b 0d 03 73 00 00 	mov    r9,QWORD PTR [rip+0x7303]        # 0x18000b048
   180003d45:	4d 85 c9             	test   r9,r9
   180003d48:	74 6d                	je     0x180003db7
   180003d4a:	48 8b 35 ff 72 00 00 	mov    rsi,QWORD PTR [rip+0x72ff]        # 0x18000b050
   180003d51:	48 85 f6             	test   rsi,rsi
   180003d54:	74 61                	je     0x180003db7
   180003d56:	89 c9                	mov    ecx,ecx
   180003d58:	4e 8d 14 01          	lea    r10,[rcx+r8*1]
   180003d5c:	4d 3b 51 18          	cmp    r10,QWORD PTR [r9+0x18]
   180003d60:	77 55                	ja     0x180003db7
   180003d62:	48 01 ce             	add    rsi,rcx
   180003d65:	49 8b 41 60          	mov    rax,QWORD PTR [r9+0x60]
   180003d69:	48 85 c0             	test   rax,rax
   180003d6c:	74 1c                	je     0x180003d8a
   180003d6e:	48 89 f1             	mov    rcx,rsi
   180003d71:	48 89 d7             	mov    rdi,rdx
   180003d74:	4c 89 c2             	mov    rdx,r8
   180003d77:	4c 89 c3             	mov    rbx,r8
   180003d7a:	ff d0                	call   rax
   180003d7c:	48 89 fa             	mov    rdx,rdi
   180003d7f:	49 89 d8             	mov    r8,rbx
   180003d82:	89 c1                	mov    ecx,eax
   180003d84:	31 c0                	xor    eax,eax
   180003d86:	85 c9                	test   ecx,ecx
   180003d88:	74 2d                	je     0x180003db7
   180003d8a:	b8 01 00 00 00       	mov    eax,0x1
   180003d8f:	4d 85 c0             	test   r8,r8
   180003d92:	74 23                	je     0x180003db7
   180003d94:	31 c9                	xor    ecx,ecx
   180003d96:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   180003d9d:	00 00 00 
   180003da0:	44 0f b6 0c 0e       	movzx  r9d,BYTE PTR [rsi+rcx*1]
   180003da5:	44 3a 0c 0a          	cmp    r9b,BYTE PTR [rdx+rcx*1]
   180003da9:	75 0a                	jne    0x180003db5
   180003dab:	48 ff c1             	inc    rcx
   180003dae:	49 39 c8             	cmp    r8,rcx
   180003db1:	75 ed                	jne    0x180003da0
   180003db3:	eb 02                	jmp    0x180003db7
   180003db5:	31 c0                	xor    eax,eax
   180003db7:	48 83 c4 20          	add    rsp,0x20
   180003dbb:	5b                   	pop    rbx
   180003dbc:	5f                   	pop    rdi
   180003dbd:	5e                   	pop    rsi
   180003dbe:	c3                   	ret
   180003dbf:	cc                   	int3
   180003dc0:	48 83 ec 28          	sub    rsp,0x28
   180003dc4:	48 85 c9             	test   rcx,rcx
   180003dc7:	0f 94 c0             	sete   al
   180003dca:	48 85 d2             	test   rdx,rdx
   180003dcd:	41 0f 94 c0          	sete   r8b
   180003dd1:	41 08 c0             	or     r8b,al
   180003dd4:	75 61                	jne    0x180003e37
   180003dd6:	80 39 72             	cmp    BYTE PTR [rcx],0x72
   180003dd9:	75 5c                	jne    0x180003e37
   180003ddb:	41 b1 72             	mov    r9b,0x72
   180003dde:	41 b8 01 00 00 00    	mov    r8d,0x1
   180003de4:	48 8d 05 76 44 00 00 	lea    rax,[rip+0x4476]        # 0x180008261
   180003deb:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   180003df0:	45 84 c9             	test   r9b,r9b
   180003df3:	74 14                	je     0x180003e09
   180003df5:	46 0f b6 0c 01       	movzx  r9d,BYTE PTR [rcx+r8*1]
   180003dfa:	4d 8d 50 01          	lea    r10,[r8+0x1]
   180003dfe:	45 3a 0c 00          	cmp    r9b,BYTE PTR [r8+rax*1]
   180003e02:	4d 89 d0             	mov    r8,r10
   180003e05:	74 e9                	je     0x180003df0
   180003e07:	eb 2e                	jmp    0x180003e37
   180003e09:	80 3a 72             	cmp    BYTE PTR [rdx],0x72
   180003e0c:	75 29                	jne    0x180003e37
   180003e0e:	41 b1 72             	mov    r9b,0x72
   180003e11:	41 b8 01 00 00 00    	mov    r8d,0x1
   180003e17:	48 8d 05 52 44 00 00 	lea    rax,[rip+0x4452]        # 0x180008270
   180003e1e:	66 90                	xchg   ax,ax
   180003e20:	45 84 c9             	test   r9b,r9b
   180003e23:	74 2f                	je     0x180003e54
   180003e25:	46 0f b6 0c 02       	movzx  r9d,BYTE PTR [rdx+r8*1]
   180003e2a:	4d 8d 50 01          	lea    r10,[r8+0x1]
   180003e2e:	45 3a 0c 00          	cmp    r9b,BYTE PTR [r8+rax*1]
   180003e32:	4d 89 d0             	mov    r8,r10
   180003e35:	74 e9                	je     0x180003e20
   180003e37:	48 8b 05 fa 73 00 00 	mov    rax,QWORD PTR [rip+0x73fa]        # 0x18000b238
   180003e3e:	48 85 c0             	test   rax,rax
   180003e41:	74 07                	je     0x180003e4a
   180003e43:	48 83 c4 28          	add    rsp,0x28
   180003e47:	48 ff e0             	rex.W jmp rax
   180003e4a:	b8 01 00 00 00       	mov    eax,0x1
   180003e4f:	48 83 c4 28          	add    rsp,0x28
   180003e53:	c3                   	ret
   180003e54:	31 c0                	xor    eax,eax
   180003e56:	80 3d e3 73 00 00 00 	cmp    BYTE PTR [rip+0x73e3],0x0        # 0x18000b240
   180003e5d:	75 f0                	jne    0x180003e4f
   180003e5f:	c6 05 da 73 00 00 01 	mov    BYTE PTR [rip+0x73da],0x1        # 0x18000b240
   180003e66:	48 8b 05 db 71 00 00 	mov    rax,QWORD PTR [rip+0x71db]        # 0x18000b048
   180003e6d:	48 8d 0d 65 4f 00 00 	lea    rcx,[rip+0x4f65]        # 0x180008dd9
   180003e74:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180003e77:	31 c0                	xor    eax,eax
   180003e79:	48 83 c4 28          	add    rsp,0x28
   180003e7d:	c3                   	ret
   180003e7e:	cc                   	int3
   180003e7f:	cc                   	int3
   180003e80:	81 fa 51 06 15 00    	cmp    edx,0x150651
   180003e86:	75 12                	jne    0x180003e9a
   180003e88:	c7 05 c6 73 00 00 10 	mov    DWORD PTR [rip+0x73c6],0x10        # 0x18000b258
   180003e8f:	00 00 00 
   180003e92:	48 8d 05 c7 71 00 00 	lea    rax,[rip+0x71c7]        # 0x18000b060
   180003e99:	c3                   	ret
   180003e9a:	8b 05 b8 73 00 00    	mov    eax,DWORD PTR [rip+0x73b8]        # 0x18000b258
   180003ea0:	85 c0                	test   eax,eax
   180003ea2:	7e 22                	jle    0x180003ec6
   180003ea4:	81 fa 94 04 00 00    	cmp    edx,0x494
   180003eaa:	75 12                	jne    0x180003ebe
   180003eac:	c7 05 a2 73 00 00 00 	mov    DWORD PTR [rip+0x73a2],0x0        # 0x18000b258
   180003eb3:	00 00 00 
   180003eb6:	48 8d 05 c3 72 00 00 	lea    rax,[rip+0x72c3]        # 0x18000b180
   180003ebd:	c3                   	ret
   180003ebe:	ff c8                	dec    eax
   180003ec0:	89 05 92 73 00 00    	mov    DWORD PTR [rip+0x7392],eax        # 0x18000b258
   180003ec6:	48 8b 05 7b 73 00 00 	mov    rax,QWORD PTR [rip+0x737b]        # 0x18000b248
   180003ecd:	48 85 c0             	test   rax,rax
   180003ed0:	74 03                	je     0x180003ed5
   180003ed2:	48 ff e0             	rex.W jmp rax
   180003ed5:	48 8d 05 84 71 00 00 	lea    rax,[rip+0x7184]        # 0x18000b060
   180003edc:	c3                   	ret
   180003edd:	cc                   	int3
   180003ede:	cc                   	int3
   180003edf:	cc                   	int3
   180003ee0:	81 fa 51 06 15 00    	cmp    edx,0x150651
   180003ee6:	75 25                	jne    0x180003f0d
   180003ee8:	b8 ff ff ff ff       	mov    eax,0xffffffff
   180003eed:	48 8d 0d 6c 71 00 00 	lea    rcx,[rip+0x716c]        # 0x18000b060
   180003ef4:	66 66 66 2e 0f 1f 84 	data16 data16 cs nop WORD PTR [rax+rax*1+0x0]
   180003efb:	00 00 00 00 00 
   180003f00:	ff c0                	inc    eax
   180003f02:	66 83 39 00          	cmp    WORD PTR [rcx],0x0
   180003f06:	48 8d 49 02          	lea    rcx,[rcx+0x2]
   180003f0a:	75 f4                	jne    0x180003f00
   180003f0c:	c3                   	ret
   180003f0d:	48 8b 05 3c 73 00 00 	mov    rax,QWORD PTR [rip+0x733c]        # 0x18000b250
   180003f14:	48 85 c0             	test   rax,rax
   180003f17:	74 03                	je     0x180003f1c
   180003f19:	48 ff e0             	rex.W jmp rax
   180003f1c:	31 c0                	xor    eax,eax
   180003f1e:	c3                   	ret
   180003f1f:	cc                   	int3
   180003f20:	48 83 ec 38          	sub    rsp,0x38
   180003f24:	0f b6 44 24 60       	movzx  eax,BYTE PTR [rsp+0x60]
   180003f29:	45 89 ca             	mov    r10d,r9d
   180003f2c:	41 83 f2 01          	xor    r10d,0x1
   180003f30:	41 89 d3             	mov    r11d,edx
   180003f33:	41 83 f3 03          	xor    r11d,0x3
   180003f37:	45 09 d3             	or     r11d,r10d
   180003f3a:	75 43                	jne    0x180003f7f
   180003f3c:	84 c0                	test   al,al
   180003f3e:	74 71                	je     0x180003fb1
   180003f40:	80 3d 21 73 00 00 00 	cmp    BYTE PTR [rip+0x7321],0x0        # 0x18000b268
   180003f47:	75 29                	jne    0x180003f72
   180003f49:	c6 05 18 73 00 00 01 	mov    BYTE PTR [rip+0x7318],0x1        # 0x18000b268
   180003f50:	48 8b 05 f1 70 00 00 	mov    rax,QWORD PTR [rip+0x70f1]        # 0x18000b048
   180003f57:	f3 0f 10 05 a5 70 00 	movss  xmm0,DWORD PTR [rip+0x70a5]        # 0x18000b004
   180003f5e:	00 
   180003f5f:	f3 0f 5a c8          	cvtss2sd xmm1,xmm0
   180003f63:	48 8d 0d bb 53 00 00 	lea    rcx,[rip+0x53bb]        # 0x180009325
   180003f6a:	66 48 0f 7e ca       	movq   rdx,xmm1
   180003f6f:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180003f72:	f3 0f 10 05 8a 70 00 	movss  xmm0,DWORD PTR [rip+0x708a]        # 0x18000b004
   180003f79:	00 
   180003f7a:	48 83 c4 38          	add    rsp,0x38
   180003f7e:	c3                   	ret
   180003f7f:	41 83 f9 01          	cmp    r9d,0x1
   180003f83:	75 1e                	jne    0x180003fa3
   180003f85:	84 c0                	test   al,al
   180003f87:	74 1a                	je     0x180003fa3
   180003f89:	85 d2                	test   edx,edx
   180003f8b:	75 16                	jne    0x180003fa3
   180003f8d:	f6 05 d8 72 00 00 01 	test   BYTE PTR [rip+0x72d8],0x1        # 0x18000b26c
   180003f94:	74 0d                	je     0x180003fa3
   180003f96:	f3 0f 10 05 66 70 00 	movss  xmm0,DWORD PTR [rip+0x7066]        # 0x18000b004
   180003f9d:	00 
   180003f9e:	48 83 c4 38          	add    rsp,0x38
   180003fa2:	c3                   	ret
   180003fa3:	48 8b 05 b6 72 00 00 	mov    rax,QWORD PTR [rip+0x72b6]        # 0x18000b260
   180003faa:	48 83 c4 38          	add    rsp,0x38
   180003fae:	48 ff e0             	rex.W jmp rax
   180003fb1:	0f b6 44 24 68       	movzx  eax,BYTE PTR [rsp+0x68]
   180003fb6:	88 44 24 28          	mov    BYTE PTR [rsp+0x28],al
   180003fba:	c6 44 24 20 00       	mov    BYTE PTR [rsp+0x20],0x0
   180003fbf:	31 d2                	xor    edx,edx
   180003fc1:	41 b9 01 00 00 00    	mov    r9d,0x1
   180003fc7:	ff 15 93 72 00 00    	call   QWORD PTR [rip+0x7293]        # 0x18000b260
   180003fcd:	90                   	nop
   180003fce:	48 83 c4 38          	add    rsp,0x38
   180003fd2:	c3                   	ret
   180003fd3:	cc                   	int3
   180003fd4:	cc                   	int3
   180003fd5:	cc                   	int3
   180003fd6:	cc                   	int3
   180003fd7:	cc                   	int3
   180003fd8:	cc                   	int3
   180003fd9:	cc                   	int3
   180003fda:	cc                   	int3
   180003fdb:	cc                   	int3
   180003fdc:	cc                   	int3
   180003fdd:	cc                   	int3
   180003fde:	cc                   	int3
   180003fdf:	cc                   	int3
   180003fe0:	41 56                	push   r14
   180003fe2:	56                   	push   rsi
   180003fe3:	57                   	push   rdi
   180003fe4:	53                   	push   rbx
   180003fe5:	48 83 ec 28          	sub    rsp,0x28
   180003fe9:	4c 89 c7             	mov    rdi,r8
   180003fec:	48 89 d6             	mov    rsi,rdx
   180003fef:	ff 15 83 72 00 00    	call   QWORD PTR [rip+0x7283]        # 0x18000b278
   180003ff5:	48 85 f6             	test   rsi,rsi
   180003ff8:	0f 94 c0             	sete   al
   180003ffb:	48 85 ff             	test   rdi,rdi
   180003ffe:	0f 94 c1             	sete   cl
   180004001:	08 c1                	or     cl,al
   180004003:	0f 85 3a 01 00 00    	jne    0x180004143
   180004009:	4c 8b 35 40 70 00 00 	mov    r14,QWORD PTR [rip+0x7040]        # 0x18000b050
   180004010:	48 8b 05 31 70 00 00 	mov    rax,QWORD PTR [rip+0x7031]        # 0x18000b048
   180004017:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   18000401b:	48 85 c0             	test   rax,rax
   18000401e:	74 16                	je     0x180004036
   180004020:	49 8d 8e 38 23 9e 00 	lea    rcx,[r14+0x9e2338]
   180004027:	ba 08 00 00 00       	mov    edx,0x8
   18000402c:	ff d0                	call   rax
   18000402e:	85 c0                	test   eax,eax
   180004030:	0f 84 0d 01 00 00    	je     0x180004143
   180004036:	49 8b 9e 38 23 9e 00 	mov    rbx,QWORD PTR [r14+0x9e2338]
   18000403d:	48 85 db             	test   rbx,rbx
   180004040:	0f 84 fd 00 00 00    	je     0x180004143
   180004046:	48 8b 05 fb 6f 00 00 	mov    rax,QWORD PTR [rip+0x6ffb]        # 0x18000b048
   18000404d:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   180004051:	48 85 c0             	test   rax,rax
   180004054:	74 12                	je     0x180004068
   180004056:	ba 01 00 00 00       	mov    edx,0x1
   18000405b:	48 89 d9             	mov    rcx,rbx
   18000405e:	ff d0                	call   rax
   180004060:	85 c0                	test   eax,eax
   180004062:	0f 84 db 00 00 00    	je     0x180004143
   180004068:	80 3b 72             	cmp    BYTE PTR [rbx],0x72
   18000406b:	0f 85 d2 00 00 00    	jne    0x180004143
   180004071:	b2 72                	mov    dl,0x72
   180004073:	b9 01 00 00 00       	mov    ecx,0x1
   180004078:	48 8d 05 e2 41 00 00 	lea    rax,[rip+0x41e2]        # 0x180008261
   18000407f:	90                   	nop
   180004080:	84 d2                	test   dl,dl
   180004082:	74 15                	je     0x180004099
   180004084:	0f b6 14 0b          	movzx  edx,BYTE PTR [rbx+rcx*1]
   180004088:	4c 8d 41 01          	lea    r8,[rcx+0x1]
   18000408c:	3a 14 01             	cmp    dl,BYTE PTR [rcx+rax*1]
   18000408f:	4c 89 c1             	mov    rcx,r8
   180004092:	74 ec                	je     0x180004080
   180004094:	e9 aa 00 00 00       	jmp    0x180004143
   180004099:	48 8b 05 a8 6f 00 00 	mov    rax,QWORD PTR [rip+0x6fa8]        # 0x18000b048
   1800040a0:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   1800040a4:	48 85 c0             	test   rax,rax
   1800040a7:	74 16                	je     0x1800040bf
   1800040a9:	49 8d 8e 18 48 9e 00 	lea    rcx,[r14+0x9e4818]
   1800040b0:	ba 08 00 00 00       	mov    edx,0x8
   1800040b5:	ff d0                	call   rax
   1800040b7:	85 c0                	test   eax,eax
   1800040b9:	0f 84 84 00 00 00    	je     0x180004143
   1800040bf:	49 8b 86 18 48 9e 00 	mov    rax,QWORD PTR [r14+0x9e4818]
   1800040c6:	48 85 c0             	test   rax,rax
   1800040c9:	0f 95 c1             	setne  cl
   1800040cc:	48 05 08 04 00 00    	add    rax,0x408
   1800040d2:	48 39 f8             	cmp    rax,rdi
   1800040d5:	0f 94 c0             	sete   al
   1800040d8:	20 c8                	and    al,cl
   1800040da:	3c 01                	cmp    al,0x1
   1800040dc:	75 65                	jne    0x180004143
   1800040de:	48 8b 05 63 6f 00 00 	mov    rax,QWORD PTR [rip+0x6f63]        # 0x18000b048
   1800040e5:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   1800040e9:	48 85 c0             	test   rax,rax
   1800040ec:	74 0e                	je     0x1800040fc
   1800040ee:	ba 28 01 00 00       	mov    edx,0x128
   1800040f3:	48 89 f1             	mov    rcx,rsi
   1800040f6:	ff d0                	call   rax
   1800040f8:	85 c0                	test   eax,eax
   1800040fa:	74 47                	je     0x180004143
   1800040fc:	80 3d b5 71 00 00 00 	cmp    BYTE PTR [rip+0x71b5],0x0        # 0x18000b2b8
   180004103:	75 09                	jne    0x18000410e
   180004105:	e8 d6 17 00 00       	call   0x1800058e0
   18000410a:	85 c0                	test   eax,eax
   18000410c:	74 24                	je     0x180004132
   18000410e:	48 c7 86 20 01 00 00 	mov    QWORD PTR [rsi+0x120],0x3
   180004115:	03 00 00 00 
   180004119:	80 3d 9c 71 00 00 00 	cmp    BYTE PTR [rip+0x719c],0x0        # 0x18000b2bc
   180004120:	75 21                	jne    0x180004143
   180004122:	c6 05 93 71 00 00 01 	mov    BYTE PTR [rip+0x7193],0x1        # 0x18000b2bc
   180004129:	48 8d 0d 94 5d 00 00 	lea    rcx,[rip+0x5d94]        # 0x180009ec4
   180004130:	eb 07                	jmp    0x180004139
   180004132:	48 8d 0d f3 5b 00 00 	lea    rcx,[rip+0x5bf3]        # 0x180009d2c
   180004139:	48 8b 05 08 6f 00 00 	mov    rax,QWORD PTR [rip+0x6f08]        # 0x18000b048
   180004140:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180004143:	90                   	nop
   180004144:	48 83 c4 28          	add    rsp,0x28
   180004148:	5b                   	pop    rbx
   180004149:	5f                   	pop    rdi
   18000414a:	5e                   	pop    rsi
   18000414b:	41 5e                	pop    r14
   18000414d:	c3                   	ret
   18000414e:	cc                   	int3
   18000414f:	cc                   	int3
   180004150:	41 57                	push   r15
   180004152:	41 56                	push   r14
   180004154:	56                   	push   rsi
   180004155:	57                   	push   rdi
   180004156:	55                   	push   rbp
   180004157:	53                   	push   rbx
   180004158:	48 83 ec 28          	sub    rsp,0x28
   18000415c:	48 8d 05 cd 76 00 00 	lea    rax,[rip+0x76cd]        # 0x18000b830
   180004163:	48 39 c2             	cmp    rdx,rax
   180004166:	75 33                	jne    0x18000419b
   180004168:	f6 05 fd 70 00 00 01 	test   BYTE PTR [rip+0x70fd],0x1        # 0x18000b26c
   18000416f:	74 2a                	je     0x18000419b
   180004171:	48 8d 15 b8 76 00 00 	lea    rdx,[rip+0x76b8]        # 0x18000b830
   180004178:	48 89 ce             	mov    rsi,rcx
   18000417b:	4c 89 c7             	mov    rdi,r8
   18000417e:	ff 15 fc 70 00 00    	call   QWORD PTR [rip+0x70fc]        # 0x18000b280
   180004184:	48 89 f1             	mov    rcx,rsi
   180004187:	48 89 fa             	mov    rdx,rdi
   18000418a:	48 83 c4 28          	add    rsp,0x28
   18000418e:	5b                   	pop    rbx
   18000418f:	5d                   	pop    rbp
   180004190:	5f                   	pop    rdi
   180004191:	5e                   	pop    rsi
   180004192:	41 5e                	pop    r14
   180004194:	41 5f                	pop    r15
   180004196:	e9 b5 32 00 00       	jmp    0x180007450
   18000419b:	48 85 d2             	test   rdx,rdx
   18000419e:	0f 84 32 01 00 00    	je     0x1800042d6
   1800041a4:	48 8b 7c 24 58       	mov    rdi,QWORD PTR [rsp+0x58]
   1800041a9:	48 8b 05 98 6e 00 00 	mov    rax,QWORD PTR [rip+0x6e98]        # 0x18000b048
   1800041b0:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   1800041b4:	48 85 c0             	test   rax,rax
   1800041b7:	74 24                	je     0x1800041dd
   1800041b9:	48 89 d6             	mov    rsi,rdx
   1800041bc:	ba 40 01 00 00       	mov    edx,0x140
   1800041c1:	48 89 cb             	mov    rbx,rcx
   1800041c4:	48 89 f1             	mov    rcx,rsi
   1800041c7:	4d 89 c6             	mov    r14,r8
   1800041ca:	ff d0                	call   rax
   1800041cc:	48 89 f2             	mov    rdx,rsi
   1800041cf:	48 89 d9             	mov    rcx,rbx
   1800041d2:	4d 89 f0             	mov    r8,r14
   1800041d5:	85 c0                	test   eax,eax
   1800041d7:	0f 84 f9 00 00 00    	je     0x1800042d6
   1800041dd:	83 ba 2c 01 00 00 01 	cmp    DWORD PTR [rdx+0x12c],0x1
   1800041e4:	0f 85 ec 00 00 00    	jne    0x1800042d6
   1800041ea:	8b 82 20 01 00 00    	mov    eax,DWORD PTR [rdx+0x120]
   1800041f0:	83 f8 03             	cmp    eax,0x3
   1800041f3:	0f 84 f3 00 00 00    	je     0x1800042ec
   1800041f9:	85 c0                	test   eax,eax
   1800041fb:	0f 85 d5 00 00 00    	jne    0x1800042d6
   180004201:	48 85 c9             	test   rcx,rcx
   180004204:	0f 84 cc 00 00 00    	je     0x1800042d6
   18000420a:	48 8b 05 37 6e 00 00 	mov    rax,QWORD PTR [rip+0x6e37]        # 0x18000b048
   180004211:	4c 8b 48 60          	mov    r9,QWORD PTR [rax+0x60]
   180004215:	4d 85 c9             	test   r9,r9
   180004218:	74 2c                	je     0x180004246
   18000421a:	48 8d 81 28 d4 00 00 	lea    rax,[rcx+0xd428]
   180004221:	48 89 d6             	mov    rsi,rdx
   180004224:	ba 08 00 00 00       	mov    edx,0x8
   180004229:	48 89 cb             	mov    rbx,rcx
   18000422c:	48 89 c1             	mov    rcx,rax
   18000422f:	4d 89 c6             	mov    r14,r8
   180004232:	41 ff d1             	call   r9
   180004235:	48 89 f2             	mov    rdx,rsi
   180004238:	48 89 d9             	mov    rcx,rbx
   18000423b:	4d 89 f0             	mov    r8,r14
   18000423e:	85 c0                	test   eax,eax
   180004240:	0f 84 90 00 00 00    	je     0x1800042d6
   180004246:	48 8b b1 28 d4 00 00 	mov    rsi,QWORD PTR [rcx+0xd428]
   18000424d:	48 85 f6             	test   rsi,rsi
   180004250:	0f 84 80 00 00 00    	je     0x1800042d6
   180004256:	48 8b 05 eb 6d 00 00 	mov    rax,QWORD PTR [rip+0x6deb]        # 0x18000b048
   18000425d:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   180004261:	48 85 c0             	test   rax,rax
   180004264:	74 20                	je     0x180004286
   180004266:	48 89 d3             	mov    rbx,rdx
   180004269:	ba 01 00 00 00       	mov    edx,0x1
   18000426e:	49 89 ce             	mov    r14,rcx
   180004271:	48 89 f1             	mov    rcx,rsi
   180004274:	4d 89 c7             	mov    r15,r8
   180004277:	ff d0                	call   rax
   180004279:	48 89 da             	mov    rdx,rbx
   18000427c:	4c 89 f1             	mov    rcx,r14
   18000427f:	4d 89 f8             	mov    r8,r15
   180004282:	85 c0                	test   eax,eax
   180004284:	74 50                	je     0x1800042d6
   180004286:	80 3e 72             	cmp    BYTE PTR [rsi],0x72
   180004289:	75 4b                	jne    0x1800042d6
   18000428b:	41 b2 72             	mov    r10b,0x72
   18000428e:	41 b9 01 00 00 00    	mov    r9d,0x1
   180004294:	48 8d 05 c6 3f 00 00 	lea    rax,[rip+0x3fc6]        # 0x180008261
   18000429b:	45 84 d2             	test   r10b,r10b
   18000429e:	74 14                	je     0x1800042b4
   1800042a0:	46 0f b6 14 0e       	movzx  r10d,BYTE PTR [rsi+r9*1]
   1800042a5:	4d 8d 59 01          	lea    r11,[r9+0x1]
   1800042a9:	45 3a 14 01          	cmp    r10b,BYTE PTR [r9+rax*1]
   1800042ad:	4d 89 d9             	mov    r9,r11
   1800042b0:	74 e9                	je     0x18000429b
   1800042b2:	eb 22                	jmp    0x1800042d6
   1800042b4:	48 8b 05 95 6d 00 00 	mov    rax,QWORD PTR [rip+0x6d95]        # 0x18000b050
   1800042bb:	4c 8d 88 ae 43 3c 00 	lea    r9,[rax+0x3c43ae]
   1800042c2:	49 39 f9             	cmp    r9,rdi
   1800042c5:	74 25                	je     0x1800042ec
   1800042c7:	48 05 16 a6 2d 00    	add    rax,0x2da616
   1800042cd:	48 39 f8             	cmp    rax,rdi
   1800042d0:	0f 84 83 01 00 00    	je     0x180004459
   1800042d6:	48 8b 05 a3 6f 00 00 	mov    rax,QWORD PTR [rip+0x6fa3]        # 0x18000b280
   1800042dd:	48 83 c4 28          	add    rsp,0x28
   1800042e1:	5b                   	pop    rbx
   1800042e2:	5d                   	pop    rbp
   1800042e3:	5f                   	pop    rdi
   1800042e4:	5e                   	pop    rsi
   1800042e5:	41 5e                	pop    r14
   1800042e7:	41 5f                	pop    r15
   1800042e9:	48 ff e0             	rex.W jmp rax
   1800042ec:	48 89 d3             	mov    rbx,rdx
   1800042ef:	48 89 cf             	mov    rdi,rcx
   1800042f2:	4c 89 c6             	mov    rsi,r8
   1800042f5:	45 31 f6             	xor    r14d,r14d
   1800042f8:	48 8b 05 49 6d 00 00 	mov    rax,QWORD PTR [rip+0x6d49]        # 0x18000b048
   1800042ff:	ba c0 20 00 00       	mov    edx,0x20c0
   180004304:	48 89 d9             	mov    rcx,rbx
   180004307:	ff 50 60             	call   QWORD PTR [rax+0x60]
   18000430a:	85 c0                	test   eax,eax
   18000430c:	0f 84 a2 00 00 00    	je     0x1800043b4
   180004312:	48 89 da             	mov    rdx,rbx
   180004315:	8b ab 20 01 00 00    	mov    ebp,DWORD PTR [rbx+0x120]
   18000431b:	85 ed                	test   ebp,ebp
   18000431d:	0f 94 c0             	sete   al
   180004320:	41 20 c6             	and    r14b,al
   180004323:	41 80 fe 01          	cmp    r14b,0x1
   180004327:	75 27                	jne    0x180004350
   180004329:	48 c7 82 20 01 00 00 	mov    QWORD PTR [rdx+0x120],0x3
   180004330:	03 00 00 00 
   180004334:	48 8b 05 0d 6d 00 00 	mov    rax,QWORD PTR [rip+0x6d0d]        # 0x18000b048
   18000433b:	48 8d 0d 4d 57 00 00 	lea    rcx,[rip+0x574d]        # 0x180009a8f
   180004342:	48 89 d3             	mov    rbx,rdx
   180004345:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180004348:	48 89 da             	mov    rdx,rbx
   18000434b:	bd 03 00 00 00       	mov    ebp,0x3
   180004350:	48 8d 1d 99 95 00 00 	lea    rbx,[rip+0x9599]        # 0x18000d8f0
   180004357:	41 b8 c0 20 00 00    	mov    r8d,0x20c0
   18000435d:	48 89 d9             	mov    rcx,rbx
   180004360:	e8 9b cc ff ff       	call   0x180001000
   180004365:	48 c7 05 a0 96 00 00 	mov    QWORD PTR [rip+0x96a0],0x0        # 0x18000da10
   18000436c:	00 00 00 00 
   180004370:	48 89 f9             	mov    rcx,rdi
   180004373:	48 89 da             	mov    rdx,rbx
   180004376:	49 89 f0             	mov    r8,rsi
   180004379:	ff 15 01 6f 00 00    	call   QWORD PTR [rip+0x6f01]        # 0x18000b280
   18000437f:	48 89 f9             	mov    rcx,rdi
   180004382:	48 89 f2             	mov    rdx,rsi
   180004385:	e8 c6 30 00 00       	call   0x180007450
   18000438a:	85 ed                	test   ebp,ebp
   18000438c:	75 3b                	jne    0x1800043c9
   18000438e:	f6 05 1b b6 00 00 01 	test   BYTE PTR [rip+0xb61b],0x1        # 0x18000f9b0
   180004395:	75 32                	jne    0x1800043c9
   180004397:	c6 05 12 b6 00 00 01 	mov    BYTE PTR [rip+0xb612],0x1        # 0x18000f9b0
   18000439e:	48 8b 05 a3 6c 00 00 	mov    rax,QWORD PTR [rip+0x6ca3]        # 0x18000b048
   1800043a5:	48 8d 0d b0 5b 00 00 	lea    rcx,[rip+0x5bb0]        # 0x180009f5c
   1800043ac:	ff 50 38             	call   QWORD PTR [rax+0x38]
   1800043af:	e9 97 00 00 00       	jmp    0x18000444b
   1800043b4:	48 8b 05 c5 6e 00 00 	mov    rax,QWORD PTR [rip+0x6ec5]        # 0x18000b280
   1800043bb:	48 89 f9             	mov    rcx,rdi
   1800043be:	48 89 da             	mov    rdx,rbx
   1800043c1:	49 89 f0             	mov    r8,rsi
   1800043c4:	e9 14 ff ff ff       	jmp    0x1800042dd
   1800043c9:	83 fd 03             	cmp    ebp,0x3
   1800043cc:	75 7d                	jne    0x18000444b
   1800043ce:	f6 05 df b5 00 00 01 	test   BYTE PTR [rip+0xb5df],0x1        # 0x18000f9b4
   1800043d5:	75 74                	jne    0x18000444b
   1800043d7:	c6 05 d6 b5 00 00 01 	mov    BYTE PTR [rip+0xb5d6],0x1        # 0x18000f9b4
   1800043de:	48 8b 05 63 6c 00 00 	mov    rax,QWORD PTR [rip+0x6c63]        # 0x18000b048
   1800043e5:	f3 0f 10 05 a3 41 00 	movss  xmm0,DWORD PTR [rip+0x41a3]        # 0x180008590
   1800043ec:	00 
   1800043ed:	f3 0f 10 0d 1f 6c 00 	movss  xmm1,DWORD PTR [rip+0x6c1f]        # 0x18000b014
   1800043f4:	00 
   1800043f5:	f3 0f 59 c8          	mulss  xmm1,xmm0
   1800043f9:	f3 0f 5a e1          	cvtss2sd xmm4,xmm1
   1800043fd:	f3 0f 10 0d 0b 6c 00 	movss  xmm1,DWORD PTR [rip+0x6c0b]        # 0x18000b010
   180004404:	00 
   180004405:	f3 0f 59 c8          	mulss  xmm1,xmm0
   180004409:	f3 0f 5a d9          	cvtss2sd xmm3,xmm1
   18000440d:	f3 0f 10 0d f7 6b 00 	movss  xmm1,DWORD PTR [rip+0x6bf7]        # 0x18000b00c
   180004414:	00 
   180004415:	f3 0f 59 c8          	mulss  xmm1,xmm0
   180004419:	f3 0f 5a d1          	cvtss2sd xmm2,xmm1
   18000441d:	f3 0f 59 05 e3 6b 00 	mulss  xmm0,DWORD PTR [rip+0x6be3]        # 0x18000b008
   180004424:	00 
   180004425:	0f 57 c9             	xorps  xmm1,xmm1
   180004428:	f3 0f 5a c8          	cvtss2sd xmm1,xmm0
   18000442c:	f2 0f 11 64 24 20    	movsd  QWORD PTR [rsp+0x20],xmm4
   180004432:	48 8d 0d 6f 4d 00 00 	lea    rcx,[rip+0x4d6f]        # 0x1800091a8
   180004439:	66 48 0f 7e ca       	movq   rdx,xmm1
   18000443e:	66 49 0f 7e d0       	movq   r8,xmm2
   180004443:	66 49 0f 7e d9       	movq   r9,xmm3
   180004448:	ff 50 38             	call   QWORD PTR [rax+0x38]
   18000444b:	90                   	nop
   18000444c:	48 83 c4 28          	add    rsp,0x28
   180004450:	5b                   	pop    rbx
   180004451:	5d                   	pop    rbp
   180004452:	5f                   	pop    rdi
   180004453:	5e                   	pop    rsi
   180004454:	41 5e                	pop    r14
   180004456:	41 5f                	pop    r15
   180004458:	c3                   	ret
   180004459:	48 89 d3             	mov    rbx,rdx
   18000445c:	48 89 cf             	mov    rdi,rcx
   18000445f:	4c 89 c6             	mov    rsi,r8
   180004462:	41 b6 01             	mov    r14b,0x1
   180004465:	e9 8e fe ff ff       	jmp    0x1800042f8
   18000446a:	cc                   	int3
   18000446b:	cc                   	int3
   18000446c:	cc                   	int3
   18000446d:	cc                   	int3
   18000446e:	cc                   	int3
   18000446f:	cc                   	int3
   180004470:	56                   	push   rsi
   180004471:	57                   	push   rdi
   180004472:	48 83 ec 28          	sub    rsp,0x28
   180004476:	48 89 d6             	mov    rsi,rdx
   180004479:	48 89 cf             	mov    rdi,rcx
   18000447c:	48 8d 05 ad 73 00 00 	lea    rax,[rip+0x73ad]        # 0x18000b830
   180004483:	48 39 c2             	cmp    rdx,rax
   180004486:	75 2a                	jne    0x1800044b2
   180004488:	f6 05 dd 6d 00 00 01 	test   BYTE PTR [rip+0x6ddd],0x1        # 0x18000b26c
   18000448f:	74 21                	je     0x1800044b2
   180004491:	48 89 f9             	mov    rcx,rdi
   180004494:	e8 f7 33 00 00       	call   0x180007890
   180004499:	48 85 c0             	test   rax,rax
   18000449c:	74 49                	je     0x1800044e7
   18000449e:	48 8b 40 58          	mov    rax,QWORD PTR [rax+0x58]
   1800044a2:	48 85 c0             	test   rax,rax
   1800044a5:	74 40                	je     0x1800044e7
   1800044a7:	48 83 c0 26          	add    rax,0x26
   1800044ab:	48 83 c4 28          	add    rsp,0x28
   1800044af:	5f                   	pop    rdi
   1800044b0:	5e                   	pop    rsi
   1800044b1:	c3                   	ret
   1800044b2:	48 85 f6             	test   rsi,rsi
   1800044b5:	74 30                	je     0x1800044e7
   1800044b7:	48 8b 05 8a 6b 00 00 	mov    rax,QWORD PTR [rip+0x6b8a]        # 0x18000b048
   1800044be:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   1800044c2:	48 85 c0             	test   rax,rax
   1800044c5:	74 0e                	je     0x1800044d5
   1800044c7:	ba 30 01 00 00       	mov    edx,0x130
   1800044cc:	48 89 f1             	mov    rcx,rsi
   1800044cf:	ff d0                	call   rax
   1800044d1:	85 c0                	test   eax,eax
   1800044d3:	74 12                	je     0x1800044e7
   1800044d5:	83 be 2c 01 00 00 01 	cmp    DWORD PTR [rsi+0x12c],0x1
   1800044dc:	75 09                	jne    0x1800044e7
   1800044de:	83 be 20 01 00 00 03 	cmp    DWORD PTR [rsi+0x120],0x3
   1800044e5:	74 aa                	je     0x180004491
   1800044e7:	48 8b 05 9a 6d 00 00 	mov    rax,QWORD PTR [rip+0x6d9a]        # 0x18000b288
   1800044ee:	48 89 f9             	mov    rcx,rdi
   1800044f1:	48 89 f2             	mov    rdx,rsi
   1800044f4:	48 83 c4 28          	add    rsp,0x28
   1800044f8:	5f                   	pop    rdi
   1800044f9:	5e                   	pop    rsi
   1800044fa:	48 ff e0             	rex.W jmp rax
   1800044fd:	cc                   	int3
   1800044fe:	cc                   	int3
   1800044ff:	cc                   	int3
   180004500:	56                   	push   rsi
   180004501:	57                   	push   rdi
   180004502:	48 83 ec 28          	sub    rsp,0x28
   180004506:	48 85 d2             	test   rdx,rdx
   180004509:	74 2a                	je     0x180004535
   18000450b:	48 89 d6             	mov    rsi,rdx
   18000450e:	48 89 cf             	mov    rdi,rcx
   180004511:	48 8d 05 18 73 00 00 	lea    rax,[rip+0x7318]        # 0x18000b830
   180004518:	48 39 c2             	cmp    rdx,rax
   18000451b:	75 21                	jne    0x18000453e
   18000451d:	f6 05 48 6d 00 00 01 	test   BYTE PTR [rip+0x6d48],0x1        # 0x18000b26c
   180004524:	74 18                	je     0x18000453e
   180004526:	48 89 f9             	mov    rcx,rdi
   180004529:	e8 62 33 00 00       	call   0x180007890
   18000452e:	48 85 c0             	test   rax,rax
   180004531:	75 04                	jne    0x180004537
   180004533:	eb 39                	jmp    0x18000456e
   180004535:	31 c0                	xor    eax,eax
   180004537:	48 83 c4 28          	add    rsp,0x28
   18000453b:	5f                   	pop    rdi
   18000453c:	5e                   	pop    rsi
   18000453d:	c3                   	ret
   18000453e:	48 8b 05 03 6b 00 00 	mov    rax,QWORD PTR [rip+0x6b03]        # 0x18000b048
   180004545:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   180004549:	48 85 c0             	test   rax,rax
   18000454c:	74 0e                	je     0x18000455c
   18000454e:	ba 30 01 00 00       	mov    edx,0x130
   180004553:	48 89 f1             	mov    rcx,rsi
   180004556:	ff d0                	call   rax
   180004558:	85 c0                	test   eax,eax
   18000455a:	74 12                	je     0x18000456e
   18000455c:	83 be 2c 01 00 00 01 	cmp    DWORD PTR [rsi+0x12c],0x1
   180004563:	75 09                	jne    0x18000456e
   180004565:	83 be 20 01 00 00 03 	cmp    DWORD PTR [rsi+0x120],0x3
   18000456c:	74 b8                	je     0x180004526
   18000456e:	48 8b 05 1b 6d 00 00 	mov    rax,QWORD PTR [rip+0x6d1b]        # 0x18000b290
   180004575:	48 89 f9             	mov    rcx,rdi
   180004578:	48 89 f2             	mov    rdx,rsi
   18000457b:	48 83 c4 28          	add    rsp,0x28
   18000457f:	5f                   	pop    rdi
   180004580:	5e                   	pop    rsi
   180004581:	48 ff e0             	rex.W jmp rax
   180004584:	cc                   	int3
   180004585:	cc                   	int3
   180004586:	cc                   	int3
   180004587:	cc                   	int3
   180004588:	cc                   	int3
   180004589:	cc                   	int3
   18000458a:	cc                   	int3
   18000458b:	cc                   	int3
   18000458c:	cc                   	int3
   18000458d:	cc                   	int3
   18000458e:	cc                   	int3
   18000458f:	cc                   	int3
   180004590:	41 56                	push   r14
   180004592:	56                   	push   rsi
   180004593:	57                   	push   rdi
   180004594:	53                   	push   rbx
   180004595:	48 83 ec 28          	sub    rsp,0x28
   180004599:	48 89 d6             	mov    rsi,rdx
   18000459c:	48 89 cf             	mov    rdi,rcx
   18000459f:	48 85 d2             	test   rdx,rdx
   1800045a2:	0f 84 c5 00 00 00    	je     0x18000466d
   1800045a8:	48 8b 05 99 6a 00 00 	mov    rax,QWORD PTR [rip+0x6a99]        # 0x18000b048
   1800045af:	ba d8 05 00 00       	mov    edx,0x5d8
   1800045b4:	48 89 f1             	mov    rcx,rsi
   1800045b7:	ff 50 60             	call   QWORD PTR [rax+0x60]
   1800045ba:	85 c0                	test   eax,eax
   1800045bc:	0f 84 ab 00 00 00    	je     0x18000466d
   1800045c2:	48 8b 9e d0 05 00 00 	mov    rbx,QWORD PTR [rsi+0x5d0]
   1800045c9:	48 85 db             	test   rbx,rbx
   1800045cc:	0f 84 9b 00 00 00    	je     0x18000466d
   1800045d2:	48 8b 05 6f 6a 00 00 	mov    rax,QWORD PTR [rip+0x6a6f]        # 0x18000b048
   1800045d9:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   1800045dd:	48 85 c0             	test   rax,rax
   1800045e0:	74 0e                	je     0x1800045f0
   1800045e2:	ba 30 01 00 00       	mov    edx,0x130
   1800045e7:	48 89 d9             	mov    rcx,rbx
   1800045ea:	ff d0                	call   rax
   1800045ec:	85 c0                	test   eax,eax
   1800045ee:	74 7d                	je     0x18000466d
   1800045f0:	83 bb 2c 01 00 00 01 	cmp    DWORD PTR [rbx+0x12c],0x1
   1800045f7:	75 74                	jne    0x18000466d
   1800045f9:	83 bb 20 01 00 00 03 	cmp    DWORD PTR [rbx+0x120],0x3
   180004600:	75 6b                	jne    0x18000466d
   180004602:	48 8b 05 3f 6a 00 00 	mov    rax,QWORD PTR [rip+0x6a3f]        # 0x18000b048
   180004609:	ba c0 20 00 00       	mov    edx,0x20c0
   18000460e:	48 89 d9             	mov    rcx,rbx
   180004611:	ff 50 60             	call   QWORD PTR [rax+0x60]
   180004614:	85 c0                	test   eax,eax
   180004616:	74 55                	je     0x18000466d
   180004618:	4c 8d 35 11 72 00 00 	lea    r14,[rip+0x7211]        # 0x18000b830
   18000461f:	41 b8 c0 20 00 00    	mov    r8d,0x20c0
   180004625:	4c 89 f1             	mov    rcx,r14
   180004628:	48 89 da             	mov    rdx,rbx
   18000462b:	e8 d0 c9 ff ff       	call   0x180001000
   180004630:	48 c7 05 15 73 00 00 	mov    QWORD PTR [rip+0x7315],0x0        # 0x18000b950
   180004637:	00 00 00 00 
   18000463b:	4c 89 b6 d0 05 00 00 	mov    QWORD PTR [rsi+0x5d0],r14
   180004642:	c6 05 23 6c 00 00 01 	mov    BYTE PTR [rip+0x6c23],0x1        # 0x18000b26c
   180004649:	48 89 f9             	mov    rcx,rdi
   18000464c:	48 89 f2             	mov    rdx,rsi
   18000464f:	ff 15 43 6c 00 00    	call   QWORD PTR [rip+0x6c43]        # 0x18000b298
   180004655:	c6 05 10 6c 00 00 00 	mov    BYTE PTR [rip+0x6c10],0x0        # 0x18000b26c
   18000465c:	48 89 9e d0 05 00 00 	mov    QWORD PTR [rsi+0x5d0],rbx
   180004663:	48 83 c4 28          	add    rsp,0x28
   180004667:	5b                   	pop    rbx
   180004668:	5f                   	pop    rdi
   180004669:	5e                   	pop    rsi
   18000466a:	41 5e                	pop    r14
   18000466c:	c3                   	ret
   18000466d:	48 8b 05 24 6c 00 00 	mov    rax,QWORD PTR [rip+0x6c24]        # 0x18000b298
   180004674:	48 89 f9             	mov    rcx,rdi
   180004677:	48 89 f2             	mov    rdx,rsi
   18000467a:	48 83 c4 28          	add    rsp,0x28
   18000467e:	5b                   	pop    rbx
   18000467f:	5f                   	pop    rdi
   180004680:	5e                   	pop    rsi
   180004681:	41 5e                	pop    r14
   180004683:	48 ff e0             	rex.W jmp rax
   180004686:	cc                   	int3
   180004687:	cc                   	int3
   180004688:	cc                   	int3
   180004689:	cc                   	int3
   18000468a:	cc                   	int3
   18000468b:	cc                   	int3
   18000468c:	cc                   	int3
   18000468d:	cc                   	int3
   18000468e:	cc                   	int3
   18000468f:	cc                   	int3
   180004690:	41 57                	push   r15
   180004692:	41 56                	push   r14
   180004694:	41 54                	push   r12
   180004696:	56                   	push   rsi
   180004697:	57                   	push   rdi
   180004698:	53                   	push   rbx
   180004699:	48 83 ec 68          	sub    rsp,0x68
   18000469d:	44 0f 29 4c 24 50    	movaps XMMWORD PTR [rsp+0x50],xmm9
   1800046a3:	44 0f 29 44 24 40    	movaps XMMWORD PTR [rsp+0x40],xmm8
   1800046a9:	0f 29 7c 24 30       	movaps XMMWORD PTR [rsp+0x30],xmm7
   1800046ae:	0f 29 74 24 20       	movaps XMMWORD PTR [rsp+0x20],xmm6
   1800046b3:	48 85 c9             	test   rcx,rcx
   1800046b6:	0f 84 3e 02 00 00    	je     0x1800048fa
   1800046bc:	e8 9f 34 00 00       	call   0x180007b60
   1800046c1:	85 c0                	test   eax,eax
   1800046c3:	0f 84 31 02 00 00    	je     0x1800048fa
   1800046c9:	48 8b 05 78 69 00 00 	mov    rax,QWORD PTR [rip+0x6978]        # 0x18000b048
   1800046d0:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   1800046d4:	48 85 c0             	test   rax,rax
   1800046d7:	74 1b                	je     0x1800046f4
   1800046d9:	48 89 d7             	mov    rdi,rdx
   1800046dc:	ba 30 0a 00 00       	mov    edx,0xa30
   1800046e1:	48 89 ce             	mov    rsi,rcx
   1800046e4:	ff d0                	call   rax
   1800046e6:	48 89 fa             	mov    rdx,rdi
   1800046e9:	48 89 f1             	mov    rcx,rsi
   1800046ec:	85 c0                	test   eax,eax
   1800046ee:	0f 84 06 02 00 00    	je     0x1800048fa
   1800046f4:	48 85 d2             	test   rdx,rdx
   1800046f7:	0f 84 fd 01 00 00    	je     0x1800048fa
   1800046fd:	83 b9 58 02 00 00 01 	cmp    DWORD PTR [rcx+0x258],0x1
   180004704:	0f 85 f0 01 00 00    	jne    0x1800048fa
   18000470a:	48 8b 05 37 69 00 00 	mov    rax,QWORD PTR [rip+0x6937]        # 0x18000b048
   180004711:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   180004715:	48 85 c0             	test   rax,rax
   180004718:	74 1e                	je     0x180004738
   18000471a:	48 89 d6             	mov    rsi,rdx
   18000471d:	ba 30 01 00 00       	mov    edx,0x130
   180004722:	48 89 cf             	mov    rdi,rcx
   180004725:	48 89 f1             	mov    rcx,rsi
   180004728:	ff d0                	call   rax
   18000472a:	48 89 f2             	mov    rdx,rsi
   18000472d:	48 89 f9             	mov    rcx,rdi
   180004730:	85 c0                	test   eax,eax
   180004732:	0f 84 c2 01 00 00    	je     0x1800048fa
   180004738:	83 ba 2c 01 00 00 01 	cmp    DWORD PTR [rdx+0x12c],0x1
   18000473f:	0f 85 b5 01 00 00    	jne    0x1800048fa
   180004745:	83 ba 20 01 00 00 03 	cmp    DWORD PTR [rdx+0x120],0x3
   18000474c:	0f 85 a8 01 00 00    	jne    0x1800048fa
   180004752:	f6 05 8b b2 00 00 01 	test   BYTE PTR [rip+0xb28b],0x1        # 0x18000f9e4
   180004759:	0f 85 9b 01 00 00    	jne    0x1800048fa
   18000475f:	80 3d 82 b2 00 00 00 	cmp    BYTE PTR [rip+0xb282],0x0        # 0x18000f9e8
   180004766:	75 28                	jne    0x180004790
   180004768:	c6 05 79 b2 00 00 01 	mov    BYTE PTR [rip+0xb279],0x1        # 0x18000f9e8
   18000476f:	4c 8b 05 d2 68 00 00 	mov    r8,QWORD PTR [rip+0x68d2]        # 0x18000b048
   180004776:	48 8d 05 e8 50 00 00 	lea    rax,[rip+0x50e8]        # 0x180009865
   18000477d:	48 89 ce             	mov    rsi,rcx
   180004780:	48 89 c1             	mov    rcx,rax
   180004783:	48 89 d7             	mov    rdi,rdx
   180004786:	41 ff 50 38          	call   QWORD PTR [r8+0x38]
   18000478a:	48 89 fa             	mov    rdx,rdi
   18000478d:	48 89 f1             	mov    rcx,rsi
   180004790:	80 3d 55 b2 00 00 00 	cmp    BYTE PTR [rip+0xb255],0x0        # 0x18000f9ec
   180004797:	75 28                	jne    0x1800047c1
   180004799:	c6 05 4c b2 00 00 01 	mov    BYTE PTR [rip+0xb24c],0x1        # 0x18000f9ec
   1800047a0:	4c 8b 05 a1 68 00 00 	mov    r8,QWORD PTR [rip+0x68a1]        # 0x18000b048
   1800047a7:	48 8d 05 1f 50 00 00 	lea    rax,[rip+0x501f]        # 0x1800097cd
   1800047ae:	48 89 ce             	mov    rsi,rcx
   1800047b1:	48 89 c1             	mov    rcx,rax
   1800047b4:	48 89 d7             	mov    rdi,rdx
   1800047b7:	41 ff 50 38          	call   QWORD PTR [r8+0x38]
   1800047bb:	48 89 fa             	mov    rdx,rdi
   1800047be:	48 89 f1             	mov    rcx,rsi
   1800047c1:	c6 05 1c b2 00 00 01 	mov    BYTE PTR [rip+0xb21c],0x1        # 0x18000f9e4
   1800047c8:	48 8b 05 41 6b 00 00 	mov    rax,QWORD PTR [rip+0x6b41]        # 0x18000b310
   1800047cf:	4c 8b 05 52 6b 00 00 	mov    r8,QWORD PTR [rip+0x6b52]        # 0x18000b328
   1800047d6:	4c 8b 0d 53 6b 00 00 	mov    r9,QWORD PTR [rip+0x6b53]        # 0x18000b330
   1800047dd:	4c 8b 15 74 6b 00 00 	mov    r10,QWORD PTR [rip+0x6b74]        # 0x18000b358
   1800047e4:	48 8b 99 b8 01 00 00 	mov    rbx,QWORD PTR [rcx+0x1b8]
   1800047eb:	48 89 81 b8 01 00 00 	mov    QWORD PTR [rcx+0x1b8],rax
   1800047f2:	4c 8b b1 d8 01 00 00 	mov    r14,QWORD PTR [rcx+0x1d8]
   1800047f9:	4c 89 81 d8 01 00 00 	mov    QWORD PTR [rcx+0x1d8],r8
   180004800:	4c 8b b9 f0 01 00 00 	mov    r15,QWORD PTR [rcx+0x1f0]
   180004807:	4c 89 89 f0 01 00 00 	mov    QWORD PTR [rcx+0x1f0],r9
   18000480e:	4c 8b a1 28 0a 00 00 	mov    r12,QWORD PTR [rcx+0xa28]
   180004815:	4c 89 91 28 0a 00 00 	mov    QWORD PTR [rcx+0xa28],r10
   18000481c:	48 8b 05 7d 6a 00 00 	mov    rax,QWORD PTR [rip+0x6a7d]        # 0x18000b2a0
   180004823:	0f 10 b1 a0 01 00 00 	movups xmm6,XMMWORD PTR [rcx+0x1a0]
   18000482a:	0f 28 05 cf 6a 00 00 	movaps xmm0,XMMWORD PTR [rip+0x6acf]        # 0x18000b300
   180004831:	0f 11 81 a0 01 00 00 	movups XMMWORD PTR [rcx+0x1a0],xmm0
   180004838:	0f 10 b9 c8 01 00 00 	movups xmm7,XMMWORD PTR [rcx+0x1c8]
   18000483f:	0f 10 05 d2 6a 00 00 	movups xmm0,XMMWORD PTR [rip+0x6ad2]        # 0x18000b318
   180004846:	0f 11 81 c8 01 00 00 	movups XMMWORD PTR [rcx+0x1c8],xmm0
   18000484d:	44 0f 10 81 08 0a 00 	movups xmm8,XMMWORD PTR [rcx+0xa08]
   180004854:	00 
   180004855:	0f 10 05 dc 6a 00 00 	movups xmm0,XMMWORD PTR [rip+0x6adc]        # 0x18000b338
   18000485c:	0f 11 81 08 0a 00 00 	movups XMMWORD PTR [rcx+0xa08],xmm0
   180004863:	44 0f 10 89 18 0a 00 	movups xmm9,XMMWORD PTR [rcx+0xa18]
   18000486a:	00 
   18000486b:	0f 10 05 d6 6a 00 00 	movups xmm0,XMMWORD PTR [rip+0x6ad6]        # 0x18000b348
   180004872:	0f 11 81 18 0a 00 00 	movups XMMWORD PTR [rcx+0xa18],xmm0
   180004879:	c7 82 20 01 00 00 00 	mov    DWORD PTR [rdx+0x120],0x0
   180004880:	00 00 00 
   180004883:	48 89 ce             	mov    rsi,rcx
   180004886:	48 89 d7             	mov    rdi,rdx
   180004889:	ff d0                	call   rax
   18000488b:	c7 87 20 01 00 00 03 	mov    DWORD PTR [rdi+0x120],0x3
   180004892:	00 00 00 
   180004895:	0f 11 b6 a0 01 00 00 	movups XMMWORD PTR [rsi+0x1a0],xmm6
   18000489c:	48 89 9e b8 01 00 00 	mov    QWORD PTR [rsi+0x1b8],rbx
   1800048a3:	0f 11 be c8 01 00 00 	movups XMMWORD PTR [rsi+0x1c8],xmm7
   1800048aa:	4c 89 b6 d8 01 00 00 	mov    QWORD PTR [rsi+0x1d8],r14
   1800048b1:	4c 89 be f0 01 00 00 	mov    QWORD PTR [rsi+0x1f0],r15
   1800048b8:	44 0f 11 86 08 0a 00 	movups XMMWORD PTR [rsi+0xa08],xmm8
   1800048bf:	00 
   1800048c0:	44 0f 11 8e 18 0a 00 	movups XMMWORD PTR [rsi+0xa18],xmm9
   1800048c7:	00 
   1800048c8:	4c 89 a6 28 0a 00 00 	mov    QWORD PTR [rsi+0xa28],r12
   1800048cf:	c6 05 0e b1 00 00 00 	mov    BYTE PTR [rip+0xb10e],0x0        # 0x18000f9e4
   1800048d6:	0f 28 74 24 20       	movaps xmm6,XMMWORD PTR [rsp+0x20]
   1800048db:	0f 28 7c 24 30       	movaps xmm7,XMMWORD PTR [rsp+0x30]
   1800048e0:	44 0f 28 44 24 40    	movaps xmm8,XMMWORD PTR [rsp+0x40]
   1800048e6:	44 0f 28 4c 24 50    	movaps xmm9,XMMWORD PTR [rsp+0x50]
   1800048ec:	48 83 c4 68          	add    rsp,0x68
   1800048f0:	5b                   	pop    rbx
   1800048f1:	5f                   	pop    rdi
   1800048f2:	5e                   	pop    rsi
   1800048f3:	41 5c                	pop    r12
   1800048f5:	41 5e                	pop    r14
   1800048f7:	41 5f                	pop    r15
   1800048f9:	c3                   	ret
   1800048fa:	48 8b 05 9f 69 00 00 	mov    rax,QWORD PTR [rip+0x699f]        # 0x18000b2a0
   180004901:	0f 28 74 24 20       	movaps xmm6,XMMWORD PTR [rsp+0x20]
   180004906:	0f 28 7c 24 30       	movaps xmm7,XMMWORD PTR [rsp+0x30]
   18000490b:	44 0f 28 44 24 40    	movaps xmm8,XMMWORD PTR [rsp+0x40]
   180004911:	44 0f 28 4c 24 50    	movaps xmm9,XMMWORD PTR [rsp+0x50]
   180004917:	48 83 c4 68          	add    rsp,0x68
   18000491b:	5b                   	pop    rbx
   18000491c:	5f                   	pop    rdi
   18000491d:	5e                   	pop    rsi
   18000491e:	41 5c                	pop    r12
   180004920:	41 5e                	pop    r14
   180004922:	41 5f                	pop    r15
   180004924:	48 ff e0             	rex.W jmp rax
   180004927:	cc                   	int3
   180004928:	cc                   	int3
   180004929:	cc                   	int3
   18000492a:	cc                   	int3
   18000492b:	cc                   	int3
   18000492c:	cc                   	int3
   18000492d:	cc                   	int3
   18000492e:	cc                   	int3
   18000492f:	cc                   	int3
   180004930:	41 57                	push   r15
   180004932:	41 56                	push   r14
   180004934:	41 55                	push   r13
   180004936:	41 54                	push   r12
   180004938:	56                   	push   rsi
   180004939:	57                   	push   rdi
   18000493a:	55                   	push   rbp
   18000493b:	53                   	push   rbx
   18000493c:	48 81 ec f8 00 00 00 	sub    rsp,0xf8
   180004943:	44 0f 29 8c 24 e0 00 	movaps XMMWORD PTR [rsp+0xe0],xmm9
   18000494a:	00 00 
   18000494c:	44 0f 29 84 24 d0 00 	movaps XMMWORD PTR [rsp+0xd0],xmm8
   180004953:	00 00 
   180004955:	0f 29 bc 24 c0 00 00 	movaps XMMWORD PTR [rsp+0xc0],xmm7
   18000495c:	00 
   18000495d:	0f 29 b4 24 b0 00 00 	movaps XMMWORD PTR [rsp+0xb0],xmm6
   180004964:	00 
   180004965:	48 89 ce             	mov    rsi,rcx
   180004968:	48 85 c9             	test   rcx,rcx
   18000496b:	0f 84 27 06 00 00    	je     0x180004f98
   180004971:	e8 ea 31 00 00       	call   0x180007b60
   180004976:	85 c0                	test   eax,eax
   180004978:	0f 84 1a 06 00 00    	je     0x180004f98
   18000497e:	f6 05 63 b0 00 00 01 	test   BYTE PTR [rip+0xb063],0x1        # 0x18000f9e8
   180004985:	0f 84 0d 06 00 00    	je     0x180004f98
   18000498b:	48 8b 05 b6 66 00 00 	mov    rax,QWORD PTR [rip+0x66b6]        # 0x18000b048
   180004992:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   180004996:	48 85 c0             	test   rax,rax
   180004999:	74 1e                	je     0x1800049b9
   18000499b:	48 89 d7             	mov    rdi,rdx
   18000499e:	ba 30 0a 00 00       	mov    edx,0xa30
   1800049a3:	48 89 f1             	mov    rcx,rsi
   1800049a6:	4c 89 c3             	mov    rbx,r8
   1800049a9:	ff d0                	call   rax
   1800049ab:	48 89 fa             	mov    rdx,rdi
   1800049ae:	49 89 d8             	mov    r8,rbx
   1800049b1:	85 c0                	test   eax,eax
   1800049b3:	0f 84 df 05 00 00    	je     0x180004f98
   1800049b9:	83 be 58 02 00 00 01 	cmp    DWORD PTR [rsi+0x258],0x1
   1800049c0:	0f 85 d2 05 00 00    	jne    0x180004f98
   1800049c6:	f6 05 17 b0 00 00 01 	test   BYTE PTR [rip+0xb017],0x1        # 0x18000f9e4
   1800049cd:	0f 85 c5 05 00 00    	jne    0x180004f98
   1800049d3:	80 3d 16 b0 00 00 00 	cmp    BYTE PTR [rip+0xb016],0x0        # 0x18000f9f0
   1800049da:	75 24                	jne    0x180004a00
   1800049dc:	c6 05 0d b0 00 00 01 	mov    BYTE PTR [rip+0xb00d],0x1        # 0x18000f9f0
   1800049e3:	48 8b 05 5e 66 00 00 	mov    rax,QWORD PTR [rip+0x665e]        # 0x18000b048
   1800049ea:	48 8d 0d 44 4e 00 00 	lea    rcx,[rip+0x4e44]        # 0x180009835
   1800049f1:	4c 89 c7             	mov    rdi,r8
   1800049f4:	48 89 d3             	mov    rbx,rdx
   1800049f7:	ff 50 38             	call   QWORD PTR [rax+0x38]
   1800049fa:	48 89 da             	mov    rdx,rbx
   1800049fd:	49 89 f8             	mov    r8,rdi
   180004a00:	48 85 d2             	test   rdx,rdx
   180004a03:	74 11                	je     0x180004a16
   180004a05:	48 8b 0a             	mov    rcx,QWORD PTR [rdx]
   180004a08:	48 85 c9             	test   rcx,rcx
   180004a0b:	74 09                	je     0x180004a16
   180004a0d:	48 8b 42 08          	mov    rax,QWORD PTR [rdx+0x8]
   180004a11:	48 29 c8             	sub    rax,rcx
   180004a14:	73 2d                	jae    0x180004a43
   180004a16:	31 c0                	xor    eax,eax
   180004a18:	4d 85 c0             	test   r8,r8
   180004a1b:	74 2f                	je     0x180004a4c
   180004a1d:	4d 8b 08             	mov    r9,QWORD PTR [r8]
   180004a20:	4d 85 c9             	test   r9,r9
   180004a23:	74 27                	je     0x180004a4c
   180004a25:	49 8b 48 08          	mov    rcx,QWORD PTR [r8+0x8]
   180004a29:	4c 29 c9             	sub    rcx,r9
   180004a2c:	72 1e                	jb     0x180004a4c
   180004a2e:	48 c1 f9 03          	sar    rcx,0x3
   180004a32:	48 39 c8             	cmp    rax,rcx
   180004a35:	48 0f 47 c8          	cmova  rcx,rax
   180004a39:	48 85 c9             	test   rcx,rcx
   180004a3c:	75 20                	jne    0x180004a5e
   180004a3e:	e9 55 05 00 00       	jmp    0x180004f98
   180004a43:	48 c1 f8 03          	sar    rax,0x3
   180004a47:	4d 85 c0             	test   r8,r8
   180004a4a:	75 d1                	jne    0x180004a1d
   180004a4c:	31 c9                	xor    ecx,ecx
   180004a4e:	48 39 c8             	cmp    rax,rcx
   180004a51:	48 0f 47 c8          	cmova  rcx,rax
   180004a55:	48 85 c9             	test   rcx,rcx
   180004a58:	0f 84 3a 05 00 00    	je     0x180004f98
   180004a5e:	4c 8b 15 93 af 00 00 	mov    r10,QWORD PTR [rip+0xaf93]        # 0x18000f9f8
   180004a65:	49 39 ca             	cmp    r10,rcx
   180004a68:	0f 83 c3 00 00 00    	jae    0x180004b31
   180004a6e:	48 8b 05 d3 65 00 00 	mov    rax,QWORD PTR [rip+0x65d3]        # 0x18000b048
   180004a75:	4c 8b 48 58          	mov    r9,QWORD PTR [rax+0x58]
   180004a79:	4d 85 c9             	test   r9,r9
   180004a7c:	0f 84 16 05 00 00    	je     0x180004f98
   180004a82:	4d 85 d2             	test   r10,r10
   180004a85:	b8 00 10 00 00       	mov    eax,0x1000
   180004a8a:	49 0f 45 c2          	cmovne rax,r10
   180004a8e:	66 90                	xchg   ax,ax
   180004a90:	48 89 c7             	mov    rdi,rax
   180004a93:	48 39 c8             	cmp    rax,rcx
   180004a96:	73 0d                	jae    0x180004aa5
   180004a98:	48 8d 04 3f          	lea    rax,[rdi+rdi*1]
   180004a9c:	48 81 ff 00 00 10 00 	cmp    rdi,0x100000
   180004aa3:	72 eb                	jb     0x180004a90
   180004aa5:	48 39 cf             	cmp    rdi,rcx
   180004aa8:	0f 82 ea 04 00 00    	jb     0x180004f98
   180004aae:	48 89 f8             	mov    rax,rdi
   180004ab1:	48 c1 e0 05          	shl    rax,0x5
   180004ab5:	48 8b 0d 94 65 00 00 	mov    rcx,QWORD PTR [rip+0x6594]        # 0x18000b050
   180004abc:	48 89 d3             	mov    rbx,rdx
   180004abf:	48 89 c2             	mov    rdx,rax
   180004ac2:	4d 89 c6             	mov    r14,r8
   180004ac5:	41 ff d1             	call   r9
   180004ac8:	48 89 da             	mov    rdx,rbx
   180004acb:	4d 89 f0             	mov    r8,r14
   180004ace:	48 85 c0             	test   rax,rax
   180004ad1:	0f 84 c1 04 00 00    	je     0x180004f98
   180004ad7:	48 89 05 22 af 00 00 	mov    QWORD PTR [rip+0xaf22],rax        # 0x18000fa00
   180004ade:	48 8d 0c f8          	lea    rcx,[rax+rdi*8]
   180004ae2:	48 89 0d 27 af 00 00 	mov    QWORD PTR [rip+0xaf27],rcx        # 0x18000fa10
   180004ae9:	48 89 f9             	mov    rcx,rdi
   180004aec:	48 c1 e1 04          	shl    rcx,0x4
   180004af0:	48 01 c1             	add    rcx,rax
   180004af3:	48 89 0d 26 af 00 00 	mov    QWORD PTR [rip+0xaf26],rcx        # 0x18000fa20
   180004afa:	48 8d 0c 7f          	lea    rcx,[rdi+rdi*2]
   180004afe:	48 8d 04 c8          	lea    rax,[rax+rcx*8]
   180004b02:	48 89 05 27 af 00 00 	mov    QWORD PTR [rip+0xaf27],rax        # 0x18000fa30
   180004b09:	48 89 3d e8 ae 00 00 	mov    QWORD PTR [rip+0xaee8],rdi        # 0x18000f9f8
   180004b10:	48 8b 05 31 65 00 00 	mov    rax,QWORD PTR [rip+0x6531]        # 0x18000b048
   180004b17:	48 8d 0d 3e 3e 00 00 	lea    rcx,[rip+0x3e3e]        # 0x18000895c
   180004b1e:	48 89 fa             	mov    rdx,rdi
   180004b21:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180004b24:	48 89 da             	mov    rdx,rbx
   180004b27:	4d 89 f0             	mov    r8,r14
   180004b2a:	4c 8b 15 c7 ae 00 00 	mov    r10,QWORD PTR [rip+0xaec7]        # 0x18000f9f8
   180004b31:	31 ff                	xor    edi,edi
   180004b33:	48 8b 1d d6 ae 00 00 	mov    rbx,QWORD PTR [rip+0xaed6]        # 0x18000fa10
   180004b3a:	4c 8b 1d bf ae 00 00 	mov    r11,QWORD PTR [rip+0xaebf]        # 0x18000fa00
   180004b41:	48 85 d2             	test   rdx,rdx
   180004b44:	74 32                	je     0x180004b78
   180004b46:	48 8b 02             	mov    rax,QWORD PTR [rdx]
   180004b49:	48 85 c0             	test   rax,rax
   180004b4c:	0f 84 eb 00 00 00    	je     0x180004c3d
   180004b52:	48 8b 4a 08          	mov    rcx,QWORD PTR [rdx+0x8]
   180004b56:	45 31 c9             	xor    r9d,r9d
   180004b59:	48 89 cd             	mov    rbp,rcx
   180004b5c:	48 29 c5             	sub    rbp,rax
   180004b5f:	0f 82 db 00 00 00    	jb     0x180004c40
   180004b65:	48 c1 fd 03          	sar    rbp,0x3
   180004b69:	4c 39 d5             	cmp    rbp,r10
   180004b6c:	76 15                	jbe    0x180004b83
   180004b6e:	4c 89 54 24 20       	mov    QWORD PTR [rsp+0x20],r10
   180004b73:	e9 14 01 00 00       	jmp    0x180004c8c
   180004b78:	4c 89 d0             	mov    rax,r10
   180004b7b:	45 31 c9             	xor    r9d,r9d
   180004b7e:	e9 c0 00 00 00       	jmp    0x180004c43
   180004b83:	48 39 c1             	cmp    rcx,rax
   180004b86:	0f 84 b1 00 00 00    	je     0x180004c3d
   180004b8c:	4c 89 54 24 20       	mov    QWORD PTR [rsp+0x20],r10
   180004b91:	45 31 ff             	xor    r15d,r15d
   180004b94:	48 c7 44 24 28 00 00 	mov    QWORD PTR [rsp+0x28],0x0
   180004b9b:	00 00 
   180004b9d:	45 31 c9             	xor    r9d,r9d
   180004ba0:	48 89 54 24 30       	mov    QWORD PTR [rsp+0x30],rdx
   180004ba5:	eb 12                	jmp    0x180004bb9
   180004ba7:	4b 8d 04 cb          	lea    rax,[r11+r9*8]
   180004bab:	49 ff c1             	inc    r9
   180004bae:	48 89 38             	mov    QWORD PTR [rax],rdi
   180004bb1:	49 ff c7             	inc    r15
   180004bb4:	4c 39 fd             	cmp    rbp,r15
   180004bb7:	74 6f                	je     0x180004c28
   180004bb9:	48 8b 02             	mov    rax,QWORD PTR [rdx]
   180004bbc:	4a 8b 3c f8          	mov    rdi,QWORD PTR [rax+r15*8]
   180004bc0:	48 85 ff             	test   rdi,rdi
   180004bc3:	74 e2                	je     0x180004ba7
   180004bc5:	48 8b 05 7c 64 00 00 	mov    rax,QWORD PTR [rip+0x647c]        # 0x18000b048
   180004bcc:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   180004bd0:	48 85 c0             	test   rax,rax
   180004bd3:	74 25                	je     0x180004bfa
   180004bd5:	ba 30 01 00 00       	mov    edx,0x130
   180004bda:	48 89 f9             	mov    rcx,rdi
   180004bdd:	4d 89 c4             	mov    r12,r8
   180004be0:	4d 89 cd             	mov    r13,r9
   180004be3:	4d 89 de             	mov    r14,r11
   180004be6:	ff d0                	call   rax
   180004be8:	4d 89 f3             	mov    r11,r14
   180004beb:	4d 89 e9             	mov    r9,r13
   180004bee:	48 8b 54 24 30       	mov    rdx,QWORD PTR [rsp+0x30]
   180004bf3:	4d 89 e0             	mov    r8,r12
   180004bf6:	85 c0                	test   eax,eax
   180004bf8:	74 ad                	je     0x180004ba7
   180004bfa:	83 bf 2c 01 00 00 01 	cmp    DWORD PTR [rdi+0x12c],0x1
   180004c01:	75 a4                	jne    0x180004ba7
   180004c03:	83 bf 20 01 00 00 03 	cmp    DWORD PTR [rdi+0x120],0x3
   180004c0a:	75 9b                	jne    0x180004ba7
   180004c0c:	48 8b 4c 24 28       	mov    rcx,QWORD PTR [rsp+0x28]
   180004c11:	48 8d 04 cb          	lea    rax,[rbx+rcx*8]
   180004c15:	48 ff c1             	inc    rcx
   180004c18:	48 89 4c 24 28       	mov    QWORD PTR [rsp+0x28],rcx
   180004c1d:	48 89 38             	mov    QWORD PTR [rax],rdi
   180004c20:	49 ff c7             	inc    r15
   180004c23:	4c 39 fd             	cmp    rbp,r15
   180004c26:	75 91                	jne    0x180004bb9
   180004c28:	48 8b 05 c9 ad 00 00 	mov    rax,QWORD PTR [rip+0xadc9]        # 0x18000f9f8
   180004c2f:	4c 8b 54 24 20       	mov    r10,QWORD PTR [rsp+0x20]
   180004c34:	31 ff                	xor    edi,edi
   180004c36:	4c 8b 74 24 28       	mov    r14,QWORD PTR [rsp+0x28]
   180004c3b:	eb 09                	jmp    0x180004c46
   180004c3d:	45 31 c9             	xor    r9d,r9d
   180004c40:	4c 89 d0             	mov    rax,r10
   180004c43:	45 31 f6             	xor    r14d,r14d
   180004c46:	4c 89 9c 24 98 00 00 	mov    QWORD PTR [rsp+0x98],r11
   180004c4d:	00 
   180004c4e:	4b 8d 0c cb          	lea    rcx,[r11+r9*8]
   180004c52:	48 89 8c 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],rcx
   180004c59:	00 
   180004c5a:	4b 8d 0c d3          	lea    rcx,[r11+r10*8]
   180004c5e:	48 89 8c 24 a8 00 00 	mov    QWORD PTR [rsp+0xa8],rcx
   180004c65:	00 
   180004c66:	48 89 5c 24 50       	mov    QWORD PTR [rsp+0x50],rbx
   180004c6b:	4e 8d 1c f3          	lea    r11,[rbx+r14*8]
   180004c6f:	4c 89 5c 24 58       	mov    QWORD PTR [rsp+0x58],r11
   180004c74:	4a 8d 0c d3          	lea    rcx,[rbx+r10*8]
   180004c78:	48 89 4c 24 60       	mov    QWORD PTR [rsp+0x60],rcx
   180004c7d:	49 83 fe 01          	cmp    r14,0x1
   180004c81:	83 d7 01             	adc    edi,0x1
   180004c84:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
   180004c89:	41 89 f9             	mov    r9d,edi
   180004c8c:	4c 8b 3d 9d ad 00 00 	mov    r15,QWORD PTR [rip+0xad9d]        # 0x18000fa30
   180004c93:	4c 8b 25 86 ad 00 00 	mov    r12,QWORD PTR [rip+0xad86]        # 0x18000fa20
   180004c9a:	4d 85 c0             	test   r8,r8
   180004c9d:	4c 89 5c 24 78       	mov    QWORD PTR [rsp+0x78],r11
   180004ca2:	74 18                	je     0x180004cbc
   180004ca4:	49 8b 00             	mov    rax,QWORD PTR [r8]
   180004ca7:	48 85 c0             	test   rax,rax
   180004caa:	74 10                	je     0x180004cbc
   180004cac:	49 8b 48 08          	mov    rcx,QWORD PTR [r8+0x8]
   180004cb0:	49 89 cb             	mov    r11,rcx
   180004cb3:	49 29 c3             	sub    r11,rax
   180004cb6:	0f 83 d1 02 00 00    	jae    0x180004f8d
   180004cbc:	45 31 ed             	xor    r13d,r13d
   180004cbf:	31 ed                	xor    ebp,ebp
   180004cc1:	4c 89 a4 24 80 00 00 	mov    QWORD PTR [rsp+0x80],r12
   180004cc8:	00 
   180004cc9:	4b 8d 04 ec          	lea    rax,[r12+r13*8]
   180004ccd:	48 89 84 24 88 00 00 	mov    QWORD PTR [rsp+0x88],rax
   180004cd4:	00 
   180004cd5:	48 8b 4c 24 20       	mov    rcx,QWORD PTR [rsp+0x20]
   180004cda:	49 8d 04 cc          	lea    rax,[r12+rcx*8]
   180004cde:	48 89 84 24 90 00 00 	mov    QWORD PTR [rsp+0x90],rax
   180004ce5:	00 
   180004ce6:	4c 89 7c 24 38       	mov    QWORD PTR [rsp+0x38],r15
   180004ceb:	49 8d 3c ef          	lea    rdi,[r15+rbp*8]
   180004cef:	48 89 7c 24 40       	mov    QWORD PTR [rsp+0x40],rdi
   180004cf4:	49 8d 04 cf          	lea    rax,[r15+rcx*8]
   180004cf8:	48 89 44 24 48       	mov    QWORD PTR [rsp+0x48],rax
   180004cfd:	45 85 c9             	test   r9d,r9d
   180004d00:	0f 84 92 02 00 00    	je     0x180004f98
   180004d06:	48 85 ed             	test   rbp,rbp
   180004d09:	0f 95 c0             	setne  al
   180004d0c:	41 83 f9 02          	cmp    r9d,0x2
   180004d10:	0f 95 c1             	setne  cl
   180004d13:	08 c1                	or     cl,al
   180004d15:	0f 84 7d 02 00 00    	je     0x180004f98
   180004d1b:	c6 05 c2 ac 00 00 01 	mov    BYTE PTR [rip+0xacc2],0x1        # 0x18000f9e4
   180004d22:	48 8d 94 24 98 00 00 	lea    rdx,[rsp+0x98]
   180004d29:	00 
   180004d2a:	4c 8d 84 24 80 00 00 	lea    r8,[rsp+0x80]
   180004d31:	00 
   180004d32:	48 89 f1             	mov    rcx,rsi
   180004d35:	ff 15 6d 65 00 00    	call   QWORD PTR [rip+0x656d]        # 0x18000b2a8
   180004d3b:	48 8b 05 ce 65 00 00 	mov    rax,QWORD PTR [rip+0x65ce]        # 0x18000b310
   180004d42:	48 8b 0d df 65 00 00 	mov    rcx,QWORD PTR [rip+0x65df]        # 0x18000b328
   180004d49:	48 8b 15 e0 65 00 00 	mov    rdx,QWORD PTR [rip+0x65e0]        # 0x18000b330
   180004d50:	4c 8b 05 01 66 00 00 	mov    r8,QWORD PTR [rip+0x6601]        # 0x18000b358
   180004d57:	0f 10 b6 a0 01 00 00 	movups xmm6,XMMWORD PTR [rsi+0x1a0]
   180004d5e:	0f 28 05 9b 65 00 00 	movaps xmm0,XMMWORD PTR [rip+0x659b]        # 0x18000b300
   180004d65:	0f 11 86 a0 01 00 00 	movups XMMWORD PTR [rsi+0x1a0],xmm0
   180004d6c:	4c 8b 8e b8 01 00 00 	mov    r9,QWORD PTR [rsi+0x1b8]
   180004d73:	4c 89 4c 24 30       	mov    QWORD PTR [rsp+0x30],r9
   180004d78:	48 89 86 b8 01 00 00 	mov    QWORD PTR [rsi+0x1b8],rax
   180004d7f:	0f 10 be c8 01 00 00 	movups xmm7,XMMWORD PTR [rsi+0x1c8]
   180004d86:	0f 10 05 8b 65 00 00 	movups xmm0,XMMWORD PTR [rip+0x658b]        # 0x18000b318
   180004d8d:	0f 11 86 c8 01 00 00 	movups XMMWORD PTR [rsi+0x1c8],xmm0
   180004d94:	48 8b 86 d8 01 00 00 	mov    rax,QWORD PTR [rsi+0x1d8]
   180004d9b:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
   180004da0:	48 89 8e d8 01 00 00 	mov    QWORD PTR [rsi+0x1d8],rcx
   180004da7:	4c 8b a6 f0 01 00 00 	mov    r12,QWORD PTR [rsi+0x1f0]
   180004dae:	48 89 96 f0 01 00 00 	mov    QWORD PTR [rsi+0x1f0],rdx
   180004db5:	44 0f 10 86 08 0a 00 	movups xmm8,XMMWORD PTR [rsi+0xa08]
   180004dbc:	00 
   180004dbd:	0f 10 05 74 65 00 00 	movups xmm0,XMMWORD PTR [rip+0x6574]        # 0x18000b338
   180004dc4:	0f 11 86 08 0a 00 00 	movups XMMWORD PTR [rsi+0xa08],xmm0
   180004dcb:	44 0f 10 8e 18 0a 00 	movups xmm9,XMMWORD PTR [rsi+0xa18]
   180004dd2:	00 
   180004dd3:	0f 10 05 6e 65 00 00 	movups xmm0,XMMWORD PTR [rip+0x656e]        # 0x18000b348
   180004dda:	0f 11 86 18 0a 00 00 	movups XMMWORD PTR [rsi+0xa18],xmm0
   180004de1:	4c 8b b6 28 0a 00 00 	mov    r14,QWORD PTR [rsi+0xa28]
   180004de8:	4c 89 86 28 0a 00 00 	mov    QWORD PTR [rsi+0xa28],r8
   180004def:	4c 8b 6c 24 78       	mov    r13,QWORD PTR [rsp+0x78]
   180004df4:	eb 0e                	jmp    0x180004e04
   180004df6:	c7 81 20 01 00 00 00 	mov    DWORD PTR [rcx+0x120],0x0
   180004dfd:	00 00 00 
   180004e00:	48 83 c3 08          	add    rbx,0x8
   180004e04:	4c 39 eb             	cmp    rbx,r13
   180004e07:	73 28                	jae    0x180004e31
   180004e09:	48 8b 0b             	mov    rcx,QWORD PTR [rbx]
   180004e0c:	48 85 c9             	test   rcx,rcx
   180004e0f:	74 ef                	je     0x180004e00
   180004e11:	48 8b 05 30 62 00 00 	mov    rax,QWORD PTR [rip+0x6230]        # 0x18000b048
   180004e18:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   180004e1c:	48 85 c0             	test   rax,rax
   180004e1f:	74 d5                	je     0x180004df6
   180004e21:	ba 24 01 00 00       	mov    edx,0x124
   180004e26:	ff d0                	call   rax
   180004e28:	85 c0                	test   eax,eax
   180004e2a:	74 d4                	je     0x180004e00
   180004e2c:	48 8b 0b             	mov    rcx,QWORD PTR [rbx]
   180004e2f:	eb c5                	jmp    0x180004df6
   180004e31:	48 85 ed             	test   rbp,rbp
   180004e34:	7f 6d                	jg     0x180004ea3
   180004e36:	48 8d 54 24 50       	lea    rdx,[rsp+0x50]
   180004e3b:	4c 8d 44 24 38       	lea    r8,[rsp+0x38]
   180004e40:	48 89 f1             	mov    rcx,rsi
   180004e43:	ff 15 5f 64 00 00    	call   QWORD PTR [rip+0x645f]        # 0x18000b2a8
   180004e49:	48 8b 7c 24 50       	mov    rdi,QWORD PTR [rsp+0x50]
   180004e4e:	eb 0e                	jmp    0x180004e5e
   180004e50:	c7 81 20 01 00 00 03 	mov    DWORD PTR [rcx+0x120],0x3
   180004e57:	00 00 00 
   180004e5a:	48 83 c7 08          	add    rdi,0x8
   180004e5e:	48 3b 7c 24 58       	cmp    rdi,QWORD PTR [rsp+0x58]
   180004e63:	73 63                	jae    0x180004ec8
   180004e65:	48 8b 0f             	mov    rcx,QWORD PTR [rdi]
   180004e68:	48 85 c9             	test   rcx,rcx
   180004e6b:	74 ed                	je     0x180004e5a
   180004e6d:	48 8b 05 d4 61 00 00 	mov    rax,QWORD PTR [rip+0x61d4]        # 0x18000b048
   180004e74:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   180004e78:	48 85 c0             	test   rax,rax
   180004e7b:	74 d3                	je     0x180004e50
   180004e7d:	ba 24 01 00 00       	mov    edx,0x124
   180004e82:	ff d0                	call   rax
   180004e84:	85 c0                	test   eax,eax
   180004e86:	74 d2                	je     0x180004e5a
   180004e88:	48 8b 0f             	mov    rcx,QWORD PTR [rdi]
   180004e8b:	eb c3                	jmp    0x180004e50
   180004e8d:	49 8b 0f             	mov    rcx,QWORD PTR [r15]
   180004e90:	c7 81 20 01 00 00 00 	mov    DWORD PTR [rcx+0x120],0x0
   180004e97:	00 00 00 
   180004e9a:	49 83 c7 08          	add    r15,0x8
   180004e9e:	49 39 ff             	cmp    r15,rdi
   180004ea1:	73 93                	jae    0x180004e36
   180004ea3:	49 8b 0f             	mov    rcx,QWORD PTR [r15]
   180004ea6:	48 85 c9             	test   rcx,rcx
   180004ea9:	74 ef                	je     0x180004e9a
   180004eab:	48 8b 05 96 61 00 00 	mov    rax,QWORD PTR [rip+0x6196]        # 0x18000b048
   180004eb2:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   180004eb6:	48 85 c0             	test   rax,rax
   180004eb9:	74 d5                	je     0x180004e90
   180004ebb:	ba 24 01 00 00       	mov    edx,0x124
   180004ec0:	ff d0                	call   rax
   180004ec2:	85 c0                	test   eax,eax
   180004ec4:	75 c7                	jne    0x180004e8d
   180004ec6:	eb d2                	jmp    0x180004e9a
   180004ec8:	48 8b 7c 24 38       	mov    rdi,QWORD PTR [rsp+0x38]
   180004ecd:	eb 0e                	jmp    0x180004edd
   180004ecf:	c7 81 20 01 00 00 03 	mov    DWORD PTR [rcx+0x120],0x3
   180004ed6:	00 00 00 
   180004ed9:	48 83 c7 08          	add    rdi,0x8
   180004edd:	48 3b 7c 24 40       	cmp    rdi,QWORD PTR [rsp+0x40]
   180004ee2:	73 28                	jae    0x180004f0c
   180004ee4:	48 8b 0f             	mov    rcx,QWORD PTR [rdi]
   180004ee7:	48 85 c9             	test   rcx,rcx
   180004eea:	74 ed                	je     0x180004ed9
   180004eec:	48 8b 05 55 61 00 00 	mov    rax,QWORD PTR [rip+0x6155]        # 0x18000b048
   180004ef3:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   180004ef7:	48 85 c0             	test   rax,rax
   180004efa:	74 d3                	je     0x180004ecf
   180004efc:	ba 24 01 00 00       	mov    edx,0x124
   180004f01:	ff d0                	call   rax
   180004f03:	85 c0                	test   eax,eax
   180004f05:	74 d2                	je     0x180004ed9
   180004f07:	48 8b 0f             	mov    rcx,QWORD PTR [rdi]
   180004f0a:	eb c3                	jmp    0x180004ecf
   180004f0c:	0f 11 b6 a0 01 00 00 	movups XMMWORD PTR [rsi+0x1a0],xmm6
   180004f13:	48 8b 44 24 30       	mov    rax,QWORD PTR [rsp+0x30]
   180004f18:	48 89 86 b8 01 00 00 	mov    QWORD PTR [rsi+0x1b8],rax
   180004f1f:	0f 11 be c8 01 00 00 	movups XMMWORD PTR [rsi+0x1c8],xmm7
   180004f26:	48 8b 44 24 20       	mov    rax,QWORD PTR [rsp+0x20]
   180004f2b:	48 89 86 d8 01 00 00 	mov    QWORD PTR [rsi+0x1d8],rax
   180004f32:	4c 89 a6 f0 01 00 00 	mov    QWORD PTR [rsi+0x1f0],r12
   180004f39:	44 0f 11 86 08 0a 00 	movups XMMWORD PTR [rsi+0xa08],xmm8
   180004f40:	00 
   180004f41:	44 0f 11 8e 18 0a 00 	movups XMMWORD PTR [rsi+0xa18],xmm9
   180004f48:	00 
   180004f49:	4c 89 b6 28 0a 00 00 	mov    QWORD PTR [rsi+0xa28],r14
   180004f50:	c6 05 8d aa 00 00 00 	mov    BYTE PTR [rip+0xaa8d],0x0        # 0x18000f9e4
   180004f57:	0f 28 b4 24 b0 00 00 	movaps xmm6,XMMWORD PTR [rsp+0xb0]
   180004f5e:	00 
   180004f5f:	0f 28 bc 24 c0 00 00 	movaps xmm7,XMMWORD PTR [rsp+0xc0]
   180004f66:	00 
   180004f67:	44 0f 28 84 24 d0 00 	movaps xmm8,XMMWORD PTR [rsp+0xd0]
   180004f6e:	00 00 
   180004f70:	44 0f 28 8c 24 e0 00 	movaps xmm9,XMMWORD PTR [rsp+0xe0]
   180004f77:	00 00 
   180004f79:	48 81 c4 f8 00 00 00 	add    rsp,0xf8
   180004f80:	5b                   	pop    rbx
   180004f81:	5d                   	pop    rbp
   180004f82:	5f                   	pop    rdi
   180004f83:	5e                   	pop    rsi
   180004f84:	41 5c                	pop    r12
   180004f86:	41 5d                	pop    r13
   180004f88:	41 5e                	pop    r14
   180004f8a:	41 5f                	pop    r15
   180004f8c:	c3                   	ret
   180004f8d:	49 c1 fb 03          	sar    r11,0x3
   180004f91:	4c 3b 5c 24 20       	cmp    r11,QWORD PTR [rsp+0x20]
   180004f96:	76 42                	jbe    0x180004fda
   180004f98:	48 8b 05 09 63 00 00 	mov    rax,QWORD PTR [rip+0x6309]        # 0x18000b2a8
   180004f9f:	48 89 f1             	mov    rcx,rsi
   180004fa2:	0f 28 b4 24 b0 00 00 	movaps xmm6,XMMWORD PTR [rsp+0xb0]
   180004fa9:	00 
   180004faa:	0f 28 bc 24 c0 00 00 	movaps xmm7,XMMWORD PTR [rsp+0xc0]
   180004fb1:	00 
   180004fb2:	44 0f 28 84 24 d0 00 	movaps xmm8,XMMWORD PTR [rsp+0xd0]
   180004fb9:	00 00 
   180004fbb:	44 0f 28 8c 24 e0 00 	movaps xmm9,XMMWORD PTR [rsp+0xe0]
   180004fc2:	00 00 
   180004fc4:	48 81 c4 f8 00 00 00 	add    rsp,0xf8
   180004fcb:	5b                   	pop    rbx
   180004fcc:	5d                   	pop    rbp
   180004fcd:	5f                   	pop    rdi
   180004fce:	5e                   	pop    rsi
   180004fcf:	41 5c                	pop    r12
   180004fd1:	41 5d                	pop    r13
   180004fd3:	41 5e                	pop    r14
   180004fd5:	41 5f                	pop    r15
   180004fd7:	48 ff e0             	rex.W jmp rax
   180004fda:	48 39 c1             	cmp    rcx,rax
   180004fdd:	0f 84 d9 fc ff ff    	je     0x180004cbc
   180004fe3:	45 31 f6             	xor    r14d,r14d
   180004fe6:	31 ed                	xor    ebp,ebp
   180004fe8:	45 31 ed             	xor    r13d,r13d
   180004feb:	48 89 54 24 30       	mov    QWORD PTR [rsp+0x30],rdx
   180004ff0:	4c 89 64 24 70       	mov    QWORD PTR [rsp+0x70],r12
   180004ff5:	4c 89 44 24 68       	mov    QWORD PTR [rsp+0x68],r8
   180004ffa:	eb 16                	jmp    0x180005012
   180004ffc:	4b 8d 04 ec          	lea    rax,[r12+r13*8]
   180005000:	49 ff c5             	inc    r13
   180005003:	48 89 38             	mov    QWORD PTR [rax],rdi
   180005006:	49 ff c6             	inc    r14
   180005009:	4d 39 f3             	cmp    r11,r14
   18000500c:	0f 84 af fc ff ff    	je     0x180004cc1
   180005012:	49 8b 00             	mov    rax,QWORD PTR [r8]
   180005015:	4a 8b 3c f0          	mov    rdi,QWORD PTR [rax+r14*8]
   180005019:	48 85 ff             	test   rdi,rdi
   18000501c:	74 de                	je     0x180004ffc
   18000501e:	48 8b 05 23 60 00 00 	mov    rax,QWORD PTR [rip+0x6023]        # 0x18000b048
   180005025:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   180005029:	48 85 c0             	test   rax,rax
   18000502c:	74 33                	je     0x180005061
   18000502e:	ba 30 01 00 00       	mov    edx,0x130
   180005033:	48 89 f9             	mov    rcx,rdi
   180005036:	48 89 6c 24 28       	mov    QWORD PTR [rsp+0x28],rbp
   18000503b:	4d 89 cc             	mov    r12,r9
   18000503e:	4c 89 dd             	mov    rbp,r11
   180005041:	ff d0                	call   rax
   180005043:	49 89 eb             	mov    r11,rbp
   180005046:	4d 89 e1             	mov    r9,r12
   180005049:	4c 8b 64 24 70       	mov    r12,QWORD PTR [rsp+0x70]
   18000504e:	48 8b 6c 24 28       	mov    rbp,QWORD PTR [rsp+0x28]
   180005053:	48 8b 54 24 30       	mov    rdx,QWORD PTR [rsp+0x30]
   180005058:	4c 8b 44 24 68       	mov    r8,QWORD PTR [rsp+0x68]
   18000505d:	85 c0                	test   eax,eax
   18000505f:	74 9b                	je     0x180004ffc
   180005061:	83 bf 2c 01 00 00 01 	cmp    DWORD PTR [rdi+0x12c],0x1
   180005068:	75 92                	jne    0x180004ffc
   18000506a:	83 bf 20 01 00 00 03 	cmp    DWORD PTR [rdi+0x120],0x3
   180005071:	75 89                	jne    0x180004ffc
   180005073:	49 8d 04 ef          	lea    rax,[r15+rbp*8]
   180005077:	48 ff c5             	inc    rbp
   18000507a:	48 89 38             	mov    QWORD PTR [rax],rdi
   18000507d:	49 ff c6             	inc    r14
   180005080:	4d 39 f3             	cmp    r11,r14
   180005083:	75 8d                	jne    0x180005012
   180005085:	e9 37 fc ff ff       	jmp    0x180004cc1
   18000508a:	cc                   	int3
   18000508b:	cc                   	int3
   18000508c:	cc                   	int3
   18000508d:	cc                   	int3
   18000508e:	cc                   	int3
   18000508f:	cc                   	int3
   180005090:	41 57                	push   r15
   180005092:	41 56                	push   r14
   180005094:	41 55                	push   r13
   180005096:	41 54                	push   r12
   180005098:	56                   	push   rsi
   180005099:	57                   	push   rdi
   18000509a:	55                   	push   rbp
   18000509b:	53                   	push   rbx
   18000509c:	48 81 ec 28 01 00 00 	sub    rsp,0x128
   1800050a3:	44 0f 29 8c 24 10 01 	movaps XMMWORD PTR [rsp+0x110],xmm9
   1800050aa:	00 00 
   1800050ac:	44 0f 29 84 24 00 01 	movaps XMMWORD PTR [rsp+0x100],xmm8
   1800050b3:	00 00 
   1800050b5:	0f 29 bc 24 f0 00 00 	movaps XMMWORD PTR [rsp+0xf0],xmm7
   1800050bc:	00 
   1800050bd:	0f 29 b4 24 e0 00 00 	movaps XMMWORD PTR [rsp+0xe0],xmm6
   1800050c4:	00 
   1800050c5:	48 89 ce             	mov    rsi,rcx
   1800050c8:	4c 8b ac 24 98 01 00 	mov    r13,QWORD PTR [rsp+0x198]
   1800050cf:	00 
   1800050d0:	48 8b 84 24 90 01 00 	mov    rax,QWORD PTR [rsp+0x190]
   1800050d7:	00 
   1800050d8:	48 89 44 24 58       	mov    QWORD PTR [rsp+0x58],rax
   1800050dd:	48 85 c9             	test   rcx,rcx
   1800050e0:	0f 84 2c 02 00 00    	je     0x180005312
   1800050e6:	e8 75 2a 00 00       	call   0x180007b60
   1800050eb:	85 c0                	test   eax,eax
   1800050ed:	0f 84 1f 02 00 00    	je     0x180005312
   1800050f3:	f6 05 ee a8 00 00 01 	test   BYTE PTR [rip+0xa8ee],0x1        # 0x18000f9e8
   1800050fa:	0f 84 12 02 00 00    	je     0x180005312
   180005100:	48 8b 05 41 5f 00 00 	mov    rax,QWORD PTR [rip+0x5f41]        # 0x18000b048
   180005107:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   18000510b:	48 85 c0             	test   rax,rax
   18000510e:	44 89 4c 24 3c       	mov    DWORD PTR [rsp+0x3c],r9d
   180005113:	74 23                	je     0x180005138
   180005115:	48 89 d7             	mov    rdi,rdx
   180005118:	ba 30 0a 00 00       	mov    edx,0xa30
   18000511d:	48 89 f1             	mov    rcx,rsi
   180005120:	4c 89 c3             	mov    rbx,r8
   180005123:	ff d0                	call   rax
   180005125:	48 89 fa             	mov    rdx,rdi
   180005128:	49 89 d8             	mov    r8,rbx
   18000512b:	44 8b 4c 24 3c       	mov    r9d,DWORD PTR [rsp+0x3c]
   180005130:	85 c0                	test   eax,eax
   180005132:	0f 84 da 01 00 00    	je     0x180005312
   180005138:	83 be 58 02 00 00 01 	cmp    DWORD PTR [rsi+0x258],0x1
   18000513f:	0f 85 cd 01 00 00    	jne    0x180005312
   180005145:	f6 05 98 a8 00 00 01 	test   BYTE PTR [rip+0xa898],0x1        # 0x18000f9e4
   18000514c:	0f 85 c0 01 00 00    	jne    0x180005312
   180005152:	80 3d df a8 00 00 00 	cmp    BYTE PTR [rip+0xa8df],0x0        # 0x18000fa38
   180005159:	75 29                	jne    0x180005184
   18000515b:	c6 05 d6 a8 00 00 01 	mov    BYTE PTR [rip+0xa8d6],0x1        # 0x18000fa38
   180005162:	48 8b 05 df 5e 00 00 	mov    rax,QWORD PTR [rip+0x5edf]        # 0x18000b048
   180005169:	48 8d 0d 95 46 00 00 	lea    rcx,[rip+0x4695]        # 0x180009805
   180005170:	4c 89 c3             	mov    rbx,r8
   180005173:	48 89 d7             	mov    rdi,rdx
   180005176:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180005179:	48 89 fa             	mov    rdx,rdi
   18000517c:	49 89 d8             	mov    r8,rbx
   18000517f:	44 8b 4c 24 3c       	mov    r9d,DWORD PTR [rsp+0x3c]
   180005184:	48 85 d2             	test   rdx,rdx
   180005187:	74 11                	je     0x18000519a
   180005189:	48 8b 0a             	mov    rcx,QWORD PTR [rdx]
   18000518c:	48 85 c9             	test   rcx,rcx
   18000518f:	74 09                	je     0x18000519a
   180005191:	48 8b 42 08          	mov    rax,QWORD PTR [rdx+0x8]
   180005195:	48 29 c8             	sub    rax,rcx
   180005198:	73 2d                	jae    0x1800051c7
   18000519a:	31 c0                	xor    eax,eax
   18000519c:	4d 85 c0             	test   r8,r8
   18000519f:	74 2f                	je     0x1800051d0
   1800051a1:	4d 8b 10             	mov    r10,QWORD PTR [r8]
   1800051a4:	4d 85 d2             	test   r10,r10
   1800051a7:	74 27                	je     0x1800051d0
   1800051a9:	49 8b 48 08          	mov    rcx,QWORD PTR [r8+0x8]
   1800051ad:	4c 29 d1             	sub    rcx,r10
   1800051b0:	72 1e                	jb     0x1800051d0
   1800051b2:	48 c1 f9 03          	sar    rcx,0x3
   1800051b6:	48 39 c8             	cmp    rax,rcx
   1800051b9:	48 0f 47 c8          	cmova  rcx,rax
   1800051bd:	48 85 c9             	test   rcx,rcx
   1800051c0:	75 20                	jne    0x1800051e2
   1800051c2:	e9 4b 01 00 00       	jmp    0x180005312
   1800051c7:	48 c1 f8 03          	sar    rax,0x3
   1800051cb:	4d 85 c0             	test   r8,r8
   1800051ce:	75 d1                	jne    0x1800051a1
   1800051d0:	31 c9                	xor    ecx,ecx
   1800051d2:	48 39 c8             	cmp    rax,rcx
   1800051d5:	48 0f 47 c8          	cmova  rcx,rax
   1800051d9:	48 85 c9             	test   rcx,rcx
   1800051dc:	0f 84 30 01 00 00    	je     0x180005312
   1800051e2:	4c 8b 1d 0f a8 00 00 	mov    r11,QWORD PTR [rip+0xa80f]        # 0x18000f9f8
   1800051e9:	49 39 cb             	cmp    r11,rcx
   1800051ec:	0f 83 d9 00 00 00    	jae    0x1800052cb
   1800051f2:	48 8b 05 4f 5e 00 00 	mov    rax,QWORD PTR [rip+0x5e4f]        # 0x18000b048
   1800051f9:	4c 8b 50 58          	mov    r10,QWORD PTR [rax+0x58]
   1800051fd:	4d 85 d2             	test   r10,r10
   180005200:	0f 84 0c 01 00 00    	je     0x180005312
   180005206:	4d 85 db             	test   r11,r11
   180005209:	b8 00 10 00 00       	mov    eax,0x1000
   18000520e:	49 0f 45 c3          	cmovne rax,r11
   180005212:	66 66 66 66 66 2e 0f 	data16 data16 data16 data16 cs nop WORD PTR [rax+rax*1+0x0]
   180005219:	1f 84 00 00 00 00 00 
   180005220:	48 89 c7             	mov    rdi,rax
   180005223:	48 39 c8             	cmp    rax,rcx
   180005226:	73 0d                	jae    0x180005235
   180005228:	48 8d 04 3f          	lea    rax,[rdi+rdi*1]
   18000522c:	48 81 ff 00 00 10 00 	cmp    rdi,0x100000
   180005233:	72 eb                	jb     0x180005220
   180005235:	48 39 cf             	cmp    rdi,rcx
   180005238:	0f 82 d4 00 00 00    	jb     0x180005312
   18000523e:	48 89 f8             	mov    rax,rdi
   180005241:	48 c1 e0 05          	shl    rax,0x5
   180005245:	48 8b 0d 04 5e 00 00 	mov    rcx,QWORD PTR [rip+0x5e04]        # 0x18000b050
   18000524c:	49 89 d7             	mov    r15,rdx
   18000524f:	48 89 c2             	mov    rdx,rax
   180005252:	4d 89 c4             	mov    r12,r8
   180005255:	41 ff d2             	call   r10
   180005258:	4c 89 fa             	mov    rdx,r15
   18000525b:	4d 89 e0             	mov    r8,r12
   18000525e:	44 8b 4c 24 3c       	mov    r9d,DWORD PTR [rsp+0x3c]
   180005263:	48 85 c0             	test   rax,rax
   180005266:	0f 84 a6 00 00 00    	je     0x180005312
   18000526c:	48 89 05 8d a7 00 00 	mov    QWORD PTR [rip+0xa78d],rax        # 0x18000fa00
   180005273:	48 8d 0c f8          	lea    rcx,[rax+rdi*8]
   180005277:	48 89 0d 92 a7 00 00 	mov    QWORD PTR [rip+0xa792],rcx        # 0x18000fa10
   18000527e:	48 89 f9             	mov    rcx,rdi
   180005281:	48 c1 e1 04          	shl    rcx,0x4
   180005285:	48 01 c1             	add    rcx,rax
   180005288:	48 89 0d 91 a7 00 00 	mov    QWORD PTR [rip+0xa791],rcx        # 0x18000fa20
   18000528f:	48 8d 0c 7f          	lea    rcx,[rdi+rdi*2]
   180005293:	48 8d 04 c8          	lea    rax,[rax+rcx*8]
   180005297:	48 89 05 92 a7 00 00 	mov    QWORD PTR [rip+0xa792],rax        # 0x18000fa30
   18000529e:	48 89 3d 53 a7 00 00 	mov    QWORD PTR [rip+0xa753],rdi        # 0x18000f9f8
   1800052a5:	48 8b 05 9c 5d 00 00 	mov    rax,QWORD PTR [rip+0x5d9c]        # 0x18000b048
   1800052ac:	48 8d 0d a9 36 00 00 	lea    rcx,[rip+0x36a9]        # 0x18000895c
   1800052b3:	48 89 fa             	mov    rdx,rdi
   1800052b6:	ff 50 38             	call   QWORD PTR [rax+0x38]
   1800052b9:	4c 89 fa             	mov    rdx,r15
   1800052bc:	4d 89 e0             	mov    r8,r12
   1800052bf:	44 8b 4c 24 3c       	mov    r9d,DWORD PTR [rsp+0x3c]
   1800052c4:	4c 8b 1d 2d a7 00 00 	mov    r11,QWORD PTR [rip+0xa72d]        # 0x18000f9f8
   1800052cb:	31 ff                	xor    edi,edi
   1800052cd:	4c 8b 3d 3c a7 00 00 	mov    r15,QWORD PTR [rip+0xa73c]        # 0x18000fa10
   1800052d4:	48 8b 1d 25 a7 00 00 	mov    rbx,QWORD PTR [rip+0xa725]        # 0x18000fa00
   1800052db:	48 85 d2             	test   rdx,rdx
   1800052de:	4c 89 6c 24 60       	mov    QWORD PTR [rsp+0x60],r13
   1800052e3:	74 7b                	je     0x180005360
   1800052e5:	48 8b 02             	mov    rax,QWORD PTR [rdx]
   1800052e8:	48 85 c0             	test   rax,rax
   1800052eb:	0f 84 3f 01 00 00    	je     0x180005430
   1800052f1:	48 8b 4a 08          	mov    rcx,QWORD PTR [rdx+0x8]
   1800052f5:	45 31 d2             	xor    r10d,r10d
   1800052f8:	49 89 ce             	mov    r14,rcx
   1800052fb:	49 29 c6             	sub    r14,rax
   1800052fe:	0f 82 2f 01 00 00    	jb     0x180005433
   180005304:	49 c1 fe 03          	sar    r14,0x3
   180005308:	4d 39 de             	cmp    r14,r11
   18000530b:	76 5e                	jbe    0x18000536b
   18000530d:	e9 74 01 00 00       	jmp    0x180005486
   180005312:	4c 89 6c 24 28       	mov    QWORD PTR [rsp+0x28],r13
   180005317:	48 8b 44 24 58       	mov    rax,QWORD PTR [rsp+0x58]
   18000531c:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
   180005321:	48 89 f1             	mov    rcx,rsi
   180005324:	ff 15 86 5f 00 00    	call   QWORD PTR [rip+0x5f86]        # 0x18000b2b0
   18000532a:	0f 28 b4 24 e0 00 00 	movaps xmm6,XMMWORD PTR [rsp+0xe0]
   180005331:	00 
   180005332:	0f 28 bc 24 f0 00 00 	movaps xmm7,XMMWORD PTR [rsp+0xf0]
   180005339:	00 
   18000533a:	44 0f 28 84 24 00 01 	movaps xmm8,XMMWORD PTR [rsp+0x100]
   180005341:	00 00 
   180005343:	44 0f 28 8c 24 10 01 	movaps xmm9,XMMWORD PTR [rsp+0x110]
   18000534a:	00 00 
   18000534c:	48 81 c4 28 01 00 00 	add    rsp,0x128
   180005353:	5b                   	pop    rbx
   180005354:	5d                   	pop    rbp
   180005355:	5f                   	pop    rdi
   180005356:	5e                   	pop    rsi
   180005357:	41 5c                	pop    r12
   180005359:	41 5d                	pop    r13
   18000535b:	41 5e                	pop    r14
   18000535d:	41 5f                	pop    r15
   18000535f:	c3                   	ret
   180005360:	4c 89 d8             	mov    rax,r11
   180005363:	45 31 d2             	xor    r10d,r10d
   180005366:	e9 cb 00 00 00       	jmp    0x180005436
   18000536b:	48 39 c1             	cmp    rcx,rax
   18000536e:	0f 84 bc 00 00 00    	je     0x180005430
   180005374:	4c 89 5c 24 50       	mov    QWORD PTR [rsp+0x50],r11
   180005379:	45 31 e4             	xor    r12d,r12d
   18000537c:	48 c7 44 24 48 00 00 	mov    QWORD PTR [rsp+0x48],0x0
   180005383:	00 00 
   180005385:	45 31 d2             	xor    r10d,r10d
   180005388:	4c 89 74 24 40       	mov    QWORD PTR [rsp+0x40],r14
   18000538d:	eb 12                	jmp    0x1800053a1
   18000538f:	4a 8d 04 d3          	lea    rax,[rbx+r10*8]
   180005393:	49 ff c2             	inc    r10
   180005396:	48 89 38             	mov    QWORD PTR [rax],rdi
   180005399:	49 ff c4             	inc    r12
   18000539c:	4d 39 e6             	cmp    r14,r12
   18000539f:	74 7a                	je     0x18000541b
   1800053a1:	48 8b 02             	mov    rax,QWORD PTR [rdx]
   1800053a4:	4a 8b 3c e0          	mov    rdi,QWORD PTR [rax+r12*8]
   1800053a8:	48 85 ff             	test   rdi,rdi
   1800053ab:	74 e2                	je     0x18000538f
   1800053ad:	48 8b 05 94 5c 00 00 	mov    rax,QWORD PTR [rip+0x5c94]        # 0x18000b048
   1800053b4:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   1800053b8:	48 85 c0             	test   rax,rax
   1800053bb:	74 30                	je     0x1800053ed
   1800053bd:	49 89 d5             	mov    r13,rdx
   1800053c0:	ba 30 01 00 00       	mov    edx,0x130
   1800053c5:	48 89 f9             	mov    rcx,rdi
   1800053c8:	49 89 de             	mov    r14,rbx
   1800053cb:	4c 89 c3             	mov    rbx,r8
   1800053ce:	4c 89 d5             	mov    rbp,r10
   1800053d1:	ff d0                	call   rax
   1800053d3:	49 89 ea             	mov    r10,rbp
   1800053d6:	4c 89 ea             	mov    rdx,r13
   1800053d9:	49 89 d8             	mov    r8,rbx
   1800053dc:	4c 89 f3             	mov    rbx,r14
   1800053df:	4c 8b 74 24 40       	mov    r14,QWORD PTR [rsp+0x40]
   1800053e4:	44 8b 4c 24 3c       	mov    r9d,DWORD PTR [rsp+0x3c]
   1800053e9:	85 c0                	test   eax,eax
   1800053eb:	74 a2                	je     0x18000538f
   1800053ed:	83 bf 2c 01 00 00 01 	cmp    DWORD PTR [rdi+0x12c],0x1
   1800053f4:	75 99                	jne    0x18000538f
   1800053f6:	83 bf 20 01 00 00 03 	cmp    DWORD PTR [rdi+0x120],0x3
   1800053fd:	75 90                	jne    0x18000538f
   1800053ff:	48 8b 4c 24 48       	mov    rcx,QWORD PTR [rsp+0x48]
   180005404:	49 8d 04 cf          	lea    rax,[r15+rcx*8]
   180005408:	48 ff c1             	inc    rcx
   18000540b:	48 89 4c 24 48       	mov    QWORD PTR [rsp+0x48],rcx
   180005410:	48 89 38             	mov    QWORD PTR [rax],rdi
   180005413:	49 ff c4             	inc    r12
   180005416:	4d 39 e6             	cmp    r14,r12
   180005419:	75 86                	jne    0x1800053a1
   18000541b:	48 8b 05 d6 a5 00 00 	mov    rax,QWORD PTR [rip+0xa5d6]        # 0x18000f9f8
   180005422:	4c 8b 5c 24 50       	mov    r11,QWORD PTR [rsp+0x50]
   180005427:	31 ff                	xor    edi,edi
   180005429:	4c 8b 74 24 48       	mov    r14,QWORD PTR [rsp+0x48]
   18000542e:	eb 09                	jmp    0x180005439
   180005430:	45 31 d2             	xor    r10d,r10d
   180005433:	4c 89 d8             	mov    rax,r11
   180005436:	45 31 f6             	xor    r14d,r14d
   180005439:	48 89 9c 24 c8 00 00 	mov    QWORD PTR [rsp+0xc8],rbx
   180005440:	00 
   180005441:	4a 8d 0c d3          	lea    rcx,[rbx+r10*8]
   180005445:	48 89 8c 24 d0 00 00 	mov    QWORD PTR [rsp+0xd0],rcx
   18000544c:	00 
   18000544d:	4a 8d 0c db          	lea    rcx,[rbx+r11*8]
   180005451:	48 89 8c 24 d8 00 00 	mov    QWORD PTR [rsp+0xd8],rcx
   180005458:	00 
   180005459:	4c 89 bc 24 80 00 00 	mov    QWORD PTR [rsp+0x80],r15
   180005460:	00 
   180005461:	4b 8d 1c f7          	lea    rbx,[r15+r14*8]
   180005465:	48 89 9c 24 88 00 00 	mov    QWORD PTR [rsp+0x88],rbx
   18000546c:	00 
   18000546d:	4b 8d 0c df          	lea    rcx,[r15+r11*8]
   180005471:	48 89 8c 24 90 00 00 	mov    QWORD PTR [rsp+0x90],rcx
   180005478:	00 
   180005479:	49 83 fe 01          	cmp    r14,0x1
   18000547d:	83 d7 01             	adc    edi,0x1
   180005480:	49 89 c3             	mov    r11,rax
   180005483:	41 89 fa             	mov    r10d,edi
   180005486:	4c 8b 2d a3 a5 00 00 	mov    r13,QWORD PTR [rip+0xa5a3]        # 0x18000fa30
   18000548d:	4c 8b 35 8c a5 00 00 	mov    r14,QWORD PTR [rip+0xa58c]        # 0x18000fa20
   180005494:	4d 85 c0             	test   r8,r8
   180005497:	4c 89 5c 24 50       	mov    QWORD PTR [rsp+0x50],r11
   18000549c:	74 18                	je     0x1800054b6
   18000549e:	49 8b 00             	mov    rax,QWORD PTR [r8]
   1800054a1:	48 85 c0             	test   rax,rax
   1800054a4:	74 10                	je     0x1800054b6
   1800054a6:	49 8b 48 08          	mov    rcx,QWORD PTR [r8+0x8]
   1800054aa:	48 89 cf             	mov    rdi,rcx
   1800054ad:	48 29 c7             	sub    rdi,rax
   1800054b0:	0f 83 f6 02 00 00    	jae    0x1800057ac
   1800054b6:	31 ed                	xor    ebp,ebp
   1800054b8:	48 c7 44 24 40 00 00 	mov    QWORD PTR [rsp+0x40],0x0
   1800054bf:	00 00 
   1800054c1:	4c 89 b4 24 b0 00 00 	mov    QWORD PTR [rsp+0xb0],r14
   1800054c8:	00 
   1800054c9:	49 8d 04 ee          	lea    rax,[r14+rbp*8]
   1800054cd:	48 89 84 24 b8 00 00 	mov    QWORD PTR [rsp+0xb8],rax
   1800054d4:	00 
   1800054d5:	48 8b 4c 24 50       	mov    rcx,QWORD PTR [rsp+0x50]
   1800054da:	49 8d 04 ce          	lea    rax,[r14+rcx*8]
   1800054de:	48 89 84 24 c0 00 00 	mov    QWORD PTR [rsp+0xc0],rax
   1800054e5:	00 
   1800054e6:	4c 89 6c 24 68       	mov    QWORD PTR [rsp+0x68],r13
   1800054eb:	4c 8b 5c 24 40       	mov    r11,QWORD PTR [rsp+0x40]
   1800054f0:	4b 8d 7c dd 00       	lea    rdi,[r13+r11*8+0x0]
   1800054f5:	48 89 7c 24 70       	mov    QWORD PTR [rsp+0x70],rdi
   1800054fa:	48 8d 04 cd 00 00 00 	lea    rax,[rcx*8+0x0]
   180005501:	00 
   180005502:	4c 01 e8             	add    rax,r13
   180005505:	48 89 44 24 78       	mov    QWORD PTR [rsp+0x78],rax
   18000550a:	45 85 d2             	test   r10d,r10d
   18000550d:	0f 84 a7 02 00 00    	je     0x1800057ba
   180005513:	4d 85 db             	test   r11,r11
   180005516:	0f 95 c0             	setne  al
   180005519:	41 83 fa 02          	cmp    r10d,0x2
   18000551d:	0f 95 c1             	setne  cl
   180005520:	08 c1                	or     cl,al
   180005522:	0f 84 92 02 00 00    	je     0x1800057ba
   180005528:	c6 05 b5 a4 00 00 01 	mov    BYTE PTR [rip+0xa4b5],0x1        # 0x18000f9e4
   18000552f:	48 8b 44 24 60       	mov    rax,QWORD PTR [rsp+0x60]
   180005534:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
   180005539:	48 8b 44 24 58       	mov    rax,QWORD PTR [rsp+0x58]
   18000553e:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
   180005543:	48 8d 94 24 c8 00 00 	lea    rdx,[rsp+0xc8]
   18000554a:	00 
   18000554b:	4c 8d 84 24 b0 00 00 	lea    r8,[rsp+0xb0]
   180005552:	00 
   180005553:	48 89 f1             	mov    rcx,rsi
   180005556:	ff 15 54 5d 00 00    	call   QWORD PTR [rip+0x5d54]        # 0x18000b2b0
   18000555c:	48 8b 05 ad 5d 00 00 	mov    rax,QWORD PTR [rip+0x5dad]        # 0x18000b310
   180005563:	48 8b 0d be 5d 00 00 	mov    rcx,QWORD PTR [rip+0x5dbe]        # 0x18000b328
   18000556a:	48 8b 15 bf 5d 00 00 	mov    rdx,QWORD PTR [rip+0x5dbf]        # 0x18000b330
   180005571:	4c 8b 05 e0 5d 00 00 	mov    r8,QWORD PTR [rip+0x5de0]        # 0x18000b358
   180005578:	0f 10 b6 a0 01 00 00 	movups xmm6,XMMWORD PTR [rsi+0x1a0]
   18000557f:	0f 28 05 7a 5d 00 00 	movaps xmm0,XMMWORD PTR [rip+0x5d7a]        # 0x18000b300
   180005586:	0f 11 86 a0 01 00 00 	movups XMMWORD PTR [rsi+0x1a0],xmm0
   18000558d:	4c 8b 8e b8 01 00 00 	mov    r9,QWORD PTR [rsi+0x1b8]
   180005594:	4c 89 4c 24 50       	mov    QWORD PTR [rsp+0x50],r9
   180005599:	48 89 86 b8 01 00 00 	mov    QWORD PTR [rsi+0x1b8],rax
   1800055a0:	0f 10 be c8 01 00 00 	movups xmm7,XMMWORD PTR [rsi+0x1c8]
   1800055a7:	0f 10 05 6a 5d 00 00 	movups xmm0,XMMWORD PTR [rip+0x5d6a]        # 0x18000b318
   1800055ae:	0f 11 86 c8 01 00 00 	movups XMMWORD PTR [rsi+0x1c8],xmm0
   1800055b5:	48 8b 86 d8 01 00 00 	mov    rax,QWORD PTR [rsi+0x1d8]
   1800055bc:	48 89 44 24 48       	mov    QWORD PTR [rsp+0x48],rax
   1800055c1:	48 89 8e d8 01 00 00 	mov    QWORD PTR [rsi+0x1d8],rcx
   1800055c8:	48 8b ae f0 01 00 00 	mov    rbp,QWORD PTR [rsi+0x1f0]
   1800055cf:	48 89 96 f0 01 00 00 	mov    QWORD PTR [rsi+0x1f0],rdx
   1800055d6:	44 0f 10 86 08 0a 00 	movups xmm8,XMMWORD PTR [rsi+0xa08]
   1800055dd:	00 
   1800055de:	0f 10 05 53 5d 00 00 	movups xmm0,XMMWORD PTR [rip+0x5d53]        # 0x18000b338
   1800055e5:	0f 11 86 08 0a 00 00 	movups XMMWORD PTR [rsi+0xa08],xmm0
   1800055ec:	44 0f 10 8e 18 0a 00 	movups xmm9,XMMWORD PTR [rsi+0xa18]
   1800055f3:	00 
   1800055f4:	0f 10 05 4d 5d 00 00 	movups xmm0,XMMWORD PTR [rip+0x5d4d]        # 0x18000b348
   1800055fb:	0f 11 86 18 0a 00 00 	movups XMMWORD PTR [rsi+0xa18],xmm0
   180005602:	4c 8b a6 28 0a 00 00 	mov    r12,QWORD PTR [rsi+0xa28]
   180005609:	4c 89 86 28 0a 00 00 	mov    QWORD PTR [rsi+0xa28],r8
   180005610:	eb 0e                	jmp    0x180005620
   180005612:	c7 81 20 01 00 00 00 	mov    DWORD PTR [rcx+0x120],0x0
   180005619:	00 00 00 
   18000561c:	49 83 c7 08          	add    r15,0x8
   180005620:	49 39 df             	cmp    r15,rbx
   180005623:	73 28                	jae    0x18000564d
   180005625:	49 8b 0f             	mov    rcx,QWORD PTR [r15]
   180005628:	48 85 c9             	test   rcx,rcx
   18000562b:	74 ef                	je     0x18000561c
   18000562d:	48 8b 05 14 5a 00 00 	mov    rax,QWORD PTR [rip+0x5a14]        # 0x18000b048
   180005634:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   180005638:	48 85 c0             	test   rax,rax
   18000563b:	74 d5                	je     0x180005612
   18000563d:	ba 24 01 00 00       	mov    edx,0x124
   180005642:	ff d0                	call   rax
   180005644:	85 c0                	test   eax,eax
   180005646:	74 d4                	je     0x18000561c
   180005648:	49 8b 0f             	mov    rcx,QWORD PTR [r15]
   18000564b:	eb c5                	jmp    0x180005612
   18000564d:	48 83 7c 24 40 00    	cmp    QWORD PTR [rsp+0x40],0x0
   180005653:	44 8b 4c 24 3c       	mov    r9d,DWORD PTR [rsp+0x3c]
   180005658:	0f 8f 8f 00 00 00    	jg     0x1800056ed
   18000565e:	48 8b 44 24 60       	mov    rax,QWORD PTR [rsp+0x60]
   180005663:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
   180005668:	48 8b 44 24 58       	mov    rax,QWORD PTR [rsp+0x58]
   18000566d:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
   180005672:	48 8d 94 24 80 00 00 	lea    rdx,[rsp+0x80]
   180005679:	00 
   18000567a:	4c 8d 44 24 68       	lea    r8,[rsp+0x68]
   18000567f:	48 89 f1             	mov    rcx,rsi
   180005682:	ff 15 28 5c 00 00    	call   QWORD PTR [rip+0x5c28]        # 0x18000b2b0
   180005688:	48 8b bc 24 80 00 00 	mov    rdi,QWORD PTR [rsp+0x80]
   18000568f:	00 
   180005690:	eb 0e                	jmp    0x1800056a0
   180005692:	c7 81 20 01 00 00 03 	mov    DWORD PTR [rcx+0x120],0x3
   180005699:	00 00 00 
   18000569c:	48 83 c7 08          	add    rdi,0x8
   1800056a0:	48 3b bc 24 88 00 00 	cmp    rdi,QWORD PTR [rsp+0x88]
   1800056a7:	00 
   1800056a8:	73 6e                	jae    0x180005718
   1800056aa:	48 8b 0f             	mov    rcx,QWORD PTR [rdi]
   1800056ad:	48 85 c9             	test   rcx,rcx
   1800056b0:	74 ea                	je     0x18000569c
   1800056b2:	48 8b 05 8f 59 00 00 	mov    rax,QWORD PTR [rip+0x598f]        # 0x18000b048
   1800056b9:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   1800056bd:	48 85 c0             	test   rax,rax
   1800056c0:	74 d0                	je     0x180005692
   1800056c2:	ba 24 01 00 00       	mov    edx,0x124
   1800056c7:	ff d0                	call   rax
   1800056c9:	85 c0                	test   eax,eax
   1800056cb:	74 cf                	je     0x18000569c
   1800056cd:	48 8b 0f             	mov    rcx,QWORD PTR [rdi]
   1800056d0:	eb c0                	jmp    0x180005692
   1800056d2:	49 8b 4d 00          	mov    rcx,QWORD PTR [r13+0x0]
   1800056d6:	c7 81 20 01 00 00 00 	mov    DWORD PTR [rcx+0x120],0x0
   1800056dd:	00 00 00 
   1800056e0:	49 83 c5 08          	add    r13,0x8
   1800056e4:	49 39 fd             	cmp    r13,rdi
   1800056e7:	0f 83 71 ff ff ff    	jae    0x18000565e
   1800056ed:	49 8b 4d 00          	mov    rcx,QWORD PTR [r13+0x0]
   1800056f1:	48 85 c9             	test   rcx,rcx
   1800056f4:	74 ea                	je     0x1800056e0
   1800056f6:	48 8b 05 4b 59 00 00 	mov    rax,QWORD PTR [rip+0x594b]        # 0x18000b048
   1800056fd:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   180005701:	48 85 c0             	test   rax,rax
   180005704:	74 d0                	je     0x1800056d6
   180005706:	ba 24 01 00 00       	mov    edx,0x124
   18000570b:	ff d0                	call   rax
   18000570d:	44 8b 4c 24 3c       	mov    r9d,DWORD PTR [rsp+0x3c]
   180005712:	85 c0                	test   eax,eax
   180005714:	75 bc                	jne    0x1800056d2
   180005716:	eb c8                	jmp    0x1800056e0
   180005718:	48 8b 7c 24 68       	mov    rdi,QWORD PTR [rsp+0x68]
   18000571d:	eb 0e                	jmp    0x18000572d
   18000571f:	c7 81 20 01 00 00 03 	mov    DWORD PTR [rcx+0x120],0x3
   180005726:	00 00 00 
   180005729:	48 83 c7 08          	add    rdi,0x8
   18000572d:	48 3b 7c 24 70       	cmp    rdi,QWORD PTR [rsp+0x70]
   180005732:	73 28                	jae    0x18000575c
   180005734:	48 8b 0f             	mov    rcx,QWORD PTR [rdi]
   180005737:	48 85 c9             	test   rcx,rcx
   18000573a:	74 ed                	je     0x180005729
   18000573c:	48 8b 05 05 59 00 00 	mov    rax,QWORD PTR [rip+0x5905]        # 0x18000b048
   180005743:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   180005747:	48 85 c0             	test   rax,rax
   18000574a:	74 d3                	je     0x18000571f
   18000574c:	ba 24 01 00 00       	mov    edx,0x124
   180005751:	ff d0                	call   rax
   180005753:	85 c0                	test   eax,eax
   180005755:	74 d2                	je     0x180005729
   180005757:	48 8b 0f             	mov    rcx,QWORD PTR [rdi]
   18000575a:	eb c3                	jmp    0x18000571f
   18000575c:	0f 11 b6 a0 01 00 00 	movups XMMWORD PTR [rsi+0x1a0],xmm6
   180005763:	48 8b 44 24 50       	mov    rax,QWORD PTR [rsp+0x50]
   180005768:	48 89 86 b8 01 00 00 	mov    QWORD PTR [rsi+0x1b8],rax
   18000576f:	0f 11 be c8 01 00 00 	movups XMMWORD PTR [rsi+0x1c8],xmm7
   180005776:	48 8b 44 24 48       	mov    rax,QWORD PTR [rsp+0x48]
   18000577b:	48 89 86 d8 01 00 00 	mov    QWORD PTR [rsi+0x1d8],rax
   180005782:	48 89 ae f0 01 00 00 	mov    QWORD PTR [rsi+0x1f0],rbp
   180005789:	44 0f 11 86 08 0a 00 	movups XMMWORD PTR [rsi+0xa08],xmm8
   180005790:	00 
   180005791:	44 0f 11 8e 18 0a 00 	movups XMMWORD PTR [rsi+0xa18],xmm9
   180005798:	00 
   180005799:	4c 89 a6 28 0a 00 00 	mov    QWORD PTR [rsi+0xa28],r12
   1800057a0:	c6 05 3d a2 00 00 00 	mov    BYTE PTR [rip+0xa23d],0x0        # 0x18000f9e4
   1800057a7:	e9 7e fb ff ff       	jmp    0x18000532a
   1800057ac:	48 c1 ff 03          	sar    rdi,0x3
   1800057b0:	48 89 7c 24 48       	mov    QWORD PTR [rsp+0x48],rdi
   1800057b5:	4c 39 df             	cmp    rdi,r11
   1800057b8:	76 42                	jbe    0x1800057fc
   1800057ba:	48 8b 05 ef 5a 00 00 	mov    rax,QWORD PTR [rip+0x5aef]        # 0x18000b2b0
   1800057c1:	48 89 f1             	mov    rcx,rsi
   1800057c4:	0f 28 b4 24 e0 00 00 	movaps xmm6,XMMWORD PTR [rsp+0xe0]
   1800057cb:	00 
   1800057cc:	0f 28 bc 24 f0 00 00 	movaps xmm7,XMMWORD PTR [rsp+0xf0]
   1800057d3:	00 
   1800057d4:	44 0f 28 84 24 00 01 	movaps xmm8,XMMWORD PTR [rsp+0x100]
   1800057db:	00 00 
   1800057dd:	44 0f 28 8c 24 10 01 	movaps xmm9,XMMWORD PTR [rsp+0x110]
   1800057e4:	00 00 
   1800057e6:	48 81 c4 28 01 00 00 	add    rsp,0x128
   1800057ed:	5b                   	pop    rbx
   1800057ee:	5d                   	pop    rbp
   1800057ef:	5f                   	pop    rdi
   1800057f0:	5e                   	pop    rsi
   1800057f1:	41 5c                	pop    r12
   1800057f3:	41 5d                	pop    r13
   1800057f5:	41 5e                	pop    r14
   1800057f7:	41 5f                	pop    r15
   1800057f9:	48 ff e0             	rex.W jmp rax
   1800057fc:	48 39 c1             	cmp    rcx,rax
   1800057ff:	0f 84 b1 fc ff ff    	je     0x1800054b6
   180005805:	45 31 e4             	xor    r12d,r12d
   180005808:	48 c7 44 24 40 00 00 	mov    QWORD PTR [rsp+0x40],0x0
   18000580f:	00 00 
   180005811:	31 ed                	xor    ebp,ebp
   180005813:	4c 8b 5c 24 48       	mov    r11,QWORD PTR [rsp+0x48]
   180005818:	48 89 94 24 a8 00 00 	mov    QWORD PTR [rsp+0xa8],rdx
   18000581f:	00 
   180005820:	48 89 9c 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],rbx
   180005827:	00 
   180005828:	4c 89 b4 24 98 00 00 	mov    QWORD PTR [rsp+0x98],r14
   18000582f:	00 
   180005830:	eb 16                	jmp    0x180005848
   180005832:	49 8d 04 ee          	lea    rax,[r14+rbp*8]
   180005836:	48 ff c5             	inc    rbp
   180005839:	48 89 38             	mov    QWORD PTR [rax],rdi
   18000583c:	49 ff c4             	inc    r12
   18000583f:	4d 39 e3             	cmp    r11,r12
   180005842:	0f 84 79 fc ff ff    	je     0x1800054c1
   180005848:	49 8b 00             	mov    rax,QWORD PTR [r8]
   18000584b:	4a 8b 3c e0          	mov    rdi,QWORD PTR [rax+r12*8]
   18000584f:	48 85 ff             	test   rdi,rdi
   180005852:	74 de                	je     0x180005832
   180005854:	48 8b 05 ed 57 00 00 	mov    rax,QWORD PTR [rip+0x57ed]        # 0x18000b048
   18000585b:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   18000585f:	48 85 c0             	test   rax,rax
   180005862:	74 3c                	je     0x1800058a0
   180005864:	ba 30 01 00 00       	mov    edx,0x130
   180005869:	48 89 f9             	mov    rcx,rdi
   18000586c:	4d 89 c6             	mov    r14,r8
   18000586f:	4c 89 d3             	mov    rbx,r10
   180005872:	ff d0                	call   rax
   180005874:	4c 8b 5c 24 48       	mov    r11,QWORD PTR [rsp+0x48]
   180005879:	49 89 da             	mov    r10,rbx
   18000587c:	48 8b 9c 24 a0 00 00 	mov    rbx,QWORD PTR [rsp+0xa0]
   180005883:	00 
   180005884:	48 8b 94 24 a8 00 00 	mov    rdx,QWORD PTR [rsp+0xa8]
   18000588b:	00 
   18000588c:	4d 89 f0             	mov    r8,r14
   18000588f:	4c 8b b4 24 98 00 00 	mov    r14,QWORD PTR [rsp+0x98]
   180005896:	00 
   180005897:	44 8b 4c 24 3c       	mov    r9d,DWORD PTR [rsp+0x3c]
   18000589c:	85 c0                	test   eax,eax
   18000589e:	74 92                	je     0x180005832
   1800058a0:	83 bf 2c 01 00 00 01 	cmp    DWORD PTR [rdi+0x12c],0x1
   1800058a7:	75 89                	jne    0x180005832
   1800058a9:	83 bf 20 01 00 00 03 	cmp    DWORD PTR [rdi+0x120],0x3
   1800058b0:	75 80                	jne    0x180005832
   1800058b2:	48 8b 4c 24 40       	mov    rcx,QWORD PTR [rsp+0x40]
   1800058b7:	48 8d 04 cd 00 00 00 	lea    rax,[rcx*8+0x0]
   1800058be:	00 
   1800058bf:	4c 01 e8             	add    rax,r13
   1800058c2:	48 ff c1             	inc    rcx
   1800058c5:	48 89 4c 24 40       	mov    QWORD PTR [rsp+0x40],rcx
   1800058ca:	48 89 38             	mov    QWORD PTR [rax],rdi
   1800058cd:	49 ff c4             	inc    r12
   1800058d0:	4d 39 e3             	cmp    r11,r12
   1800058d3:	0f 85 6f ff ff ff    	jne    0x180005848
   1800058d9:	e9 e3 fb ff ff       	jmp    0x1800054c1
   1800058de:	cc                   	int3
   1800058df:	cc                   	int3
   1800058e0:	48 83 ec 28          	sub    rsp,0x28
   1800058e4:	b8 01 00 00 00       	mov    eax,0x1
   1800058e9:	80 3d c8 59 00 00 00 	cmp    BYTE PTR [rip+0x59c8],0x0        # 0x18000b2b8
   1800058f0:	0f 85 4e 02 00 00    	jne    0x180005b44
   1800058f6:	8b 0d c4 59 00 00    	mov    ecx,DWORD PTR [rip+0x59c4]        # 0x18000b2c0
   1800058fc:	31 c0                	xor    eax,eax
   1800058fe:	83 f9 01             	cmp    ecx,0x1
   180005901:	0f 8f 3d 02 00 00    	jg     0x180005b44
   180005907:	ff c1                	inc    ecx
   180005909:	89 0d b1 59 00 00    	mov    DWORD PTR [rip+0x59b1],ecx        # 0x18000b2c0
   18000590f:	66 0f ef c0          	pxor   xmm0,xmm0
   180005913:	66 0f 7f 05 e5 59 00 	movdqa XMMWORD PTR [rip+0x59e5],xmm0        # 0x18000b300
   18000591a:	00 
   18000591b:	66 0f 7f 05 ed 59 00 	movdqa XMMWORD PTR [rip+0x59ed],xmm0        # 0x18000b310
   180005922:	00 
   180005923:	66 0f 7f 05 f5 59 00 	movdqa XMMWORD PTR [rip+0x59f5],xmm0        # 0x18000b320
   18000592a:	00 
   18000592b:	66 0f 7f 05 fd 59 00 	movdqa XMMWORD PTR [rip+0x59fd],xmm0        # 0x18000b330
   180005932:	00 
   180005933:	66 0f 7f 05 05 5a 00 	movdqa XMMWORD PTR [rip+0x5a05],xmm0        # 0x18000b340
   18000593a:	00 
   18000593b:	66 0f 7f 05 0d 5a 00 	movdqa XMMWORD PTR [rip+0x5a0d],xmm0        # 0x18000b350
   180005942:	00 
   180005943:	e8 58 c7 ff ff       	call   0x1800020a0
   180005948:	85 c0                	test   eax,eax
   18000594a:	0f 84 f9 01 00 00    	je     0x180005b49
   180005950:	83 3d 09 5a 00 00 00 	cmp    DWORD PTR [rip+0x5a09],0x0        # 0x18000b360
   180005957:	75 13                	jne    0x18000596c
   180005959:	e8 f2 01 00 00       	call   0x180005b50
   18000595e:	89 05 fc 59 00 00    	mov    DWORD PTR [rip+0x59fc],eax        # 0x18000b360
   180005964:	85 c0                	test   eax,eax
   180005966:	0f 84 dd 01 00 00    	je     0x180005b49
   18000596c:	48 8b 05 d5 56 00 00 	mov    rax,QWORD PTR [rip+0x56d5]        # 0x18000b048
   180005973:	8b 15 47 59 00 00    	mov    edx,DWORD PTR [rip+0x5947]        # 0x18000b2c0
   180005979:	48 8d 0d 67 47 00 00 	lea    rcx,[rip+0x4767]        # 0x18000a0e7
   180005980:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180005983:	48 8d 0d f5 36 00 00 	lea    rcx,[rip+0x36f5]        # 0x18000907f
   18000598a:	e8 71 07 00 00       	call   0x180006100
   18000598f:	48 89 05 6a 59 00 00 	mov    QWORD PTR [rip+0x596a],rax        # 0x18000b300
   180005996:	48 8d 0d 10 36 00 00 	lea    rcx,[rip+0x3610]        # 0x180008fad
   18000599d:	e8 5e 07 00 00       	call   0x180006100
   1800059a2:	48 89 05 5f 59 00 00 	mov    QWORD PTR [rip+0x595f],rax        # 0x18000b308
   1800059a9:	48 8d 0d ac 36 00 00 	lea    rcx,[rip+0x36ac]        # 0x18000905c
   1800059b0:	e8 4b 07 00 00       	call   0x180006100
   1800059b5:	48 89 05 54 59 00 00 	mov    QWORD PTR [rip+0x5954],rax        # 0x18000b310
   1800059bc:	48 8d 0d 6b 36 00 00 	lea    rcx,[rip+0x366b]        # 0x18000902e
   1800059c3:	e8 38 07 00 00       	call   0x180006100
   1800059c8:	48 89 05 49 59 00 00 	mov    QWORD PTR [rip+0x5949],rax        # 0x18000b318
   1800059cf:	48 8d 0d fc 35 00 00 	lea    rcx,[rip+0x35fc]        # 0x180008fd2
   1800059d6:	e8 25 07 00 00       	call   0x180006100
   1800059db:	48 89 05 3e 59 00 00 	mov    QWORD PTR [rip+0x593e],rax        # 0x18000b320
   1800059e2:	48 8d 0d 18 36 00 00 	lea    rcx,[rip+0x3618]        # 0x180009001
   1800059e9:	e8 12 07 00 00       	call   0x180006100
   1800059ee:	48 89 05 33 59 00 00 	mov    QWORD PTR [rip+0x5933],rax        # 0x18000b328
   1800059f5:	48 8d 0d a7 36 00 00 	lea    rcx,[rip+0x36a7]        # 0x1800090a3
   1800059fc:	e8 ff 06 00 00       	call   0x180006100
   180005a01:	48 89 05 28 59 00 00 	mov    QWORD PTR [rip+0x5928],rax        # 0x18000b330
   180005a08:	48 8b 05 39 56 00 00 	mov    rax,QWORD PTR [rip+0x5639]        # 0x18000b048
   180005a0f:	48 8d 0d 34 3b 00 00 	lea    rcx,[rip+0x3b34]        # 0x18000954a
   180005a16:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180005a19:	48 8d 0d 13 3a 00 00 	lea    rcx,[rip+0x3a13]        # 0x180009433
   180005a20:	e8 fb 08 00 00       	call   0x180006320
   180005a25:	48 89 05 0c 59 00 00 	mov    QWORD PTR [rip+0x590c],rax        # 0x18000b338
   180005a2c:	48 8d 0d de 39 00 00 	lea    rcx,[rip+0x39de]        # 0x180009411
   180005a33:	e8 e8 08 00 00       	call   0x180006320
   180005a38:	48 89 05 01 59 00 00 	mov    QWORD PTR [rip+0x5901],rax        # 0x18000b340
   180005a3f:	48 8d 0d a9 39 00 00 	lea    rcx,[rip+0x39a9]        # 0x1800093ef
   180005a46:	e8 d5 08 00 00       	call   0x180006320
   180005a4b:	48 89 05 f6 58 00 00 	mov    QWORD PTR [rip+0x58f6],rax        # 0x18000b348
   180005a52:	48 8d 0d 74 39 00 00 	lea    rcx,[rip+0x3974]        # 0x1800093cd
   180005a59:	e8 c2 08 00 00       	call   0x180006320
   180005a5e:	48 89 05 eb 58 00 00 	mov    QWORD PTR [rip+0x58eb],rax        # 0x18000b350
   180005a65:	48 8d 0d 3f 39 00 00 	lea    rcx,[rip+0x393f]        # 0x1800093ab
   180005a6c:	e8 af 08 00 00       	call   0x180006320
   180005a71:	48 89 05 e0 58 00 00 	mov    QWORD PTR [rip+0x58e0],rax        # 0x18000b358
   180005a78:	48 8b 05 c9 55 00 00 	mov    rax,QWORD PTR [rip+0x55c9]        # 0x18000b048
   180005a7f:	48 8d 0d f8 3a 00 00 	lea    rcx,[rip+0x3af8]        # 0x18000957e
   180005a86:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180005a89:	66 0f ef c0          	pxor   xmm0,xmm0
   180005a8d:	66 0f 6f 0d 9b 58 00 	movdqa xmm1,XMMWORD PTR [rip+0x589b]        # 0x18000b330
   180005a94:	00 
   180005a95:	66 0f 76 c8          	pcmpeqd xmm1,xmm0
   180005a99:	66 0f 70 d1 b1       	pshufd xmm2,xmm1,0xb1
   180005a9e:	66 0f db d1          	pand   xmm2,xmm1
   180005aa2:	66 0f 6f 0d 76 58 00 	movdqa xmm1,XMMWORD PTR [rip+0x5876]        # 0x18000b320
   180005aa9:	00 
   180005aaa:	66 0f 76 c8          	pcmpeqd xmm1,xmm0
   180005aae:	66 0f 70 d9 b1       	pshufd xmm3,xmm1,0xb1
   180005ab3:	66 0f db d9          	pand   xmm3,xmm1
   180005ab7:	66 0f 6b da          	packssdw xmm3,xmm2
   180005abb:	66 0f 6f 0d 4d 58 00 	movdqa xmm1,XMMWORD PTR [rip+0x584d]        # 0x18000b310
   180005ac2:	00 
   180005ac3:	66 0f 76 c8          	pcmpeqd xmm1,xmm0
   180005ac7:	66 0f 70 d1 b1       	pshufd xmm2,xmm1,0xb1
   180005acc:	66 0f db d1          	pand   xmm2,xmm1
   180005ad0:	66 0f 6f 0d 28 58 00 	movdqa xmm1,XMMWORD PTR [rip+0x5828]        # 0x18000b300
   180005ad7:	00 
   180005ad8:	66 0f 76 c8          	pcmpeqd xmm1,xmm0
   180005adc:	66 0f 70 e1 b1       	pshufd xmm4,xmm1,0xb1
   180005ae1:	66 0f db e1          	pand   xmm4,xmm1
   180005ae5:	66 0f 6b e2          	packssdw xmm4,xmm2
   180005ae9:	66 0f 6b e3          	packssdw xmm4,xmm3
   180005aed:	66 0f d7 c4          	pmovmskb eax,xmm4
   180005af1:	a9 aa aa 00 00       	test   eax,0xaaaa
   180005af6:	75 51                	jne    0x180005b49
   180005af8:	66 0f 6f 0d 50 58 00 	movdqa xmm1,XMMWORD PTR [rip+0x5850]        # 0x18000b350
   180005aff:	00 
   180005b00:	66 0f 76 c8          	pcmpeqd xmm1,xmm0
   180005b04:	66 0f 76 05 34 58 00 	pcmpeqd xmm0,XMMWORD PTR [rip+0x5834]        # 0x18000b340
   180005b0b:	00 
   180005b0c:	66 0f 6f d0          	movdqa xmm2,xmm0
   180005b10:	0f c6 d1 dd          	shufps xmm2,xmm1,0xdd
   180005b14:	0f c6 c1 88          	shufps xmm0,xmm1,0x88
   180005b18:	0f 54 c2             	andps  xmm0,xmm2
   180005b1b:	0f 50 c0             	movmskps eax,xmm0
   180005b1e:	84 c0                	test   al,al
   180005b20:	b8 00 00 00 00       	mov    eax,0x0
   180005b25:	75 1d                	jne    0x180005b44
   180005b27:	c6 05 8a 57 00 00 01 	mov    BYTE PTR [rip+0x578a],0x1        # 0x18000b2b8
   180005b2e:	48 8b 05 13 55 00 00 	mov    rax,QWORD PTR [rip+0x5513]        # 0x18000b048
   180005b35:	48 8d 0d 83 3e 00 00 	lea    rcx,[rip+0x3e83]        # 0x1800099bf
   180005b3c:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180005b3f:	b8 01 00 00 00       	mov    eax,0x1
   180005b44:	48 83 c4 28          	add    rsp,0x28
   180005b48:	c3                   	ret
   180005b49:	31 c0                	xor    eax,eax
   180005b4b:	48 83 c4 28          	add    rsp,0x28
   180005b4f:	c3                   	ret
   180005b50:	56                   	push   rsi
   180005b51:	48 81 ec e0 04 00 00 	sub    rsp,0x4e0
   180005b58:	c6 05 11 58 00 00 00 	mov    BYTE PTR [rip+0x5811],0x0        # 0x18000b370
   180005b5f:	c6 05 0a 5a 00 00 00 	mov    BYTE PTR [rip+0x5a0a],0x0        # 0x18000b570
   180005b66:	48 8d 0d d3 28 00 00 	lea    rcx,[rip+0x28d3]        # 0x180008440
   180005b6d:	e8 be 0e 00 00       	call   0x180006a30
   180005b72:	89 c1                	mov    ecx,eax
   180005b74:	b8 01 00 00 00       	mov    eax,0x1
   180005b79:	85 c9                	test   ecx,ecx
   180005b7b:	74 09                	je     0x180005b86
   180005b7d:	48 81 c4 e0 04 00 00 	add    rsp,0x4e0
   180005b84:	5e                   	pop    rsi
   180005b85:	c3                   	ret
   180005b86:	48 8d 4c 24 20       	lea    rcx,[rsp+0x20]
   180005b8b:	e8 30 15 00 00       	call   0x1800070c0
   180005b90:	85 c0                	test   eax,eax
   180005b92:	0f 84 26 01 00 00    	je     0x180005cbe
   180005b98:	0f b6 54 24 20       	movzx  edx,BYTE PTR [rsp+0x20]
   180005b9d:	84 d2                	test   dl,dl
   180005b9f:	74 61                	je     0x180005c02
   180005ba1:	b9 01 00 00 00       	mov    ecx,0x1
   180005ba6:	31 c0                	xor    eax,eax
   180005ba8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   180005baf:	00 
   180005bb0:	88 94 04 20 02 00 00 	mov    BYTE PTR [rsp+rax*1+0x220],dl
   180005bb7:	0f b6 54 0c 20       	movzx  edx,BYTE PTR [rsp+rcx*1+0x20]
   180005bbc:	84 d2                	test   dl,dl
   180005bbe:	74 46                	je     0x180005c06
   180005bc0:	88 94 04 21 02 00 00 	mov    BYTE PTR [rsp+rax*1+0x221],dl
   180005bc7:	0f b6 54 0c 21       	movzx  edx,BYTE PTR [rsp+rcx*1+0x21]
   180005bcc:	84 d2                	test   dl,dl
   180005bce:	74 3b                	je     0x180005c0b
   180005bd0:	88 94 04 22 02 00 00 	mov    BYTE PTR [rsp+rax*1+0x222],dl
   180005bd7:	0f b6 54 0c 22       	movzx  edx,BYTE PTR [rsp+rcx*1+0x22]
   180005bdc:	84 d2                	test   dl,dl
   180005bde:	74 31                	je     0x180005c11
   180005be0:	48 3d bc 02 00 00    	cmp    rax,0x2bc
   180005be6:	74 2f                	je     0x180005c17
   180005be8:	88 94 04 23 02 00 00 	mov    BYTE PTR [rsp+rax*1+0x223],dl
   180005bef:	48 83 c0 04          	add    rax,0x4
   180005bf3:	0f b6 54 0c 23       	movzx  edx,BYTE PTR [rsp+rcx*1+0x23]
   180005bf8:	48 83 c1 04          	add    rcx,0x4
   180005bfc:	84 d2                	test   dl,dl
   180005bfe:	75 b0                	jne    0x180005bb0
   180005c00:	eb 1a                	jmp    0x180005c1c
   180005c02:	31 c9                	xor    ecx,ecx
   180005c04:	eb 37                	jmp    0x180005c3d
   180005c06:	48 89 c8             	mov    rax,rcx
   180005c09:	eb 11                	jmp    0x180005c1c
   180005c0b:	48 83 c0 02          	add    rax,0x2
   180005c0f:	eb 0b                	jmp    0x180005c1c
   180005c11:	48 83 c0 03          	add    rax,0x3
   180005c15:	eb 05                	jmp    0x180005c1c
   180005c17:	b8 bf 02 00 00       	mov    eax,0x2bf
   180005c1c:	0f b6 8c 04 1f 02 00 	movzx  ecx,BYTE PTR [rsp+rax*1+0x21f]
   180005c23:	00 
   180005c24:	83 f9 2f             	cmp    ecx,0x2f
   180005c27:	74 05                	je     0x180005c2e
   180005c29:	83 f9 5c             	cmp    ecx,0x5c
   180005c2c:	75 67                	jne    0x180005c95
   180005c2e:	48 89 c1             	mov    rcx,rax
   180005c31:	48 89 c8             	mov    rax,rcx
   180005c34:	48 81 f9 be 02 00 00 	cmp    rcx,0x2be
   180005c3b:	77 79                	ja     0x180005cb6
   180005c3d:	b0 6d                	mov    al,0x6d
   180005c3f:	ba 01 00 00 00       	mov    edx,0x1
   180005c44:	4c 8d 05 26 36 00 00 	lea    r8,[rip+0x3626]        # 0x180009271
   180005c4b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   180005c50:	4c 8d 49 01          	lea    r9,[rcx+0x1]
   180005c54:	88 84 0c 20 02 00 00 	mov    BYTE PTR [rsp+rcx*1+0x220],al
   180005c5b:	42 0f b6 04 02       	movzx  eax,BYTE PTR [rdx+r8*1]
   180005c60:	48 83 fa 34          	cmp    rdx,0x34
   180005c64:	74 0f                	je     0x180005c75
   180005c66:	48 ff c2             	inc    rdx
   180005c69:	48 81 f9 be 02 00 00 	cmp    rcx,0x2be
   180005c70:	4c 89 c9             	mov    rcx,r9
   180005c73:	72 db                	jb     0x180005c50
   180005c75:	42 c6 84 0c 20 02 00 	mov    BYTE PTR [rsp+r9*1+0x220],0x0
   180005c7c:	00 00 
   180005c7e:	84 c0                	test   al,al
   180005c80:	75 3c                	jne    0x180005cbe
   180005c82:	48 8d 8c 24 20 02 00 	lea    rcx,[rsp+0x220]
   180005c89:	00 
   180005c8a:	e8 a1 0d 00 00       	call   0x180006a30
   180005c8f:	85 c0                	test   eax,eax
   180005c91:	75 6e                	jne    0x180005d01
   180005c93:	eb 29                	jmp    0x180005cbe
   180005c95:	48 8d 48 01          	lea    rcx,[rax+0x1]
   180005c99:	48 81 f9 bf 02 00 00 	cmp    rcx,0x2bf
   180005ca0:	77 14                	ja     0x180005cb6
   180005ca2:	c6 84 04 20 02 00 00 	mov    BYTE PTR [rsp+rax*1+0x220],0x2f
   180005ca9:	2f 
   180005caa:	48 89 c8             	mov    rax,rcx
   180005cad:	48 81 f9 be 02 00 00 	cmp    rcx,0x2be
   180005cb4:	76 87                	jbe    0x180005c3d
   180005cb6:	c6 84 04 20 02 00 00 	mov    BYTE PTR [rsp+rax*1+0x220],0x0
   180005cbd:	00 
   180005cbe:	48 8d 4c 24 20       	lea    rcx,[rsp+0x20]
   180005cc3:	e8 f8 13 00 00       	call   0x1800070c0
   180005cc8:	85 c0                	test   eax,eax
   180005cca:	74 25                	je     0x180005cf1
   180005ccc:	48 c7 c0 ff ff ff ff 	mov    rax,0xffffffffffffffff
   180005cd3:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nop WORD PTR [rax+rax*1+0x0]
   180005cda:	84 00 00 00 00 00 
   180005ce0:	80 7c 04 21 00       	cmp    BYTE PTR [rsp+rax*1+0x21],0x0
   180005ce5:	48 8d 40 01          	lea    rax,[rax+0x1]
   180005ce9:	75 f5                	jne    0x180005ce0
   180005ceb:	48 83 f8 12          	cmp    rax,0x12
   180005cef:	73 53                	jae    0x180005d44
   180005cf1:	48 8d 0d 78 27 00 00 	lea    rcx,[rip+0x2778]        # 0x180008470
   180005cf8:	e8 33 0d 00 00       	call   0x180006a30
   180005cfd:	85 c0                	test   eax,eax
   180005cff:	74 0e                	je     0x180005d0f
   180005d01:	b8 01 00 00 00       	mov    eax,0x1
   180005d06:	48 81 c4 e0 04 00 00 	add    rsp,0x4e0
   180005d0d:	5e                   	pop    rsi
   180005d0e:	c3                   	ret
   180005d0f:	48 8d 0d 8a 27 00 00 	lea    rcx,[rip+0x278a]        # 0x1800084a0
   180005d16:	e8 15 0d 00 00       	call   0x180006a30
   180005d1b:	85 c0                	test   eax,eax
   180005d1d:	b8 01 00 00 00       	mov    eax,0x1
   180005d22:	0f 85 55 fe ff ff    	jne    0x180005b7d
   180005d28:	48 8b 05 19 53 00 00 	mov    rax,QWORD PTR [rip+0x5319]        # 0x18000b048
   180005d2f:	48 8d 0d b9 3e 00 00 	lea    rcx,[rip+0x3eb9]        # 0x180009bef
   180005d36:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180005d39:	31 c0                	xor    eax,eax
   180005d3b:	48 81 c4 e0 04 00 00 	add    rsp,0x4e0
   180005d42:	5e                   	pop    rsi
   180005d43:	c3                   	ret
   180005d44:	31 f6                	xor    esi,esi
   180005d46:	eb 18                	jmp    0x180005d60
   180005d48:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   180005d4f:	00 
   180005d50:	48 8d 4e 01          	lea    rcx,[rsi+0x1]
   180005d54:	48 83 c6 13          	add    rsi,0x13
   180005d58:	48 39 c6             	cmp    rsi,rax
   180005d5b:	48 89 ce             	mov    rsi,rcx
   180005d5e:	77 91                	ja     0x180005cf1
   180005d60:	0f b6 4c 34 20       	movzx  ecx,BYTE PTR [rsp+rsi*1+0x20]
   180005d65:	8d 51 bf             	lea    edx,[rcx-0x41]
   180005d68:	44 8d 41 20          	lea    r8d,[rcx+0x20]
   180005d6c:	80 fa 1a             	cmp    dl,0x1a
   180005d6f:	41 0f b6 d0          	movzx  edx,r8b
   180005d73:	0f 43 d1             	cmovae edx,ecx
   180005d76:	80 fa 5c             	cmp    dl,0x5c
   180005d79:	75 d5                	jne    0x180005d50
   180005d7b:	0f b6 4c 34 21       	movzx  ecx,BYTE PTR [rsp+rsi*1+0x21]
   180005d80:	8d 51 bf             	lea    edx,[rcx-0x41]
   180005d83:	44 8d 41 20          	lea    r8d,[rcx+0x20]
   180005d87:	80 fa 1a             	cmp    dl,0x1a
   180005d8a:	41 0f b6 d0          	movzx  edx,r8b
   180005d8e:	0f 43 d1             	cmovae edx,ecx
   180005d91:	80 fa 73             	cmp    dl,0x73
   180005d94:	75 ba                	jne    0x180005d50
   180005d96:	0f b6 4c 34 22       	movzx  ecx,BYTE PTR [rsp+rsi*1+0x22]
   180005d9b:	8d 51 bf             	lea    edx,[rcx-0x41]
   180005d9e:	44 8d 41 20          	lea    r8d,[rcx+0x20]
   180005da2:	80 fa 1a             	cmp    dl,0x1a
   180005da5:	41 0f b6 d0          	movzx  edx,r8b
   180005da9:	0f 43 d1             	cmovae edx,ecx
   180005dac:	80 fa 74             	cmp    dl,0x74
   180005daf:	75 9f                	jne    0x180005d50
   180005db1:	0f b6 4c 34 23       	movzx  ecx,BYTE PTR [rsp+rsi*1+0x23]
   180005db6:	8d 51 bf             	lea    edx,[rcx-0x41]
   180005db9:	44 8d 41 20          	lea    r8d,[rcx+0x20]
   180005dbd:	80 fa 1a             	cmp    dl,0x1a
   180005dc0:	41 0f b6 d0          	movzx  edx,r8b
   180005dc4:	0f 43 d1             	cmovae edx,ecx
   180005dc7:	80 fa 65             	cmp    dl,0x65
   180005dca:	75 84                	jne    0x180005d50
   180005dcc:	0f b6 4c 34 24       	movzx  ecx,BYTE PTR [rsp+rsi*1+0x24]
   180005dd1:	8d 51 bf             	lea    edx,[rcx-0x41]
   180005dd4:	44 8d 41 20          	lea    r8d,[rcx+0x20]
   180005dd8:	80 fa 1a             	cmp    dl,0x1a
   180005ddb:	41 0f b6 d0          	movzx  edx,r8b
   180005ddf:	0f 43 d1             	cmovae edx,ecx
   180005de2:	80 fa 61             	cmp    dl,0x61
   180005de5:	0f 85 65 ff ff ff    	jne    0x180005d50
   180005deb:	0f b6 4c 34 25       	movzx  ecx,BYTE PTR [rsp+rsi*1+0x25]
   180005df0:	8d 51 bf             	lea    edx,[rcx-0x41]
   180005df3:	44 8d 41 20          	lea    r8d,[rcx+0x20]
   180005df7:	80 fa 1a             	cmp    dl,0x1a
   180005dfa:	41 0f b6 d0          	movzx  edx,r8b
   180005dfe:	0f 43 d1             	cmovae edx,ecx
   180005e01:	80 fa 6d             	cmp    dl,0x6d
   180005e04:	0f 85 46 ff ff ff    	jne    0x180005d50
   180005e0a:	0f b6 4c 34 26       	movzx  ecx,BYTE PTR [rsp+rsi*1+0x26]
   180005e0f:	8d 51 bf             	lea    edx,[rcx-0x41]
   180005e12:	44 8d 41 20          	lea    r8d,[rcx+0x20]
   180005e16:	80 fa 1a             	cmp    dl,0x1a
   180005e19:	41 0f b6 d0          	movzx  edx,r8b
   180005e1d:	0f 43 d1             	cmovae edx,ecx
   180005e20:	80 fa 61             	cmp    dl,0x61
   180005e23:	0f 85 27 ff ff ff    	jne    0x180005d50
   180005e29:	0f b6 4c 34 27       	movzx  ecx,BYTE PTR [rsp+rsi*1+0x27]
   180005e2e:	8d 51 bf             	lea    edx,[rcx-0x41]
   180005e31:	44 8d 41 20          	lea    r8d,[rcx+0x20]
   180005e35:	80 fa 1a             	cmp    dl,0x1a
   180005e38:	41 0f b6 d0          	movzx  edx,r8b
   180005e3c:	0f 43 d1             	cmovae edx,ecx
   180005e3f:	80 fa 70             	cmp    dl,0x70
   180005e42:	0f 85 08 ff ff ff    	jne    0x180005d50
   180005e48:	0f b6 4c 34 28       	movzx  ecx,BYTE PTR [rsp+rsi*1+0x28]
   180005e4d:	8d 51 bf             	lea    edx,[rcx-0x41]
   180005e50:	44 8d 41 20          	lea    r8d,[rcx+0x20]
   180005e54:	80 fa 1a             	cmp    dl,0x1a
   180005e57:	41 0f b6 d0          	movzx  edx,r8b
   180005e5b:	0f 43 d1             	cmovae edx,ecx
   180005e5e:	80 fa 70             	cmp    dl,0x70
   180005e61:	0f 85 e9 fe ff ff    	jne    0x180005d50
   180005e67:	0f b6 4c 34 29       	movzx  ecx,BYTE PTR [rsp+rsi*1+0x29]
   180005e6c:	8d 51 bf             	lea    edx,[rcx-0x41]
   180005e6f:	44 8d 41 20          	lea    r8d,[rcx+0x20]
   180005e73:	80 fa 1a             	cmp    dl,0x1a
   180005e76:	41 0f b6 d0          	movzx  edx,r8b
   180005e7a:	0f 43 d1             	cmovae edx,ecx
   180005e7d:	80 fa 73             	cmp    dl,0x73
   180005e80:	0f 85 ca fe ff ff    	jne    0x180005d50
   180005e86:	0f b6 4c 34 2a       	movzx  ecx,BYTE PTR [rsp+rsi*1+0x2a]
   180005e8b:	8d 51 bf             	lea    edx,[rcx-0x41]
   180005e8e:	44 8d 41 20          	lea    r8d,[rcx+0x20]
   180005e92:	80 fa 1a             	cmp    dl,0x1a
   180005e95:	41 0f b6 d0          	movzx  edx,r8b
   180005e99:	0f 43 d1             	cmovae edx,ecx
   180005e9c:	80 fa 5c             	cmp    dl,0x5c
   180005e9f:	0f 85 ab fe ff ff    	jne    0x180005d50
   180005ea5:	0f b6 4c 34 2b       	movzx  ecx,BYTE PTR [rsp+rsi*1+0x2b]
   180005eaa:	8d 51 bf             	lea    edx,[rcx-0x41]
   180005ead:	44 8d 41 20          	lea    r8d,[rcx+0x20]
   180005eb1:	80 fa 1a             	cmp    dl,0x1a
   180005eb4:	41 0f b6 d0          	movzx  edx,r8b
   180005eb8:	0f 43 d1             	cmovae edx,ecx
   180005ebb:	80 fa 63             	cmp    dl,0x63
   180005ebe:	0f 85 8c fe ff ff    	jne    0x180005d50
   180005ec4:	0f b6 4c 34 2c       	movzx  ecx,BYTE PTR [rsp+rsi*1+0x2c]
   180005ec9:	8d 51 bf             	lea    edx,[rcx-0x41]
   180005ecc:	44 8d 41 20          	lea    r8d,[rcx+0x20]
   180005ed0:	80 fa 1a             	cmp    dl,0x1a
   180005ed3:	41 0f b6 d0          	movzx  edx,r8b
   180005ed7:	0f 43 d1             	cmovae edx,ecx
   180005eda:	80 fa 6f             	cmp    dl,0x6f
   180005edd:	0f 85 6d fe ff ff    	jne    0x180005d50
   180005ee3:	0f b6 4c 34 2d       	movzx  ecx,BYTE PTR [rsp+rsi*1+0x2d]
   180005ee8:	8d 51 bf             	lea    edx,[rcx-0x41]
   180005eeb:	44 8d 41 20          	lea    r8d,[rcx+0x20]
   180005eef:	80 fa 1a             	cmp    dl,0x1a
   180005ef2:	41 0f b6 d0          	movzx  edx,r8b
   180005ef6:	0f 43 d1             	cmovae edx,ecx
   180005ef9:	80 fa 6d             	cmp    dl,0x6d
   180005efc:	0f 85 4e fe ff ff    	jne    0x180005d50
   180005f02:	0f b6 4c 34 2e       	movzx  ecx,BYTE PTR [rsp+rsi*1+0x2e]
   180005f07:	8d 51 bf             	lea    edx,[rcx-0x41]
   180005f0a:	44 8d 41 20          	lea    r8d,[rcx+0x20]
   180005f0e:	80 fa 1a             	cmp    dl,0x1a
   180005f11:	41 0f b6 d0          	movzx  edx,r8b
   180005f15:	0f 43 d1             	cmovae edx,ecx
   180005f18:	80 fa 6d             	cmp    dl,0x6d
   180005f1b:	0f 85 2f fe ff ff    	jne    0x180005d50
   180005f21:	0f b6 4c 34 2f       	movzx  ecx,BYTE PTR [rsp+rsi*1+0x2f]
   180005f26:	8d 51 bf             	lea    edx,[rcx-0x41]
   180005f29:	44 8d 41 20          	lea    r8d,[rcx+0x20]
   180005f2d:	80 fa 1a             	cmp    dl,0x1a
   180005f30:	41 0f b6 d0          	movzx  edx,r8b
   180005f34:	0f 43 d1             	cmovae edx,ecx
   180005f37:	80 fa 6f             	cmp    dl,0x6f
   180005f3a:	0f 85 10 fe ff ff    	jne    0x180005d50
   180005f40:	0f b6 4c 34 30       	movzx  ecx,BYTE PTR [rsp+rsi*1+0x30]
   180005f45:	8d 51 bf             	lea    edx,[rcx-0x41]
   180005f48:	44 8d 41 20          	lea    r8d,[rcx+0x20]
   180005f4c:	80 fa 1a             	cmp    dl,0x1a
   180005f4f:	41 0f b6 d0          	movzx  edx,r8b
   180005f53:	0f 43 d1             	cmovae edx,ecx
   180005f56:	80 fa 6e             	cmp    dl,0x6e
   180005f59:	0f 85 f1 fd ff ff    	jne    0x180005d50
   180005f5f:	0f b6 4c 34 31       	movzx  ecx,BYTE PTR [rsp+rsi*1+0x31]
   180005f64:	8d 51 bf             	lea    edx,[rcx-0x41]
   180005f67:	44 8d 41 20          	lea    r8d,[rcx+0x20]
   180005f6b:	80 fa 1a             	cmp    dl,0x1a
   180005f6e:	41 0f b6 d0          	movzx  edx,r8b
   180005f72:	0f 43 d1             	cmovae edx,ecx
   180005f75:	80 fa 5c             	cmp    dl,0x5c
   180005f78:	0f 85 d2 fd ff ff    	jne    0x180005d50
   180005f7e:	85 f6                	test   esi,esi
   180005f80:	0f 88 6b fd ff ff    	js     0x180005cf1
   180005f86:	41 89 f0             	mov    r8d,esi
   180005f89:	41 81 e0 ff ff ff 7f 	and    r8d,0x7fffffff
   180005f90:	49 8d 80 4b fd ff ff 	lea    rax,[r8-0x2b5]
   180005f97:	48 3d 40 fd ff ff    	cmp    rax,0xfffffffffffffd40
   180005f9d:	0f 82 4e fd ff ff    	jb     0x180005cf1
   180005fa3:	49 83 c0 0a          	add    r8,0xa
   180005fa7:	48 8d 8c 24 20 02 00 	lea    rcx,[rsp+0x220]
   180005fae:	00 
   180005faf:	48 8d 54 24 20       	lea    rdx,[rsp+0x20]
   180005fb4:	e8 47 b0 ff ff       	call   0x180001000
   180005fb9:	81 e6 ff ff ff 7f    	and    esi,0x7fffffff
   180005fbf:	81 fe b5 02 00 00    	cmp    esi,0x2b5
   180005fc5:	b8 b5 02 00 00       	mov    eax,0x2b5
   180005fca:	0f 42 c6             	cmovb  eax,esi
   180005fcd:	c6 84 04 2a 02 00 00 	mov    BYTE PTR [rsp+rax*1+0x22a],0x0
   180005fd4:	00 
   180005fd5:	0f b6 94 24 20 02 00 	movzx  edx,BYTE PTR [rsp+0x220]
   180005fdc:	00 
   180005fdd:	31 c0                	xor    eax,eax
   180005fdf:	84 d2                	test   dl,dl
   180005fe1:	0f 84 ac 00 00 00    	je     0x180006093
   180005fe7:	88 94 04 20 02 00 00 	mov    BYTE PTR [rsp+rax*1+0x220],dl
   180005fee:	0f b6 8c 04 21 02 00 	movzx  ecx,BYTE PTR [rsp+rax*1+0x221]
   180005ff5:	00 
   180005ff6:	84 c9                	test   cl,cl
   180005ff8:	74 4a                	je     0x180006044
   180005ffa:	88 8c 04 21 02 00 00 	mov    BYTE PTR [rsp+rax*1+0x221],cl
   180006001:	0f b6 8c 04 22 02 00 	movzx  ecx,BYTE PTR [rsp+rax*1+0x222]
   180006008:	00 
   180006009:	84 c9                	test   cl,cl
   18000600b:	74 3c                	je     0x180006049
   18000600d:	88 8c 04 22 02 00 00 	mov    BYTE PTR [rsp+rax*1+0x222],cl
   180006014:	0f b6 94 04 23 02 00 	movzx  edx,BYTE PTR [rsp+rax*1+0x223]
   18000601b:	00 
   18000601c:	84 d2                	test   dl,dl
   18000601e:	74 2f                	je     0x18000604f
   180006020:	48 3d bc 02 00 00    	cmp    rax,0x2bc
   180006026:	74 30                	je     0x180006058
   180006028:	48 8d 48 04          	lea    rcx,[rax+0x4]
   18000602c:	88 94 04 23 02 00 00 	mov    BYTE PTR [rsp+rax*1+0x223],dl
   180006033:	0f b6 94 04 24 02 00 	movzx  edx,BYTE PTR [rsp+rax*1+0x224]
   18000603a:	00 
   18000603b:	48 89 c8             	mov    rax,rcx
   18000603e:	84 d2                	test   dl,dl
   180006040:	75 a5                	jne    0x180005fe7
   180006042:	eb 19                	jmp    0x18000605d
   180006044:	48 ff c0             	inc    rax
   180006047:	eb 0a                	jmp    0x180006053
   180006049:	48 83 c0 02          	add    rax,0x2
   18000604d:	eb 04                	jmp    0x180006053
   18000604f:	48 83 c0 03          	add    rax,0x3
   180006053:	48 89 c1             	mov    rcx,rax
   180006056:	eb 05                	jmp    0x18000605d
   180006058:	b9 bf 02 00 00       	mov    ecx,0x2bf
   18000605d:	0f b6 84 0c 1f 02 00 	movzx  eax,BYTE PTR [rsp+rcx*1+0x21f]
   180006064:	00 
   180006065:	83 f8 2f             	cmp    eax,0x2f
   180006068:	74 05                	je     0x18000606f
   18000606a:	83 f8 5c             	cmp    eax,0x5c
   18000606d:	75 05                	jne    0x180006074
   18000606f:	48 89 c8             	mov    rax,rcx
   180006072:	eb 14                	jmp    0x180006088
   180006074:	48 8d 41 01          	lea    rax,[rcx+0x1]
   180006078:	48 3d bf 02 00 00    	cmp    rax,0x2bf
   18000607e:	77 70                	ja     0x1800060f0
   180006080:	c6 84 0c 20 02 00 00 	mov    BYTE PTR [rsp+rcx*1+0x220],0x2f
   180006087:	2f 
   180006088:	48 89 c1             	mov    rcx,rax
   18000608b:	48 3d be 02 00 00    	cmp    rax,0x2be
   180006091:	77 5d                	ja     0x1800060f0
   180006093:	b1 77                	mov    cl,0x77
   180006095:	ba 01 00 00 00       	mov    edx,0x1
   18000609a:	4c 8d 05 05 32 00 00 	lea    r8,[rip+0x3205]        # 0x1800092a6
   1800060a1:	4c 8d 48 01          	lea    r9,[rax+0x1]
   1800060a5:	88 8c 04 20 02 00 00 	mov    BYTE PTR [rsp+rax*1+0x220],cl
   1800060ac:	42 0f b6 0c 02       	movzx  ecx,BYTE PTR [rdx+r8*1]
   1800060b1:	48 83 fa 32          	cmp    rdx,0x32
   1800060b5:	74 0e                	je     0x1800060c5
   1800060b7:	48 ff c2             	inc    rdx
   1800060ba:	48 3d be 02 00 00    	cmp    rax,0x2be
   1800060c0:	4c 89 c8             	mov    rax,r9
   1800060c3:	72 dc                	jb     0x1800060a1
   1800060c5:	42 c6 84 0c 20 02 00 	mov    BYTE PTR [rsp+r9*1+0x220],0x0
   1800060cc:	00 00 
   1800060ce:	84 c9                	test   cl,cl
   1800060d0:	0f 85 1b fc ff ff    	jne    0x180005cf1
   1800060d6:	48 8d 8c 24 20 02 00 	lea    rcx,[rsp+0x220]
   1800060dd:	00 
   1800060de:	e8 4d 09 00 00       	call   0x180006a30
   1800060e3:	85 c0                	test   eax,eax
   1800060e5:	0f 85 16 fc ff ff    	jne    0x180005d01
   1800060eb:	e9 01 fc ff ff       	jmp    0x180005cf1
   1800060f0:	c6 84 0c 20 02 00 00 	mov    BYTE PTR [rsp+rcx*1+0x220],0x0
   1800060f7:	00 
   1800060f8:	e9 f4 fb ff ff       	jmp    0x180005cf1
   1800060fd:	cc                   	int3
   1800060fe:	cc                   	int3
   1800060ff:	cc                   	int3
   180006100:	56                   	push   rsi
   180006101:	48 81 ec 20 03 00 00 	sub    rsp,0x320
   180006108:	48 89 ca             	mov    rdx,rcx
   18000610b:	44 0f b6 0d 5d 52 00 	movzx  r9d,BYTE PTR [rip+0x525d]        # 0x18000b370
   180006112:	00 
   180006113:	31 c0                	xor    eax,eax
   180006115:	45 84 c9             	test   r9b,r9b
   180006118:	0f 84 b8 00 00 00    	je     0x1800061d6
   18000611e:	48 8d 0d 4b 52 00 00 	lea    rcx,[rip+0x524b]        # 0x18000b370
   180006125:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   18000612c:	00 00 00 00 
   180006130:	44 88 4c 04 20       	mov    BYTE PTR [rsp+rax*1+0x20],r9b
   180006135:	44 0f b6 44 08 01    	movzx  r8d,BYTE PTR [rax+rcx*1+0x1]
   18000613b:	45 84 c0             	test   r8b,r8b
   18000613e:	74 76                	je     0x1800061b6
   180006140:	44 88 44 04 21       	mov    BYTE PTR [rsp+rax*1+0x21],r8b
   180006145:	44 0f b6 44 08 02    	movzx  r8d,BYTE PTR [rax+rcx*1+0x2]
   18000614b:	45 84 c0             	test   r8b,r8b
   18000614e:	74 6b                	je     0x1800061bb
   180006150:	44 88 44 04 22       	mov    BYTE PTR [rsp+rax*1+0x22],r8b
   180006155:	44 0f b6 4c 08 03    	movzx  r9d,BYTE PTR [rax+rcx*1+0x3]
   18000615b:	45 84 c9             	test   r9b,r9b
   18000615e:	74 61                	je     0x1800061c1
   180006160:	48 3d fc 02 00 00    	cmp    rax,0x2fc
   180006166:	0f 84 74 01 00 00    	je     0x1800062e0
   18000616c:	4c 8d 40 04          	lea    r8,[rax+0x4]
   180006170:	44 88 4c 04 23       	mov    BYTE PTR [rsp+rax*1+0x23],r9b
   180006175:	44 0f b6 4c 08 04    	movzx  r9d,BYTE PTR [rax+rcx*1+0x4]
   18000617b:	4c 89 c0             	mov    rax,r8
   18000617e:	45 84 c9             	test   r9b,r9b
   180006181:	75 ad                	jne    0x180006130
   180006183:	42 0f b6 44 04 1f    	movzx  eax,BYTE PTR [rsp+r8*1+0x1f]
   180006189:	83 f8 2f             	cmp    eax,0x2f
   18000618c:	74 45                	je     0x1800061d3
   18000618e:	83 f8 5c             	cmp    eax,0x5c
   180006191:	74 19                	je     0x1800061ac
   180006193:	49 8d 40 01          	lea    rax,[r8+0x1]
   180006197:	48 3d ff 02 00 00    	cmp    rax,0x2ff
   18000619d:	77 0d                	ja     0x1800061ac
   18000619f:	42 c6 44 04 20 2f    	mov    BYTE PTR [rsp+r8*1+0x20],0x2f
   1800061a5:	48 85 d2             	test   rdx,rdx
   1800061a8:	75 31                	jne    0x1800061db
   1800061aa:	eb 62                	jmp    0x18000620e
   1800061ac:	4c 89 c0             	mov    rax,r8
   1800061af:	48 85 d2             	test   rdx,rdx
   1800061b2:	75 27                	jne    0x1800061db
   1800061b4:	eb 58                	jmp    0x18000620e
   1800061b6:	48 ff c0             	inc    rax
   1800061b9:	eb 0a                	jmp    0x1800061c5
   1800061bb:	48 83 c0 02          	add    rax,0x2
   1800061bf:	eb 04                	jmp    0x1800061c5
   1800061c1:	48 83 c0 03          	add    rax,0x3
   1800061c5:	49 89 c0             	mov    r8,rax
   1800061c8:	42 0f b6 44 04 1f    	movzx  eax,BYTE PTR [rsp+r8*1+0x1f]
   1800061ce:	83 f8 2f             	cmp    eax,0x2f
   1800061d1:	75 bb                	jne    0x18000618e
   1800061d3:	4c 89 c0             	mov    rax,r8
   1800061d6:	48 85 d2             	test   rdx,rdx
   1800061d9:	74 33                	je     0x18000620e
   1800061db:	0f b6 0a             	movzx  ecx,BYTE PTR [rdx]
   1800061de:	84 c9                	test   cl,cl
   1800061e0:	74 2c                	je     0x18000620e
   1800061e2:	4c 8d 42 01          	lea    r8,[rdx+0x1]
   1800061e6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   1800061ed:	00 00 00 
   1800061f0:	48 3d fe 02 00 00    	cmp    rax,0x2fe
   1800061f6:	0f 87 c8 00 00 00    	ja     0x1800062c4
   1800061fc:	88 4c 04 20          	mov    BYTE PTR [rsp+rax*1+0x20],cl
   180006200:	48 ff c0             	inc    rax
   180006203:	41 0f b6 08          	movzx  ecx,BYTE PTR [r8]
   180006207:	49 ff c0             	inc    r8
   18000620a:	84 c9                	test   cl,cl
   18000620c:	75 e2                	jne    0x1800061f0
   18000620e:	c6 44 04 20 00       	mov    BYTE PTR [rsp+rax*1+0x20],0x0
   180006213:	48 8b 05 e6 4f 00 00 	mov    rax,QWORD PTR [rip+0x4fe6]        # 0x18000b200
   18000621a:	48 85 c0             	test   rax,rax
   18000621d:	0f 84 8c 00 00 00    	je     0x1800062af
   180006223:	48 8d 4c 24 20       	lea    rcx,[rsp+0x20]
   180006228:	31 d2                	xor    edx,edx
   18000622a:	41 b0 01             	mov    r8b,0x1
   18000622d:	ff d0                	call   rax
   18000622f:	84 c0                	test   al,al
   180006231:	74 7c                	je     0x1800062af
   180006233:	be d0 ac 9e 00       	mov    esi,0x9eacd0
   180006238:	48 03 35 11 4e 00 00 	add    rsi,QWORD PTR [rip+0x4e11]        # 0x18000b050
   18000623f:	48 8d 54 24 20       	lea    rdx,[rsp+0x20]
   180006244:	48 89 f1             	mov    rcx,rsi
   180006247:	ff 15 bb 4f 00 00    	call   QWORD PTR [rip+0x4fbb]        # 0x18000b208
   18000624d:	48 85 c0             	test   rax,rax
   180006250:	0f 84 a4 00 00 00    	je     0x1800062fa
   180006256:	48 89 c1             	mov    rcx,rax
   180006259:	48 89 f2             	mov    rdx,rsi
   18000625c:	48 89 c6             	mov    rsi,rax
   18000625f:	ff 15 ab 4f 00 00    	call   QWORD PTR [rip+0x4fab]        # 0x18000b210
   180006265:	48 8d 54 24 20       	lea    rdx,[rsp+0x20]
   18000626a:	48 89 f1             	mov    rcx,rsi
   18000626d:	45 31 c0             	xor    r8d,r8d
   180006270:	45 31 c9             	xor    r9d,r9d
   180006273:	ff 15 9f 4f 00 00    	call   QWORD PTR [rip+0x4f9f]        # 0x18000b218
   180006279:	48 89 f0             	mov    rax,rsi
   18000627c:	48 8b 0d c5 4d 00 00 	mov    rcx,QWORD PTR [rip+0x4dc5]        # 0x18000b048
   180006283:	4c 8b 41 60          	mov    r8,QWORD PTR [rcx+0x60]
   180006287:	4d 85 c0             	test   r8,r8
   18000628a:	74 14                	je     0x1800062a0
   18000628c:	ba 29 00 00 00       	mov    edx,0x29
   180006291:	48 89 c1             	mov    rcx,rax
   180006294:	41 ff d0             	call   r8
   180006297:	89 c1                	mov    ecx,eax
   180006299:	48 89 f0             	mov    rax,rsi
   18000629c:	85 c9                	test   ecx,ecx
   18000629e:	74 6a                	je     0x18000630a
   1800062a0:	80 78 28 00          	cmp    BYTE PTR [rax+0x28],0x0
   1800062a4:	74 64                	je     0x18000630a
   1800062a6:	48 81 c4 20 03 00 00 	add    rsp,0x320
   1800062ad:	5e                   	pop    rsi
   1800062ae:	c3                   	ret
   1800062af:	48 8b 05 92 4d 00 00 	mov    rax,QWORD PTR [rip+0x4d92]        # 0x18000b048
   1800062b6:	48 8d 0d 45 29 00 00 	lea    rcx,[rip+0x2945]        # 0x180008c02
   1800062bd:	48 8d 54 24 20       	lea    rdx,[rsp+0x20]
   1800062c2:	eb 0e                	jmp    0x1800062d2
   1800062c4:	48 8b 05 7d 4d 00 00 	mov    rax,QWORD PTR [rip+0x4d7d]        # 0x18000b048
   1800062cb:	48 8d 0d a9 28 00 00 	lea    rcx,[rip+0x28a9]        # 0x180008b7b
   1800062d2:	ff 50 38             	call   QWORD PTR [rax+0x38]
   1800062d5:	31 c0                	xor    eax,eax
   1800062d7:	48 81 c4 20 03 00 00 	add    rsp,0x320
   1800062de:	5e                   	pop    rsi
   1800062df:	c3                   	ret
   1800062e0:	41 b8 ff 02 00 00    	mov    r8d,0x2ff
   1800062e6:	42 0f b6 44 04 1f    	movzx  eax,BYTE PTR [rsp+r8*1+0x1f]
   1800062ec:	83 f8 2f             	cmp    eax,0x2f
   1800062ef:	0f 85 99 fe ff ff    	jne    0x18000618e
   1800062f5:	e9 d9 fe ff ff       	jmp    0x1800061d3
   1800062fa:	48 8b 05 47 4d 00 00 	mov    rax,QWORD PTR [rip+0x4d47]        # 0x18000b048
   180006301:	48 8d 0d 21 2a 00 00 	lea    rcx,[rip+0x2a21]        # 0x180008d29
   180006308:	eb b3                	jmp    0x1800062bd
   18000630a:	48 8b 05 37 4d 00 00 	mov    rax,QWORD PTR [rip+0x4d37]        # 0x18000b048
   180006311:	48 8d 0d 7c 29 00 00 	lea    rcx,[rip+0x297c]        # 0x180008c94
   180006318:	eb a3                	jmp    0x1800062bd
   18000631a:	cc                   	int3
   18000631b:	cc                   	int3
   18000631c:	cc                   	int3
   18000631d:	cc                   	int3
   18000631e:	cc                   	int3
   18000631f:	cc                   	int3
   180006320:	56                   	push   rsi
   180006321:	57                   	push   rdi
   180006322:	48 81 ec 28 06 00 00 	sub    rsp,0x628
   180006329:	48 89 ca             	mov    rdx,rcx
   18000632c:	44 0f b6 0d 3c 50 00 	movzx  r9d,BYTE PTR [rip+0x503c]        # 0x18000b370
   180006333:	00 
   180006334:	31 c0                	xor    eax,eax
   180006336:	45 84 c9             	test   r9b,r9b
   180006339:	0f 84 d0 00 00 00    	je     0x18000640f
   18000633f:	48 8d 0d 2a 50 00 00 	lea    rcx,[rip+0x502a]        # 0x18000b370
   180006346:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   18000634d:	00 00 00 
   180006350:	44 88 8c 04 20 03 00 	mov    BYTE PTR [rsp+rax*1+0x320],r9b
   180006357:	00 
   180006358:	44 0f b6 44 08 01    	movzx  r8d,BYTE PTR [rax+rcx*1+0x1]
   18000635e:	45 84 c0             	test   r8b,r8b
   180006361:	0f 84 85 00 00 00    	je     0x1800063ec
   180006367:	44 88 84 04 21 03 00 	mov    BYTE PTR [rsp+rax*1+0x321],r8b
   18000636e:	00 
   18000636f:	44 0f b6 44 08 02    	movzx  r8d,BYTE PTR [rax+rcx*1+0x2]
   180006375:	45 84 c0             	test   r8b,r8b
   180006378:	74 77                	je     0x1800063f1
   18000637a:	44 88 84 04 22 03 00 	mov    BYTE PTR [rsp+rax*1+0x322],r8b
   180006381:	00 
   180006382:	44 0f b6 4c 08 03    	movzx  r9d,BYTE PTR [rax+rcx*1+0x3]
   180006388:	45 84 c9             	test   r9b,r9b
   18000638b:	74 6a                	je     0x1800063f7
   18000638d:	48 3d fc 02 00 00    	cmp    rax,0x2fc
   180006393:	0f 84 98 01 00 00    	je     0x180006531
   180006399:	4c 8d 40 04          	lea    r8,[rax+0x4]
   18000639d:	44 88 8c 04 23 03 00 	mov    BYTE PTR [rsp+rax*1+0x323],r9b
   1800063a4:	00 
   1800063a5:	44 0f b6 4c 08 04    	movzx  r9d,BYTE PTR [rax+rcx*1+0x4]
   1800063ab:	4c 89 c0             	mov    rax,r8
   1800063ae:	45 84 c9             	test   r9b,r9b
   1800063b1:	75 9d                	jne    0x180006350
   1800063b3:	42 0f b6 84 04 1f 03 	movzx  eax,BYTE PTR [rsp+r8*1+0x31f]
   1800063ba:	00 00 
   1800063bc:	83 f8 2f             	cmp    eax,0x2f
   1800063bf:	74 4b                	je     0x18000640c
   1800063c1:	83 f8 5c             	cmp    eax,0x5c
   1800063c4:	74 1c                	je     0x1800063e2
   1800063c6:	49 8d 40 01          	lea    rax,[r8+0x1]
   1800063ca:	48 3d ff 02 00 00    	cmp    rax,0x2ff
   1800063d0:	77 10                	ja     0x1800063e2
   1800063d2:	42 c6 84 04 20 03 00 	mov    BYTE PTR [rsp+r8*1+0x320],0x2f
   1800063d9:	00 2f 
   1800063db:	48 85 d2             	test   rdx,rdx
   1800063de:	75 34                	jne    0x180006414
   1800063e0:	eb 73                	jmp    0x180006455
   1800063e2:	4c 89 c0             	mov    rax,r8
   1800063e5:	48 85 d2             	test   rdx,rdx
   1800063e8:	75 2a                	jne    0x180006414
   1800063ea:	eb 69                	jmp    0x180006455
   1800063ec:	48 ff c0             	inc    rax
   1800063ef:	eb 0a                	jmp    0x1800063fb
   1800063f1:	48 83 c0 02          	add    rax,0x2
   1800063f5:	eb 04                	jmp    0x1800063fb
   1800063f7:	48 83 c0 03          	add    rax,0x3
   1800063fb:	49 89 c0             	mov    r8,rax
   1800063fe:	42 0f b6 84 04 1f 03 	movzx  eax,BYTE PTR [rsp+r8*1+0x31f]
   180006405:	00 00 
   180006407:	83 f8 2f             	cmp    eax,0x2f
   18000640a:	75 b5                	jne    0x1800063c1
   18000640c:	4c 89 c0             	mov    rax,r8
   18000640f:	48 85 d2             	test   rdx,rdx
   180006412:	74 41                	je     0x180006455
   180006414:	0f b6 0a             	movzx  ecx,BYTE PTR [rdx]
   180006417:	84 c9                	test   cl,cl
   180006419:	74 3a                	je     0x180006455
   18000641b:	4c 8d 0c 04          	lea    r9,[rsp+rax*1]
   18000641f:	49 81 c1 20 03 00 00 	add    r9,0x320
   180006426:	45 31 c0             	xor    r8d,r8d
   180006429:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   180006430:	4e 8d 14 00          	lea    r10,[rax+r8*1]
   180006434:	49 81 fa fe 02 00 00 	cmp    r10,0x2fe
   18000643b:	0f 87 d8 00 00 00    	ja     0x180006519
   180006441:	43 88 0c 01          	mov    BYTE PTR [r9+r8*1],cl
   180006445:	42 0f b6 4c 02 01    	movzx  ecx,BYTE PTR [rdx+r8*1+0x1]
   18000644b:	49 ff c0             	inc    r8
   18000644e:	84 c9                	test   cl,cl
   180006450:	75 de                	jne    0x180006430
   180006452:	4c 01 c0             	add    rax,r8
   180006455:	c6 84 04 20 03 00 00 	mov    BYTE PTR [rsp+rax*1+0x320],0x0
   18000645c:	00 
   18000645d:	48 8b 05 9c 4d 00 00 	mov    rax,QWORD PTR [rip+0x4d9c]        # 0x18000b200
   180006464:	48 85 c0             	test   rax,rax
   180006467:	0f 84 91 00 00 00    	je     0x1800064fe
   18000646d:	48 8d 8c 24 20 03 00 	lea    rcx,[rsp+0x320]
   180006474:	00 
   180006475:	31 d2                	xor    edx,edx
   180006477:	41 b0 01             	mov    r8b,0x1
   18000647a:	ff d0                	call   rax
   18000647c:	84 c0                	test   al,al
   18000647e:	0f 84 7a 00 00 00    	je     0x1800064fe
   180006484:	44 0f b6 05 e4 4e 00 	movzx  r8d,BYTE PTR [rip+0x4ee4]        # 0x18000b370
   18000648b:	00 
   18000648c:	45 84 c0             	test   r8b,r8b
   18000648f:	0f 84 b9 00 00 00    	je     0x18000654e
   180006495:	31 c0                	xor    eax,eax
   180006497:	48 8d 15 d2 4e 00 00 	lea    rdx,[rip+0x4ed2]        # 0x18000b370
   18000649e:	66 90                	xchg   ax,ax
   1800064a0:	44 88 44 04 20       	mov    BYTE PTR [rsp+rax*1+0x20],r8b
   1800064a5:	0f b6 4c 10 01       	movzx  ecx,BYTE PTR [rax+rdx*1+0x1]
   1800064aa:	84 c9                	test   cl,cl
   1800064ac:	0f 84 dd 01 00 00    	je     0x18000668f
   1800064b2:	88 4c 04 21          	mov    BYTE PTR [rsp+rax*1+0x21],cl
   1800064b6:	0f b6 4c 10 02       	movzx  ecx,BYTE PTR [rax+rdx*1+0x2]
   1800064bb:	84 c9                	test   cl,cl
   1800064bd:	0f 84 d1 01 00 00    	je     0x180006694
   1800064c3:	88 4c 04 22          	mov    BYTE PTR [rsp+rax*1+0x22],cl
   1800064c7:	44 0f b6 44 10 03    	movzx  r8d,BYTE PTR [rax+rdx*1+0x3]
   1800064cd:	45 84 c0             	test   r8b,r8b
   1800064d0:	0f 84 c4 01 00 00    	je     0x18000669a
   1800064d6:	48 3d fc 02 00 00    	cmp    rax,0x2fc
   1800064dc:	0f 84 1e 02 00 00    	je     0x180006700
   1800064e2:	48 8d 48 04          	lea    rcx,[rax+0x4]
   1800064e6:	44 88 44 04 23       	mov    BYTE PTR [rsp+rax*1+0x23],r8b
   1800064eb:	44 0f b6 44 10 04    	movzx  r8d,BYTE PTR [rax+rdx*1+0x4]
   1800064f1:	48 89 c8             	mov    rax,rcx
   1800064f4:	45 84 c0             	test   r8b,r8b
   1800064f7:	75 a7                	jne    0x1800064a0
   1800064f9:	e9 a3 01 00 00       	jmp    0x1800066a1
   1800064fe:	48 8b 05 43 4b 00 00 	mov    rax,QWORD PTR [rip+0x4b43]        # 0x18000b048
   180006505:	48 8d 0d 24 27 00 00 	lea    rcx,[rip+0x2724]        # 0x180008c30
   18000650c:	48 8d 94 24 20 03 00 	lea    rdx,[rsp+0x320]
   180006513:	00 
   180006514:	e9 19 02 00 00       	jmp    0x180006732
   180006519:	43 c6 04 08 00       	mov    BYTE PTR [r8+r9*1],0x0
   18000651e:	48 8b 05 23 4b 00 00 	mov    rax,QWORD PTR [rip+0x4b23]        # 0x18000b048
   180006525:	48 8d 0d 7b 26 00 00 	lea    rcx,[rip+0x267b]        # 0x180008ba7
   18000652c:	e9 01 02 00 00       	jmp    0x180006732
   180006531:	41 b8 ff 02 00 00    	mov    r8d,0x2ff
   180006537:	42 0f b6 84 04 1f 03 	movzx  eax,BYTE PTR [rsp+r8*1+0x31f]
   18000653e:	00 00 
   180006540:	83 f8 2f             	cmp    eax,0x2f
   180006543:	0f 85 78 fe ff ff    	jne    0x1800063c1
   180006549:	e9 be fe ff ff       	jmp    0x18000640c
   18000654e:	0f 28 05 4b 20 00 00 	movaps xmm0,XMMWORD PTR [rip+0x204b]        # 0x1800085a0
   180006555:	0f 29 44 24 20       	movaps XMMWORD PTR [rsp+0x20],xmm0
   18000655a:	0f 28 05 4f 20 00 00 	movaps xmm0,XMMWORD PTR [rip+0x204f]        # 0x1800085b0
   180006561:	0f 29 44 24 30       	movaps XMMWORD PTR [rsp+0x30],xmm0
   180006566:	48 b8 5f 77 6f 6f 64 	movabs rax,0x746d2e646f6f775f
   18000656d:	2e 6d 74 
   180006570:	48 89 44 24 40       	mov    QWORD PTR [rsp+0x40],rax
   180006575:	b9 28 00 00 00       	mov    ecx,0x28
   18000657a:	31 c0                	xor    eax,eax
   18000657c:	c6 44 0c 20 6c       	mov    BYTE PTR [rsp+rcx*1+0x20],0x6c
   180006581:	c6 44 04 49 00       	mov    BYTE PTR [rsp+rax*1+0x49],0x0
   180006586:	48 8b 05 73 4c 00 00 	mov    rax,QWORD PTR [rip+0x4c73]        # 0x18000b200
   18000658d:	48 85 c0             	test   rax,rax
   180006590:	0f 84 e1 00 00 00    	je     0x180006677
   180006596:	48 8d 4c 24 20       	lea    rcx,[rsp+0x20]
   18000659b:	31 d2                	xor    edx,edx
   18000659d:	41 b0 01             	mov    r8b,0x1
   1800065a0:	ff d0                	call   rax
   1800065a2:	84 c0                	test   al,al
   1800065a4:	0f 84 cd 00 00 00    	je     0x180006677
   1800065aa:	be d0 ac 9e 00       	mov    esi,0x9eacd0
   1800065af:	48 03 35 9a 4a 00 00 	add    rsi,QWORD PTR [rip+0x4a9a]        # 0x18000b050
   1800065b6:	48 8d 94 24 20 03 00 	lea    rdx,[rsp+0x320]
   1800065bd:	00 
   1800065be:	48 89 f1             	mov    rcx,rsi
   1800065c1:	ff 15 59 4c 00 00    	call   QWORD PTR [rip+0x4c59]        # 0x18000b220
   1800065c7:	48 85 c0             	test   rax,rax
   1800065ca:	0f 84 71 01 00 00    	je     0x180006741
   1800065d0:	48 8d 94 24 20 03 00 	lea    rdx,[rsp+0x320]
   1800065d7:	00 
   1800065d8:	48 89 c1             	mov    rcx,rax
   1800065db:	49 89 f0             	mov    r8,rsi
   1800065de:	45 31 c9             	xor    r9d,r9d
   1800065e1:	48 89 c7             	mov    rdi,rax
   1800065e4:	ff 15 3e 4c 00 00    	call   QWORD PTR [rip+0x4c3e]        # 0x18000b228
   1800065ea:	48 89 f9             	mov    rcx,rdi
   1800065ed:	48 8b 05 54 4a 00 00 	mov    rax,QWORD PTR [rip+0x4a54]        # 0x18000b048
   1800065f4:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   1800065f8:	48 85 c0             	test   rax,rax
   1800065fb:	74 12                	je     0x18000660f
   1800065fd:	ba 91 01 00 00       	mov    edx,0x191
   180006602:	ff d0                	call   rax
   180006604:	48 89 f9             	mov    rcx,rdi
   180006607:	85 c0                	test   eax,eax
   180006609:	0f 84 4a 01 00 00    	je     0x180006759
   18000660f:	80 b9 8d 00 00 00 00 	cmp    BYTE PTR [rcx+0x8d],0x0
   180006616:	0f 84 3d 01 00 00    	je     0x180006759
   18000661c:	48 8d 54 24 20       	lea    rdx,[rsp+0x20]
   180006621:	45 31 c0             	xor    r8d,r8d
   180006624:	ff 15 06 4c 00 00    	call   QWORD PTR [rip+0x4c06]        # 0x18000b230
   18000662a:	48 8b b7 90 01 00 00 	mov    rsi,QWORD PTR [rdi+0x190]
   180006631:	48 85 f6             	test   rsi,rsi
   180006634:	74 31                	je     0x180006667
   180006636:	48 89 f8             	mov    rax,rdi
   180006639:	48 8b 0d 08 4a 00 00 	mov    rcx,QWORD PTR [rip+0x4a08]        # 0x18000b048
   180006640:	4c 8b 41 60          	mov    r8,QWORD PTR [rcx+0x60]
   180006644:	4d 85 c0             	test   r8,r8
   180006647:	74 14                	je     0x18000665d
   180006649:	ba 29 00 00 00       	mov    edx,0x29
   18000664e:	48 89 f1             	mov    rcx,rsi
   180006651:	41 ff d0             	call   r8
   180006654:	89 c1                	mov    ecx,eax
   180006656:	48 89 f8             	mov    rax,rdi
   180006659:	85 c9                	test   ecx,ecx
   18000665b:	74 0a                	je     0x180006667
   18000665d:	80 7e 28 00          	cmp    BYTE PTR [rsi+0x28],0x0
   180006661:	0f 85 d0 00 00 00    	jne    0x180006737
   180006667:	48 8b 05 da 49 00 00 	mov    rax,QWORD PTR [rip+0x49da]        # 0x18000b048
   18000666e:	48 8d 0d e5 25 00 00 	lea    rcx,[rip+0x25e5]        # 0x180008c5a
   180006675:	eb 0e                	jmp    0x180006685
   180006677:	48 8b 05 ca 49 00 00 	mov    rax,QWORD PTR [rip+0x49ca]        # 0x18000b048
   18000667e:	48 8d 0d 4a 25 00 00 	lea    rcx,[rip+0x254a]        # 0x180008bcf
   180006685:	48 8d 54 24 20       	lea    rdx,[rsp+0x20]
   18000668a:	e9 a3 00 00 00       	jmp    0x180006732
   18000668f:	48 ff c0             	inc    rax
   180006692:	eb 0a                	jmp    0x18000669e
   180006694:	48 83 c0 02          	add    rax,0x2
   180006698:	eb 04                	jmp    0x18000669e
   18000669a:	48 83 c0 03          	add    rax,0x3
   18000669e:	48 89 c1             	mov    rcx,rax
   1800066a1:	0f b6 44 0c 1f       	movzx  eax,BYTE PTR [rsp+rcx*1+0x1f]
   1800066a6:	83 f8 2f             	cmp    eax,0x2f
   1800066a9:	74 05                	je     0x1800066b0
   1800066ab:	83 f8 5c             	cmp    eax,0x5c
   1800066ae:	75 35                	jne    0x1800066e5
   1800066b0:	48 89 c8             	mov    rax,rcx
   1800066b3:	48 3d fe 02 00 00    	cmp    rax,0x2fe
   1800066b9:	77 5a                	ja     0x180006715
   1800066bb:	c6 44 04 20 70       	mov    BYTE PTR [rsp+rax*1+0x20],0x70
   1800066c0:	b9 ff 02 00 00       	mov    ecx,0x2ff
   1800066c5:	74 51                	je     0x180006718
   1800066c7:	c6 44 04 21 61       	mov    BYTE PTR [rsp+rax*1+0x21],0x61
   1800066cc:	48 3d fc 02 00 00    	cmp    rax,0x2fc
   1800066d2:	77 3d                	ja     0x180006711
   1800066d4:	c6 44 04 22 74       	mov    BYTE PTR [rsp+rax*1+0x22],0x74
   1800066d9:	0f 85 92 00 00 00    	jne    0x180006771
   1800066df:	48 83 c0 03          	add    rax,0x3
   1800066e3:	eb 30                	jmp    0x180006715
   1800066e5:	48 8d 41 01          	lea    rax,[rcx+0x1]
   1800066e9:	48 3d ff 02 00 00    	cmp    rax,0x2ff
   1800066ef:	77 27                	ja     0x180006718
   1800066f1:	c6 44 0c 20 2f       	mov    BYTE PTR [rsp+rcx*1+0x20],0x2f
   1800066f6:	48 3d fe 02 00 00    	cmp    rax,0x2fe
   1800066fc:	76 bd                	jbe    0x1800066bb
   1800066fe:	eb 15                	jmp    0x180006715
   180006700:	b9 ff 02 00 00       	mov    ecx,0x2ff
   180006705:	0f b6 44 0c 1f       	movzx  eax,BYTE PTR [rsp+rcx*1+0x1f]
   18000670a:	83 f8 2f             	cmp    eax,0x2f
   18000670d:	75 9c                	jne    0x1800066ab
   18000670f:	eb 9f                	jmp    0x1800066b0
   180006711:	48 83 c0 02          	add    rax,0x2
   180006715:	48 89 c1             	mov    rcx,rax
   180006718:	c6 44 0c 20 00       	mov    BYTE PTR [rsp+rcx*1+0x20],0x0
   18000671d:	48 8b 05 24 49 00 00 	mov    rax,QWORD PTR [rip+0x4924]        # 0x18000b048
   180006724:	48 8d 0d 1f 24 00 00 	lea    rcx,[rip+0x241f]        # 0x180008b4a
   18000672b:	48 8d 15 8f 29 00 00 	lea    rdx,[rip+0x298f]        # 0x1800090c1
   180006732:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180006735:	31 c0                	xor    eax,eax
   180006737:	48 81 c4 28 06 00 00 	add    rsp,0x628
   18000673e:	5f                   	pop    rdi
   18000673f:	5e                   	pop    rsi
   180006740:	c3                   	ret
   180006741:	48 8b 05 00 49 00 00 	mov    rax,QWORD PTR [rip+0x4900]        # 0x18000b048
   180006748:	48 8d 0d 0c 26 00 00 	lea    rcx,[rip+0x260c]        # 0x180008d5b
   18000674f:	48 8d 94 24 20 03 00 	lea    rdx,[rsp+0x320]
   180006756:	00 
   180006757:	eb d9                	jmp    0x180006732
   180006759:	48 8b 05 e8 48 00 00 	mov    rax,QWORD PTR [rip+0x48e8]        # 0x18000b048
   180006760:	48 8d 0d 62 25 00 00 	lea    rcx,[rip+0x2562]        # 0x180008cc9
   180006767:	48 8d 94 24 20 03 00 	lea    rdx,[rsp+0x320]
   18000676e:	00 
   18000676f:	eb c1                	jmp    0x180006732
   180006771:	c6 44 04 23 68       	mov    BYTE PTR [rsp+rax*1+0x23],0x68
   180006776:	48 3d fa 02 00 00    	cmp    rax,0x2fa
   18000677c:	77 0d                	ja     0x18000678b
   18000677e:	c6 44 04 24 73       	mov    BYTE PTR [rsp+rax*1+0x24],0x73
   180006783:	75 0c                	jne    0x180006791
   180006785:	48 83 c0 05          	add    rax,0x5
   180006789:	eb 8a                	jmp    0x180006715
   18000678b:	48 83 c0 04          	add    rax,0x4
   18000678f:	eb 84                	jmp    0x180006715
   180006791:	c6 44 04 25 2f       	mov    BYTE PTR [rsp+rax*1+0x25],0x2f
   180006796:	48 3d f8 02 00 00    	cmp    rax,0x2f8
   18000679c:	77 10                	ja     0x1800067ae
   18000679e:	c6 44 04 26 74       	mov    BYTE PTR [rsp+rax*1+0x26],0x74
   1800067a3:	75 12                	jne    0x1800067b7
   1800067a5:	48 83 c0 07          	add    rax,0x7
   1800067a9:	e9 67 ff ff ff       	jmp    0x180006715
   1800067ae:	48 83 c0 06          	add    rax,0x6
   1800067b2:	e9 5e ff ff ff       	jmp    0x180006715
   1800067b7:	c6 44 04 27 65       	mov    BYTE PTR [rsp+rax*1+0x27],0x65
   1800067bc:	48 3d f6 02 00 00    	cmp    rax,0x2f6
   1800067c2:	77 10                	ja     0x1800067d4
   1800067c4:	c6 44 04 28 6d       	mov    BYTE PTR [rsp+rax*1+0x28],0x6d
   1800067c9:	75 12                	jne    0x1800067dd
   1800067cb:	48 83 c0 09          	add    rax,0x9
   1800067cf:	e9 41 ff ff ff       	jmp    0x180006715
   1800067d4:	48 83 c0 08          	add    rax,0x8
   1800067d8:	e9 38 ff ff ff       	jmp    0x180006715
   1800067dd:	c6 44 04 29 70       	mov    BYTE PTR [rsp+rax*1+0x29],0x70
   1800067e2:	48 3d f4 02 00 00    	cmp    rax,0x2f4
   1800067e8:	77 10                	ja     0x1800067fa
   1800067ea:	c6 44 04 2a 6f       	mov    BYTE PTR [rsp+rax*1+0x2a],0x6f
   1800067ef:	75 12                	jne    0x180006803
   1800067f1:	48 83 c0 0b          	add    rax,0xb
   1800067f5:	e9 1b ff ff ff       	jmp    0x180006715
   1800067fa:	48 83 c0 0a          	add    rax,0xa
   1800067fe:	e9 12 ff ff ff       	jmp    0x180006715
   180006803:	c6 44 04 2b 72       	mov    BYTE PTR [rsp+rax*1+0x2b],0x72
   180006808:	48 3d f2 02 00 00    	cmp    rax,0x2f2
   18000680e:	77 10                	ja     0x180006820
   180006810:	c6 44 04 2c 61       	mov    BYTE PTR [rsp+rax*1+0x2c],0x61
   180006815:	75 12                	jne    0x180006829
   180006817:	48 83 c0 0d          	add    rax,0xd
   18000681b:	e9 f5 fe ff ff       	jmp    0x180006715
   180006820:	48 83 c0 0c          	add    rax,0xc
   180006824:	e9 ec fe ff ff       	jmp    0x180006715
   180006829:	c6 44 04 2d 72       	mov    BYTE PTR [rsp+rax*1+0x2d],0x72
   18000682e:	48 3d f0 02 00 00    	cmp    rax,0x2f0
   180006834:	77 10                	ja     0x180006846
   180006836:	c6 44 04 2e 79       	mov    BYTE PTR [rsp+rax*1+0x2e],0x79
   18000683b:	75 12                	jne    0x18000684f
   18000683d:	48 83 c0 0f          	add    rax,0xf
   180006841:	e9 cf fe ff ff       	jmp    0x180006715
   180006846:	48 83 c0 0e          	add    rax,0xe
   18000684a:	e9 c6 fe ff ff       	jmp    0x180006715
   18000684f:	c6 44 04 2f 5f       	mov    BYTE PTR [rsp+rax*1+0x2f],0x5f
   180006854:	48 3d ee 02 00 00    	cmp    rax,0x2ee
   18000685a:	77 10                	ja     0x18000686c
   18000685c:	c6 44 04 30 72       	mov    BYTE PTR [rsp+rax*1+0x30],0x72
   180006861:	75 12                	jne    0x180006875
   180006863:	48 83 c0 11          	add    rax,0x11
   180006867:	e9 a9 fe ff ff       	jmp    0x180006715
   18000686c:	48 83 c0 10          	add    rax,0x10
   180006870:	e9 a0 fe ff ff       	jmp    0x180006715
   180006875:	c6 44 04 31 61       	mov    BYTE PTR [rsp+rax*1+0x31],0x61
   18000687a:	48 3d ec 02 00 00    	cmp    rax,0x2ec
   180006880:	77 10                	ja     0x180006892
   180006882:	c6 44 04 32 69       	mov    BYTE PTR [rsp+rax*1+0x32],0x69
   180006887:	75 12                	jne    0x18000689b
   180006889:	48 83 c0 13          	add    rax,0x13
   18000688d:	e9 83 fe ff ff       	jmp    0x180006715
   180006892:	48 83 c0 12          	add    rax,0x12
   180006896:	e9 7a fe ff ff       	jmp    0x180006715
   18000689b:	c6 44 04 33 6c       	mov    BYTE PTR [rsp+rax*1+0x33],0x6c
   1800068a0:	48 3d ea 02 00 00    	cmp    rax,0x2ea
   1800068a6:	77 10                	ja     0x1800068b8
   1800068a8:	c6 44 04 34 74       	mov    BYTE PTR [rsp+rax*1+0x34],0x74
   1800068ad:	75 12                	jne    0x1800068c1
   1800068af:	48 83 c0 15          	add    rax,0x15
   1800068b3:	e9 5d fe ff ff       	jmp    0x180006715
   1800068b8:	48 83 c0 14          	add    rax,0x14
   1800068bc:	e9 54 fe ff ff       	jmp    0x180006715
   1800068c1:	c6 44 04 35 72       	mov    BYTE PTR [rsp+rax*1+0x35],0x72
   1800068c6:	48 3d e8 02 00 00    	cmp    rax,0x2e8
   1800068cc:	77 10                	ja     0x1800068de
   1800068ce:	c6 44 04 36 61       	mov    BYTE PTR [rsp+rax*1+0x36],0x61
   1800068d3:	75 12                	jne    0x1800068e7
   1800068d5:	48 83 c0 17          	add    rax,0x17
   1800068d9:	e9 37 fe ff ff       	jmp    0x180006715
   1800068de:	48 83 c0 16          	add    rax,0x16
   1800068e2:	e9 2e fe ff ff       	jmp    0x180006715
   1800068e7:	c6 44 04 37 63       	mov    BYTE PTR [rsp+rax*1+0x37],0x63
   1800068ec:	48 3d e6 02 00 00    	cmp    rax,0x2e6
   1800068f2:	77 10                	ja     0x180006904
   1800068f4:	c6 44 04 38 6b       	mov    BYTE PTR [rsp+rax*1+0x38],0x6b
   1800068f9:	75 12                	jne    0x18000690d
   1800068fb:	48 83 c0 19          	add    rax,0x19
   1800068ff:	e9 11 fe ff ff       	jmp    0x180006715
   180006904:	48 83 c0 18          	add    rax,0x18
   180006908:	e9 08 fe ff ff       	jmp    0x180006715
   18000690d:	c6 44 04 39 5f       	mov    BYTE PTR [rsp+rax*1+0x39],0x5f
   180006912:	48 3d e4 02 00 00    	cmp    rax,0x2e4
   180006918:	77 10                	ja     0x18000692a
   18000691a:	c6 44 04 3a 70       	mov    BYTE PTR [rsp+rax*1+0x3a],0x70
   18000691f:	75 12                	jne    0x180006933
   180006921:	48 83 c0 1b          	add    rax,0x1b
   180006925:	e9 eb fd ff ff       	jmp    0x180006715
   18000692a:	48 83 c0 1a          	add    rax,0x1a
   18000692e:	e9 e2 fd ff ff       	jmp    0x180006715
   180006933:	c6 44 04 3b 6f       	mov    BYTE PTR [rsp+rax*1+0x3b],0x6f
   180006938:	48 3d e2 02 00 00    	cmp    rax,0x2e2
   18000693e:	77 10                	ja     0x180006950
   180006940:	c6 44 04 3c 64       	mov    BYTE PTR [rsp+rax*1+0x3c],0x64
   180006945:	75 12                	jne    0x180006959
   180006947:	48 83 c0 1d          	add    rax,0x1d
   18000694b:	e9 c5 fd ff ff       	jmp    0x180006715
   180006950:	48 83 c0 1c          	add    rax,0x1c
   180006954:	e9 bc fd ff ff       	jmp    0x180006715
   180006959:	c6 44 04 3d 76       	mov    BYTE PTR [rsp+rax*1+0x3d],0x76
   18000695e:	48 3d e0 02 00 00    	cmp    rax,0x2e0
   180006964:	77 10                	ja     0x180006976
   180006966:	c6 44 04 3e 61       	mov    BYTE PTR [rsp+rax*1+0x3e],0x61
   18000696b:	75 12                	jne    0x18000697f
   18000696d:	48 83 c0 1f          	add    rax,0x1f
   180006971:	e9 9f fd ff ff       	jmp    0x180006715
   180006976:	48 83 c0 1e          	add    rax,0x1e
   18000697a:	e9 96 fd ff ff       	jmp    0x180006715
   18000697f:	c6 44 04 3f 6c       	mov    BYTE PTR [rsp+rax*1+0x3f],0x6c
   180006984:	48 3d de 02 00 00    	cmp    rax,0x2de
   18000698a:	77 10                	ja     0x18000699c
   18000698c:	c6 44 04 40 5f       	mov    BYTE PTR [rsp+rax*1+0x40],0x5f
   180006991:	75 12                	jne    0x1800069a5
   180006993:	48 83 c0 21          	add    rax,0x21
   180006997:	e9 79 fd ff ff       	jmp    0x180006715
   18000699c:	48 83 c0 20          	add    rax,0x20
   1800069a0:	e9 70 fd ff ff       	jmp    0x180006715
   1800069a5:	c6 44 04 41 77       	mov    BYTE PTR [rsp+rax*1+0x41],0x77
   1800069aa:	48 3d dc 02 00 00    	cmp    rax,0x2dc
   1800069b0:	77 10                	ja     0x1800069c2
   1800069b2:	c6 44 04 42 6f       	mov    BYTE PTR [rsp+rax*1+0x42],0x6f
   1800069b7:	75 12                	jne    0x1800069cb
   1800069b9:	48 83 c0 23          	add    rax,0x23
   1800069bd:	e9 53 fd ff ff       	jmp    0x180006715
   1800069c2:	48 83 c0 22          	add    rax,0x22
   1800069c6:	e9 4a fd ff ff       	jmp    0x180006715
   1800069cb:	c6 44 04 43 6f       	mov    BYTE PTR [rsp+rax*1+0x43],0x6f
   1800069d0:	48 3d da 02 00 00    	cmp    rax,0x2da
   1800069d6:	77 10                	ja     0x1800069e8
   1800069d8:	c6 44 04 44 64       	mov    BYTE PTR [rsp+rax*1+0x44],0x64
   1800069dd:	75 12                	jne    0x1800069f1
   1800069df:	48 83 c0 25          	add    rax,0x25
   1800069e3:	e9 2d fd ff ff       	jmp    0x180006715
   1800069e8:	48 83 c0 24          	add    rax,0x24
   1800069ec:	e9 24 fd ff ff       	jmp    0x180006715
   1800069f1:	c6 44 04 45 2e       	mov    BYTE PTR [rsp+rax*1+0x45],0x2e
   1800069f6:	48 8d 48 27          	lea    rcx,[rax+0x27]
   1800069fa:	48 3d d8 02 00 00    	cmp    rax,0x2d8
   180006a00:	77 25                	ja     0x180006a27
   180006a02:	c6 44 04 46 6d       	mov    BYTE PTR [rsp+rax*1+0x46],0x6d
   180006a07:	0f 84 0b fd ff ff    	je     0x180006718
   180006a0d:	48 8d 48 28          	lea    rcx,[rax+0x28]
   180006a11:	c6 44 04 47 74       	mov    BYTE PTR [rsp+rax*1+0x47],0x74
   180006a16:	48 3d d6 02 00 00    	cmp    rax,0x2d6
   180006a1c:	0f 86 5a fb ff ff    	jbe    0x18000657c
   180006a22:	e9 f1 fc ff ff       	jmp    0x180006718
   180006a27:	48 83 c0 26          	add    rax,0x26
   180006a2b:	e9 e5 fc ff ff       	jmp    0x180006715
   180006a30:	41 57                	push   r15
   180006a32:	41 56                	push   r14
   180006a34:	56                   	push   rsi
   180006a35:	57                   	push   rdi
   180006a36:	53                   	push   rbx
   180006a37:	48 81 ec 20 05 00 00 	sub    rsp,0x520
   180006a3e:	31 c0                	xor    eax,eax
   180006a40:	48 85 c9             	test   rcx,rcx
   180006a43:	74 61                	je     0x180006aa6
   180006a45:	44 0f b6 09          	movzx  r9d,BYTE PTR [rcx]
   180006a49:	45 84 c9             	test   r9b,r9b
   180006a4c:	74 58                	je     0x180006aa6
   180006a4e:	31 d2                	xor    edx,edx
   180006a50:	44 88 4c 14 20       	mov    BYTE PTR [rsp+rdx*1+0x20],r9b
   180006a55:	44 0f b6 44 11 01    	movzx  r8d,BYTE PTR [rcx+rdx*1+0x1]
   180006a5b:	45 84 c0             	test   r8b,r8b
   180006a5e:	74 5d                	je     0x180006abd
   180006a60:	44 88 44 14 21       	mov    BYTE PTR [rsp+rdx*1+0x21],r8b
   180006a65:	44 0f b6 44 11 02    	movzx  r8d,BYTE PTR [rcx+rdx*1+0x2]
   180006a6b:	45 84 c0             	test   r8b,r8b
   180006a6e:	74 52                	je     0x180006ac2
   180006a70:	44 88 44 14 22       	mov    BYTE PTR [rsp+rdx*1+0x22],r8b
   180006a75:	44 0f b6 4c 11 03    	movzx  r9d,BYTE PTR [rcx+rdx*1+0x3]
   180006a7b:	45 84 c9             	test   r9b,r9b
   180006a7e:	74 48                	je     0x180006ac8
   180006a80:	48 81 fa fc 01 00 00 	cmp    rdx,0x1fc
   180006a87:	0f 84 d5 02 00 00    	je     0x180006d62
   180006a8d:	4c 8d 42 04          	lea    r8,[rdx+0x4]
   180006a91:	44 88 4c 14 23       	mov    BYTE PTR [rsp+rdx*1+0x23],r9b
   180006a96:	44 0f b6 4c 11 04    	movzx  r9d,BYTE PTR [rcx+rdx*1+0x4]
   180006a9c:	4c 89 c2             	mov    rdx,r8
   180006a9f:	45 84 c9             	test   r9b,r9b
   180006aa2:	75 ac                	jne    0x180006a50
   180006aa4:	eb 29                	jmp    0x180006acf
   180006aa6:	45 31 c0             	xor    r8d,r8d
   180006aa9:	42 c6 44 04 20 00    	mov    BYTE PTR [rsp+r8*1+0x20],0x0
   180006aaf:	0f b6 5c 24 20       	movzx  ebx,BYTE PTR [rsp+0x20]
   180006ab4:	84 db                	test   bl,bl
   180006ab6:	75 2a                	jne    0x180006ae2
   180006ab8:	e9 fc 03 00 00       	jmp    0x180006eb9
   180006abd:	48 ff c2             	inc    rdx
   180006ac0:	eb 0a                	jmp    0x180006acc
   180006ac2:	48 83 c2 02          	add    rdx,0x2
   180006ac6:	eb 04                	jmp    0x180006acc
   180006ac8:	48 83 c2 03          	add    rdx,0x3
   180006acc:	49 89 d0             	mov    r8,rdx
   180006acf:	42 c6 44 04 20 00    	mov    BYTE PTR [rsp+r8*1+0x20],0x0
   180006ad5:	0f b6 5c 24 20       	movzx  ebx,BYTE PTR [rsp+0x20]
   180006ada:	84 db                	test   bl,bl
   180006adc:	0f 84 d7 03 00 00    	je     0x180006eb9
   180006ae2:	48 8d b4 24 20 02 00 	lea    rsi,[rsp+0x220]
   180006ae9:	00 
   180006aea:	31 ff                	xor    edi,edi
   180006aec:	4c 8d 35 ed 19 00 00 	lea    r14,[rip+0x19ed]        # 0x1800084e0
   180006af3:	45 31 ff             	xor    r15d,r15d
   180006af6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   180006afd:	00 00 00 
   180006b00:	4b 8b 04 fe          	mov    rax,QWORD PTR [r14+r15*8]
   180006b04:	41 89 d8             	mov    r8d,ebx
   180006b07:	31 c9                	xor    ecx,ecx
   180006b09:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   180006b10:	44 88 84 0c 20 02 00 	mov    BYTE PTR [rsp+rcx*1+0x220],r8b
   180006b17:	00 
   180006b18:	0f b6 54 0c 21       	movzx  edx,BYTE PTR [rsp+rcx*1+0x21]
   180006b1d:	84 d2                	test   dl,dl
   180006b1f:	74 5f                	je     0x180006b80
   180006b21:	88 94 0c 21 02 00 00 	mov    BYTE PTR [rsp+rcx*1+0x221],dl
   180006b28:	0f b6 54 0c 22       	movzx  edx,BYTE PTR [rsp+rcx*1+0x22]
   180006b2d:	84 d2                	test   dl,dl
   180006b2f:	74 5f                	je     0x180006b90
   180006b31:	88 94 0c 22 02 00 00 	mov    BYTE PTR [rsp+rcx*1+0x222],dl
   180006b38:	44 0f b6 44 0c 23    	movzx  r8d,BYTE PTR [rsp+rcx*1+0x23]
   180006b3e:	45 84 c0             	test   r8b,r8b
   180006b41:	74 53                	je     0x180006b96
   180006b43:	48 81 f9 fc 02 00 00 	cmp    rcx,0x2fc
   180006b4a:	74 60                	je     0x180006bac
   180006b4c:	48 8d 51 04          	lea    rdx,[rcx+0x4]
   180006b50:	44 88 84 0c 23 02 00 	mov    BYTE PTR [rsp+rcx*1+0x223],r8b
   180006b57:	00 
   180006b58:	44 0f b6 44 0c 24    	movzx  r8d,BYTE PTR [rsp+rcx*1+0x24]
   180006b5e:	48 89 d1             	mov    rcx,rdx
   180006b61:	45 84 c0             	test   r8b,r8b
   180006b64:	75 aa                	jne    0x180006b10
   180006b66:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   180006b6d:	00 00 00 
   180006b70:	0f b6 8c 14 1f 02 00 	movzx  ecx,BYTE PTR [rsp+rdx*1+0x21f]
   180006b77:	00 
   180006b78:	83 f9 2f             	cmp    ecx,0x2f
   180006b7b:	75 43                	jne    0x180006bc0
   180006b7d:	eb 71                	jmp    0x180006bf0
   180006b7f:	90                   	nop
   180006b80:	48 ff c1             	inc    rcx
   180006b83:	eb 15                	jmp    0x180006b9a
   180006b85:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   180006b8c:	00 00 00 00 
   180006b90:	48 83 c1 02          	add    rcx,0x2
   180006b94:	eb 04                	jmp    0x180006b9a
   180006b96:	48 83 c1 03          	add    rcx,0x3
   180006b9a:	48 89 ca             	mov    rdx,rcx
   180006b9d:	0f b6 8c 14 1f 02 00 	movzx  ecx,BYTE PTR [rsp+rdx*1+0x21f]
   180006ba4:	00 
   180006ba5:	83 f9 2f             	cmp    ecx,0x2f
   180006ba8:	75 16                	jne    0x180006bc0
   180006baa:	eb 44                	jmp    0x180006bf0
   180006bac:	ba ff 02 00 00       	mov    edx,0x2ff
   180006bb1:	0f b6 8c 14 1f 02 00 	movzx  ecx,BYTE PTR [rsp+rdx*1+0x21f]
   180006bb8:	00 
   180006bb9:	83 f9 2f             	cmp    ecx,0x2f
   180006bbc:	74 32                	je     0x180006bf0
   180006bbe:	66 90                	xchg   ax,ax
   180006bc0:	83 f9 5c             	cmp    ecx,0x5c
   180006bc3:	74 2b                	je     0x180006bf0
   180006bc5:	48 8d 4a 01          	lea    rcx,[rdx+0x1]
   180006bc9:	48 81 f9 ff 02 00 00 	cmp    rcx,0x2ff
   180006bd0:	77 1e                	ja     0x180006bf0
   180006bd2:	c6 84 14 20 02 00 00 	mov    BYTE PTR [rsp+rdx*1+0x220],0x2f
   180006bd9:	2f 
   180006bda:	0f b6 10             	movzx  edx,BYTE PTR [rax]
   180006bdd:	84 d2                	test   dl,dl
   180006bdf:	75 1f                	jne    0x180006c00
   180006be1:	eb 3b                	jmp    0x180006c1e
   180006be3:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nop WORD PTR [rax+rax*1+0x0]
   180006bea:	84 00 00 00 00 00 
   180006bf0:	48 89 d1             	mov    rcx,rdx
   180006bf3:	0f b6 10             	movzx  edx,BYTE PTR [rax]
   180006bf6:	84 d2                	test   dl,dl
   180006bf8:	74 24                	je     0x180006c1e
   180006bfa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   180006c00:	48 81 f9 fe 02 00 00 	cmp    rcx,0x2fe
   180006c07:	77 15                	ja     0x180006c1e
   180006c09:	88 94 0c 20 02 00 00 	mov    BYTE PTR [rsp+rcx*1+0x220],dl
   180006c10:	48 ff c1             	inc    rcx
   180006c13:	0f b6 50 01          	movzx  edx,BYTE PTR [rax+0x1]
   180006c17:	48 ff c0             	inc    rax
   180006c1a:	84 d2                	test   dl,dl
   180006c1c:	75 e2                	jne    0x180006c00
   180006c1e:	c6 84 0c 20 02 00 00 	mov    BYTE PTR [rsp+rcx*1+0x220],0x0
   180006c25:	00 
   180006c26:	80 38 00             	cmp    BYTE PTR [rax],0x0
   180006c29:	75 33                	jne    0x180006c5e
   180006c2b:	48 8b 05 ce 45 00 00 	mov    rax,QWORD PTR [rip+0x45ce]        # 0x18000b200
   180006c32:	48 85 c0             	test   rax,rax
   180006c35:	74 27                	je     0x180006c5e
   180006c37:	48 89 f1             	mov    rcx,rsi
   180006c3a:	31 d2                	xor    edx,edx
   180006c3c:	41 b0 01             	mov    r8b,0x1
   180006c3f:	ff d0                	call   rax
   180006c41:	84 c0                	test   al,al
   180006c43:	74 19                	je     0x180006c5e
   180006c45:	49 83 ff 15          	cmp    r15,0x15
   180006c49:	49 8d 47 01          	lea    rax,[r15+0x1]
   180006c4d:	40 0f 93 c7          	setae  dil
   180006c51:	49 89 c7             	mov    r15,rax
   180006c54:	48 83 f8 16          	cmp    rax,0x16
   180006c58:	0f 85 a2 fe ff ff    	jne    0x180006b00
   180006c5e:	31 c0                	xor    eax,eax
   180006c60:	40 f6 c7 01          	test   dil,0x1
   180006c64:	0f 84 4f 02 00 00    	je     0x180006eb9
   180006c6a:	31 c9                	xor    ecx,ecx
   180006c6c:	48 8d 05 fd 46 00 00 	lea    rax,[rip+0x46fd]        # 0x18000b370
   180006c73:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nop WORD PTR [rax+rax*1+0x0]
   180006c7a:	84 00 00 00 00 00 
   180006c80:	88 1c 01             	mov    BYTE PTR [rcx+rax*1],bl
   180006c83:	0f b6 54 0c 21       	movzx  edx,BYTE PTR [rsp+rcx*1+0x21]
   180006c88:	84 d2                	test   dl,dl
   180006c8a:	0f 84 f0 00 00 00    	je     0x180006d80
   180006c90:	88 54 01 01          	mov    BYTE PTR [rcx+rax*1+0x1],dl
   180006c94:	0f b6 54 0c 22       	movzx  edx,BYTE PTR [rsp+rcx*1+0x22]
   180006c99:	84 d2                	test   dl,dl
   180006c9b:	0f 84 e4 00 00 00    	je     0x180006d85
   180006ca1:	88 54 01 02          	mov    BYTE PTR [rcx+rax*1+0x2],dl
   180006ca5:	44 0f b6 44 0c 23    	movzx  r8d,BYTE PTR [rsp+rcx*1+0x23]
   180006cab:	45 84 c0             	test   r8b,r8b
   180006cae:	0f 84 d7 00 00 00    	je     0x180006d8b
   180006cb4:	48 81 f9 fc 01 00 00 	cmp    rcx,0x1fc
   180006cbb:	0f 84 31 01 00 00    	je     0x180006df2
   180006cc1:	48 8d 51 04          	lea    rdx,[rcx+0x4]
   180006cc5:	44 88 44 01 03       	mov    BYTE PTR [rcx+rax*1+0x3],r8b
   180006cca:	0f b6 5c 0c 24       	movzx  ebx,BYTE PTR [rsp+rcx*1+0x24]
   180006ccf:	48 89 d1             	mov    rcx,rdx
   180006cd2:	84 db                	test   bl,bl
   180006cd4:	75 aa                	jne    0x180006c80
   180006cd6:	c6 04 02 00          	mov    BYTE PTR [rdx+rax*1],0x0
   180006cda:	44 0f b6 0d 8e 46 00 	movzx  r9d,BYTE PTR [rip+0x468e]        # 0x18000b370
   180006ce1:	00 
   180006ce2:	45 84 c9             	test   r9b,r9b
   180006ce5:	0f 84 bc 00 00 00    	je     0x180006da7
   180006ceb:	45 31 c0             	xor    r8d,r8d
   180006cee:	48 8d 0d 7b 48 00 00 	lea    rcx,[rip+0x487b]        # 0x18000b570
   180006cf5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   180006cfc:	00 00 00 00 
   180006d00:	45 88 0c 08          	mov    BYTE PTR [r8+rcx*1],r9b
   180006d04:	41 0f b6 54 00 01    	movzx  edx,BYTE PTR [r8+rax*1+0x1]
   180006d0a:	84 d2                	test   dl,dl
   180006d0c:	0f 84 fc 00 00 00    	je     0x180006e0e
   180006d12:	41 88 54 08 01       	mov    BYTE PTR [r8+rcx*1+0x1],dl
   180006d17:	41 0f b6 54 00 02    	movzx  edx,BYTE PTR [r8+rax*1+0x2]
   180006d1d:	84 d2                	test   dl,dl
   180006d1f:	0f 84 ee 00 00 00    	je     0x180006e13
   180006d25:	41 88 54 08 02       	mov    BYTE PTR [r8+rcx*1+0x2],dl
   180006d2a:	45 0f b6 4c 00 03    	movzx  r9d,BYTE PTR [r8+rax*1+0x3]
   180006d30:	45 84 c9             	test   r9b,r9b
   180006d33:	0f 84 e0 00 00 00    	je     0x180006e19
   180006d39:	49 81 f8 bc 02 00 00 	cmp    r8,0x2bc
   180006d40:	0f 84 33 01 00 00    	je     0x180006e79
   180006d46:	49 8d 50 04          	lea    rdx,[r8+0x4]
   180006d4a:	45 88 4c 08 03       	mov    BYTE PTR [r8+rcx*1+0x3],r9b
   180006d4f:	45 0f b6 4c 00 04    	movzx  r9d,BYTE PTR [r8+rax*1+0x4]
   180006d55:	49 89 d0             	mov    r8,rdx
   180006d58:	45 84 c9             	test   r9b,r9b
   180006d5b:	75 a3                	jne    0x180006d00
   180006d5d:	e9 be 00 00 00       	jmp    0x180006e20
   180006d62:	41 b8 ff 01 00 00    	mov    r8d,0x1ff
   180006d68:	42 c6 44 04 20 00    	mov    BYTE PTR [rsp+r8*1+0x20],0x0
   180006d6e:	0f b6 5c 24 20       	movzx  ebx,BYTE PTR [rsp+0x20]
   180006d73:	84 db                	test   bl,bl
   180006d75:	0f 85 67 fd ff ff    	jne    0x180006ae2
   180006d7b:	e9 39 01 00 00       	jmp    0x180006eb9
   180006d80:	48 ff c1             	inc    rcx
   180006d83:	eb 0a                	jmp    0x180006d8f
   180006d85:	48 83 c1 02          	add    rcx,0x2
   180006d89:	eb 04                	jmp    0x180006d8f
   180006d8b:	48 83 c1 03          	add    rcx,0x3
   180006d8f:	48 89 ca             	mov    rdx,rcx
   180006d92:	c6 04 02 00          	mov    BYTE PTR [rdx+rax*1],0x0
   180006d96:	44 0f b6 0d d2 45 00 	movzx  r9d,BYTE PTR [rip+0x45d2]        # 0x18000b370
   180006d9d:	00 
   180006d9e:	45 84 c9             	test   r9b,r9b
   180006da1:	0f 85 44 ff ff ff    	jne    0x180006ceb
   180006da7:	0f 28 05 12 18 00 00 	movaps xmm0,XMMWORD PTR [rip+0x1812]        # 0x1800085c0
   180006dae:	0f 29 05 bb 47 00 00 	movaps XMMWORD PTR [rip+0x47bb],xmm0        # 0x18000b570
   180006db5:	48 b8 5f 74 65 6d 70 	movabs rax,0x61726f706d65745f
   180006dbc:	6f 72 61 
   180006dbf:	48 89 05 ba 47 00 00 	mov    QWORD PTR [rip+0x47ba],rax        # 0x18000b580
   180006dc6:	c7 05 b8 47 00 00 72 	mov    DWORD PTR [rip+0x47b8],0x702e7972        # 0x18000b588
   180006dcd:	79 2e 70 
   180006dd0:	c6 05 b5 47 00 00 6e 	mov    BYTE PTR [rip+0x47b5],0x6e        # 0x18000b58c
   180006dd7:	ba 1d 00 00 00       	mov    edx,0x1d
   180006ddc:	31 c0                	xor    eax,eax
   180006dde:	48 83 c0 1e          	add    rax,0x1e
   180006de2:	48 8d 0d 87 47 00 00 	lea    rcx,[rip+0x4787]        # 0x18000b570
   180006de9:	c6 04 0a 67          	mov    BYTE PTR [rdx+rcx*1],0x67
   180006ded:	e9 9c 00 00 00       	jmp    0x180006e8e
   180006df2:	ba ff 01 00 00       	mov    edx,0x1ff
   180006df7:	c6 04 02 00          	mov    BYTE PTR [rdx+rax*1],0x0
   180006dfb:	44 0f b6 0d 6d 45 00 	movzx  r9d,BYTE PTR [rip+0x456d]        # 0x18000b370
   180006e02:	00 
   180006e03:	45 84 c9             	test   r9b,r9b
   180006e06:	0f 85 df fe ff ff    	jne    0x180006ceb
   180006e0c:	eb 99                	jmp    0x180006da7
   180006e0e:	49 ff c0             	inc    r8
   180006e11:	eb 0a                	jmp    0x180006e1d
   180006e13:	49 83 c0 02          	add    r8,0x2
   180006e17:	eb 04                	jmp    0x180006e1d
   180006e19:	49 83 c0 03          	add    r8,0x3
   180006e1d:	4c 89 c2             	mov    rdx,r8
   180006e20:	0f b6 44 0a ff       	movzx  eax,BYTE PTR [rdx+rcx*1-0x1]
   180006e25:	83 f8 2f             	cmp    eax,0x2f
   180006e28:	74 05                	je     0x180006e2f
   180006e2a:	83 f8 5c             	cmp    eax,0x5c
   180006e2d:	75 16                	jne    0x180006e45
   180006e2f:	48 89 d0             	mov    rax,rdx
   180006e32:	48 3d be 02 00 00    	cmp    rax,0x2be
   180006e38:	77 54                	ja     0x180006e8e
   180006e3a:	c6 04 08 65          	mov    BYTE PTR [rax+rcx*1],0x65
   180006e3e:	75 1f                	jne    0x180006e5f
   180006e40:	48 ff c0             	inc    rax
   180006e43:	eb 49                	jmp    0x180006e8e
   180006e45:	48 8d 42 01          	lea    rax,[rdx+0x1]
   180006e49:	48 3d bf 02 00 00    	cmp    rax,0x2bf
   180006e4f:	77 40                	ja     0x180006e91
   180006e51:	c6 04 0a 2f          	mov    BYTE PTR [rdx+rcx*1],0x2f
   180006e55:	48 3d be 02 00 00    	cmp    rax,0x2be
   180006e5b:	76 dd                	jbe    0x180006e3a
   180006e5d:	eb 2f                	jmp    0x180006e8e
   180006e5f:	c6 44 08 01 64       	mov    BYTE PTR [rax+rcx*1+0x1],0x64
   180006e64:	48 3d bc 02 00 00    	cmp    rax,0x2bc
   180006e6a:	77 1e                	ja     0x180006e8a
   180006e6c:	c6 44 08 02 69       	mov    BYTE PTR [rax+rcx*1+0x2],0x69
   180006e71:	75 55                	jne    0x180006ec8
   180006e73:	48 83 c0 03          	add    rax,0x3
   180006e77:	eb 15                	jmp    0x180006e8e
   180006e79:	ba bf 02 00 00       	mov    edx,0x2bf
   180006e7e:	0f b6 44 0a ff       	movzx  eax,BYTE PTR [rdx+rcx*1-0x1]
   180006e83:	83 f8 2f             	cmp    eax,0x2f
   180006e86:	75 a2                	jne    0x180006e2a
   180006e88:	eb a5                	jmp    0x180006e2f
   180006e8a:	48 83 c0 02          	add    rax,0x2
   180006e8e:	48 89 c2             	mov    rdx,rax
   180006e91:	48 8d 05 d8 46 00 00 	lea    rax,[rip+0x46d8]        # 0x18000b570
   180006e98:	c6 04 02 00          	mov    BYTE PTR [rdx+rax*1],0x0
   180006e9c:	48 8b 05 a5 41 00 00 	mov    rax,QWORD PTR [rip+0x41a5]        # 0x18000b048
   180006ea3:	48 8d 0d 50 1e 00 00 	lea    rcx,[rip+0x1e50]        # 0x180008cfa
   180006eaa:	48 8d 15 bf 44 00 00 	lea    rdx,[rip+0x44bf]        # 0x18000b370
   180006eb1:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180006eb4:	b8 01 00 00 00       	mov    eax,0x1
   180006eb9:	48 81 c4 20 05 00 00 	add    rsp,0x520
   180006ec0:	5b                   	pop    rbx
   180006ec1:	5f                   	pop    rdi
   180006ec2:	5e                   	pop    rsi
   180006ec3:	41 5e                	pop    r14
   180006ec5:	41 5f                	pop    r15
   180006ec7:	c3                   	ret
   180006ec8:	c6 44 08 03 74       	mov    BYTE PTR [rax+rcx*1+0x3],0x74
   180006ecd:	48 3d ba 02 00 00    	cmp    rax,0x2ba
   180006ed3:	77 0d                	ja     0x180006ee2
   180006ed5:	c6 44 08 04 6f       	mov    BYTE PTR [rax+rcx*1+0x4],0x6f
   180006eda:	75 0c                	jne    0x180006ee8
   180006edc:	48 83 c0 05          	add    rax,0x5
   180006ee0:	eb ac                	jmp    0x180006e8e
   180006ee2:	48 83 c0 04          	add    rax,0x4
   180006ee6:	eb a6                	jmp    0x180006e8e
   180006ee8:	c6 44 08 05 72       	mov    BYTE PTR [rax+rcx*1+0x5],0x72
   180006eed:	48 3d b8 02 00 00    	cmp    rax,0x2b8
   180006ef3:	77 0d                	ja     0x180006f02
   180006ef5:	c6 44 08 06 2f       	mov    BYTE PTR [rax+rcx*1+0x6],0x2f
   180006efa:	75 0c                	jne    0x180006f08
   180006efc:	48 83 c0 07          	add    rax,0x7
   180006f00:	eb 8c                	jmp    0x180006e8e
   180006f02:	48 83 c0 06          	add    rax,0x6
   180006f06:	eb 86                	jmp    0x180006e8e
   180006f08:	c6 44 08 07 74       	mov    BYTE PTR [rax+rcx*1+0x7],0x74
   180006f0d:	48 3d b6 02 00 00    	cmp    rax,0x2b6
   180006f13:	77 10                	ja     0x180006f25
   180006f15:	c6 44 08 08 6f       	mov    BYTE PTR [rax+rcx*1+0x8],0x6f
   180006f1a:	75 12                	jne    0x180006f2e
   180006f1c:	48 83 c0 09          	add    rax,0x9
   180006f20:	e9 69 ff ff ff       	jmp    0x180006e8e
   180006f25:	48 83 c0 08          	add    rax,0x8
   180006f29:	e9 60 ff ff ff       	jmp    0x180006e8e
   180006f2e:	c6 44 08 09 6f       	mov    BYTE PTR [rax+rcx*1+0x9],0x6f
   180006f33:	48 3d b4 02 00 00    	cmp    rax,0x2b4
   180006f39:	77 10                	ja     0x180006f4b
   180006f3b:	c6 44 08 0a 6c       	mov    BYTE PTR [rax+rcx*1+0xa],0x6c
   180006f40:	75 12                	jne    0x180006f54
   180006f42:	48 83 c0 0b          	add    rax,0xb
   180006f46:	e9 43 ff ff ff       	jmp    0x180006e8e
   180006f4b:	48 83 c0 0a          	add    rax,0xa
   180006f4f:	e9 3a ff ff ff       	jmp    0x180006e8e
   180006f54:	c6 44 08 0b 5f       	mov    BYTE PTR [rax+rcx*1+0xb],0x5f
   180006f59:	48 3d b2 02 00 00    	cmp    rax,0x2b2
   180006f5f:	77 10                	ja     0x180006f71
   180006f61:	c6 44 08 0c 72       	mov    BYTE PTR [rax+rcx*1+0xc],0x72
   180006f66:	75 12                	jne    0x180006f7a
   180006f68:	48 83 c0 0d          	add    rax,0xd
   180006f6c:	e9 1d ff ff ff       	jmp    0x180006e8e
   180006f71:	48 83 c0 0c          	add    rax,0xc
   180006f75:	e9 14 ff ff ff       	jmp    0x180006e8e
   180006f7a:	c6 44 08 0d 61       	mov    BYTE PTR [rax+rcx*1+0xd],0x61
   180006f7f:	48 3d b0 02 00 00    	cmp    rax,0x2b0
   180006f85:	77 10                	ja     0x180006f97
   180006f87:	c6 44 08 0e 69       	mov    BYTE PTR [rax+rcx*1+0xe],0x69
   180006f8c:	75 12                	jne    0x180006fa0
   180006f8e:	48 83 c0 0f          	add    rax,0xf
   180006f92:	e9 f7 fe ff ff       	jmp    0x180006e8e
   180006f97:	48 83 c0 0e          	add    rax,0xe
   180006f9b:	e9 ee fe ff ff       	jmp    0x180006e8e
   180006fa0:	c6 44 08 0f 6c       	mov    BYTE PTR [rax+rcx*1+0xf],0x6c
   180006fa5:	48 3d ae 02 00 00    	cmp    rax,0x2ae
   180006fab:	77 10                	ja     0x180006fbd
   180006fad:	c6 44 08 10 5f       	mov    BYTE PTR [rax+rcx*1+0x10],0x5f
   180006fb2:	75 12                	jne    0x180006fc6
   180006fb4:	48 83 c0 11          	add    rax,0x11
   180006fb8:	e9 d1 fe ff ff       	jmp    0x180006e8e
   180006fbd:	48 83 c0 10          	add    rax,0x10
   180006fc1:	e9 c8 fe ff ff       	jmp    0x180006e8e
   180006fc6:	c6 44 08 11 74       	mov    BYTE PTR [rax+rcx*1+0x11],0x74
   180006fcb:	48 3d ac 02 00 00    	cmp    rax,0x2ac
   180006fd1:	77 10                	ja     0x180006fe3
   180006fd3:	c6 44 08 12 65       	mov    BYTE PTR [rax+rcx*1+0x12],0x65
   180006fd8:	75 12                	jne    0x180006fec
   180006fda:	48 83 c0 13          	add    rax,0x13
   180006fde:	e9 ab fe ff ff       	jmp    0x180006e8e
   180006fe3:	48 83 c0 12          	add    rax,0x12
   180006fe7:	e9 a2 fe ff ff       	jmp    0x180006e8e
   180006fec:	c6 44 08 13 6d       	mov    BYTE PTR [rax+rcx*1+0x13],0x6d
   180006ff1:	48 3d aa 02 00 00    	cmp    rax,0x2aa
   180006ff7:	77 10                	ja     0x180007009
   180006ff9:	c6 44 08 14 70       	mov    BYTE PTR [rax+rcx*1+0x14],0x70
   180006ffe:	75 12                	jne    0x180007012
   180007000:	48 83 c0 15          	add    rax,0x15
   180007004:	e9 85 fe ff ff       	jmp    0x180006e8e
   180007009:	48 83 c0 14          	add    rax,0x14
   18000700d:	e9 7c fe ff ff       	jmp    0x180006e8e
   180007012:	c6 44 08 15 6f       	mov    BYTE PTR [rax+rcx*1+0x15],0x6f
   180007017:	48 3d a8 02 00 00    	cmp    rax,0x2a8
   18000701d:	77 10                	ja     0x18000702f
   18000701f:	c6 44 08 16 72       	mov    BYTE PTR [rax+rcx*1+0x16],0x72
   180007024:	75 12                	jne    0x180007038
   180007026:	48 83 c0 17          	add    rax,0x17
   18000702a:	e9 5f fe ff ff       	jmp    0x180006e8e
   18000702f:	48 83 c0 16          	add    rax,0x16
   180007033:	e9 56 fe ff ff       	jmp    0x180006e8e
   180007038:	c6 44 08 17 61       	mov    BYTE PTR [rax+rcx*1+0x17],0x61
   18000703d:	48 3d a6 02 00 00    	cmp    rax,0x2a6
   180007043:	77 10                	ja     0x180007055
   180007045:	c6 44 08 18 72       	mov    BYTE PTR [rax+rcx*1+0x18],0x72
   18000704a:	75 12                	jne    0x18000705e
   18000704c:	48 83 c0 19          	add    rax,0x19
   180007050:	e9 39 fe ff ff       	jmp    0x180006e8e
   180007055:	48 83 c0 18          	add    rax,0x18
   180007059:	e9 30 fe ff ff       	jmp    0x180006e8e
   18000705e:	c6 44 08 19 79       	mov    BYTE PTR [rax+rcx*1+0x19],0x79
   180007063:	48 3d a4 02 00 00    	cmp    rax,0x2a4
   180007069:	77 10                	ja     0x18000707b
   18000706b:	c6 44 08 1a 2e       	mov    BYTE PTR [rax+rcx*1+0x1a],0x2e
   180007070:	75 12                	jne    0x180007084
   180007072:	48 83 c0 1b          	add    rax,0x1b
   180007076:	e9 13 fe ff ff       	jmp    0x180006e8e
   18000707b:	48 83 c0 1a          	add    rax,0x1a
   18000707f:	e9 0a fe ff ff       	jmp    0x180006e8e
   180007084:	c6 44 08 1b 70       	mov    BYTE PTR [rax+rcx*1+0x1b],0x70
   180007089:	48 3d a2 02 00 00    	cmp    rax,0x2a2
   18000708f:	77 1a                	ja     0x1800070ab
   180007091:	48 8d 50 1d          	lea    rdx,[rax+0x1d]
   180007095:	c6 44 08 1c 6e       	mov    BYTE PTR [rax+rcx*1+0x1c],0x6e
   18000709a:	48 3d a2 02 00 00    	cmp    rax,0x2a2
   1800070a0:	0f 85 38 fd ff ff    	jne    0x180006dde
   1800070a6:	e9 e6 fd ff ff       	jmp    0x180006e91
   1800070ab:	48 83 c0 1c          	add    rax,0x1c
   1800070af:	e9 da fd ff ff       	jmp    0x180006e8e
   1800070b4:	cc                   	int3
   1800070b5:	cc                   	int3
   1800070b6:	cc                   	int3
   1800070b7:	cc                   	int3
   1800070b8:	cc                   	int3
   1800070b9:	cc                   	int3
   1800070ba:	cc                   	int3
   1800070bb:	cc                   	int3
   1800070bc:	cc                   	int3
   1800070bd:	cc                   	int3
   1800070be:	cc                   	int3
   1800070bf:	cc                   	int3
   1800070c0:	48 8b 15 81 3f 00 00 	mov    rdx,QWORD PTR [rip+0x3f81]        # 0x18000b048
   1800070c7:	31 c0                	xor    eax,eax
   1800070c9:	48 85 d2             	test   rdx,rdx
   1800070cc:	0f 84 72 03 00 00    	je     0x180007444
   1800070d2:	48 8b 52 28          	mov    rdx,QWORD PTR [rdx+0x28]
   1800070d6:	48 85 d2             	test   rdx,rdx
   1800070d9:	41 0f 94 c0          	sete   r8b
   1800070dd:	48 85 c9             	test   rcx,rcx
   1800070e0:	41 0f 94 c1          	sete   r9b
   1800070e4:	45 08 c1             	or     r9b,r8b
   1800070e7:	0f 85 57 03 00 00    	jne    0x180007444
   1800070ed:	44 0f b6 0a          	movzx  r9d,BYTE PTR [rdx]
   1800070f1:	45 84 c9             	test   r9b,r9b
   1800070f4:	74 5a                	je     0x180007150
   1800070f6:	31 c0                	xor    eax,eax
   1800070f8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   1800070ff:	00 
   180007100:	44 88 0c 01          	mov    BYTE PTR [rcx+rax*1],r9b
   180007104:	44 0f b6 44 02 01    	movzx  r8d,BYTE PTR [rdx+rax*1+0x1]
   18000710a:	45 84 c0             	test   r8b,r8b
   18000710d:	74 46                	je     0x180007155
   18000710f:	44 88 44 01 01       	mov    BYTE PTR [rcx+rax*1+0x1],r8b
   180007114:	44 0f b6 44 02 02    	movzx  r8d,BYTE PTR [rdx+rax*1+0x2]
   18000711a:	45 84 c0             	test   r8b,r8b
   18000711d:	74 3b                	je     0x18000715a
   18000711f:	44 88 44 01 02       	mov    BYTE PTR [rcx+rax*1+0x2],r8b
   180007124:	44 0f b6 4c 02 03    	movzx  r9d,BYTE PTR [rdx+rax*1+0x3]
   18000712a:	45 84 c9             	test   r9b,r9b
   18000712d:	74 31                	je     0x180007160
   18000712f:	48 3d fc 01 00 00    	cmp    rax,0x1fc
   180007135:	74 32                	je     0x180007169
   180007137:	4c 8d 40 04          	lea    r8,[rax+0x4]
   18000713b:	44 88 4c 01 03       	mov    BYTE PTR [rcx+rax*1+0x3],r9b
   180007140:	44 0f b6 4c 02 04    	movzx  r9d,BYTE PTR [rdx+rax*1+0x4]
   180007146:	4c 89 c0             	mov    rax,r8
   180007149:	45 84 c9             	test   r9b,r9b
   18000714c:	75 b2                	jne    0x180007100
   18000714e:	eb 1f                	jmp    0x18000716f
   180007150:	45 31 c0             	xor    r8d,r8d
   180007153:	eb 1a                	jmp    0x18000716f
   180007155:	48 ff c0             	inc    rax
   180007158:	eb 0a                	jmp    0x180007164
   18000715a:	48 83 c0 02          	add    rax,0x2
   18000715e:	eb 04                	jmp    0x180007164
   180007160:	48 83 c0 03          	add    rax,0x3
   180007164:	49 89 c0             	mov    r8,rax
   180007167:	eb 06                	jmp    0x18000716f
   180007169:	41 b8 ff 01 00 00    	mov    r8d,0x1ff
   18000716f:	42 c6 04 01 00       	mov    BYTE PTR [rcx+r8*1],0x0
   180007174:	48 c7 c2 ff ff ff ff 	mov    rdx,0xffffffffffffffff
   18000717b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   180007180:	80 7c 11 01 00       	cmp    BYTE PTR [rcx+rdx*1+0x1],0x0
   180007185:	48 8d 52 01          	lea    rdx,[rdx+0x1]
   180007189:	75 f5                	jne    0x180007180
   18000718b:	31 c0                	xor    eax,eax
   18000718d:	48 83 fa 13          	cmp    rdx,0x13
   180007191:	0f 82 ad 02 00 00    	jb     0x180007444
   180007197:	44 0f b6 44 11 ed    	movzx  r8d,BYTE PTR [rcx+rdx*1-0x13]
   18000719d:	45 8d 48 bf          	lea    r9d,[r8-0x41]
   1800071a1:	45 8d 50 20          	lea    r10d,[r8+0x20]
   1800071a5:	41 80 f9 1a          	cmp    r9b,0x1a
   1800071a9:	45 0f b6 ca          	movzx  r9d,r10b
   1800071ad:	45 0f 43 c8          	cmovae r9d,r8d
   1800071b1:	41 80 f9 5c          	cmp    r9b,0x5c
   1800071b5:	0f 85 89 02 00 00    	jne    0x180007444
   1800071bb:	44 0f b6 44 11 ee    	movzx  r8d,BYTE PTR [rcx+rdx*1-0x12]
   1800071c1:	45 8d 48 bf          	lea    r9d,[r8-0x41]
   1800071c5:	45 8d 50 20          	lea    r10d,[r8+0x20]
   1800071c9:	41 80 f9 1a          	cmp    r9b,0x1a
   1800071cd:	45 0f b6 ca          	movzx  r9d,r10b
   1800071d1:	45 0f 43 c8          	cmovae r9d,r8d
   1800071d5:	41 80 f9 74          	cmp    r9b,0x74
   1800071d9:	0f 85 65 02 00 00    	jne    0x180007444
   1800071df:	44 0f b6 44 11 ef    	movzx  r8d,BYTE PTR [rcx+rdx*1-0x11]
   1800071e5:	45 8d 48 bf          	lea    r9d,[r8-0x41]
   1800071e9:	45 8d 50 20          	lea    r10d,[r8+0x20]
   1800071ed:	41 80 f9 1a          	cmp    r9b,0x1a
   1800071f1:	45 0f b6 ca          	movzx  r9d,r10b
   1800071f5:	45 0f 43 c8          	cmovae r9d,r8d
   1800071f9:	41 80 f9 65          	cmp    r9b,0x65
   1800071fd:	0f 85 41 02 00 00    	jne    0x180007444
   180007203:	44 0f b6 44 11 f0    	movzx  r8d,BYTE PTR [rcx+rdx*1-0x10]
   180007209:	45 8d 48 bf          	lea    r9d,[r8-0x41]
   18000720d:	45 8d 50 20          	lea    r10d,[r8+0x20]
   180007211:	41 80 f9 1a          	cmp    r9b,0x1a
   180007215:	45 0f b6 ca          	movzx  r9d,r10b
   180007219:	45 0f 43 c8          	cmovae r9d,r8d
   18000721d:	41 80 f9 73          	cmp    r9b,0x73
   180007221:	0f 85 1d 02 00 00    	jne    0x180007444
   180007227:	44 0f b6 44 11 f1    	movzx  r8d,BYTE PTR [rcx+rdx*1-0xf]
   18000722d:	45 8d 48 bf          	lea    r9d,[r8-0x41]
   180007231:	45 8d 50 20          	lea    r10d,[r8+0x20]
   180007235:	41 80 f9 1a          	cmp    r9b,0x1a
   180007239:	45 0f b6 ca          	movzx  r9d,r10b
   18000723d:	45 0f 43 c8          	cmovae r9d,r8d
   180007241:	41 80 f9 6d          	cmp    r9b,0x6d
   180007245:	0f 85 f9 01 00 00    	jne    0x180007444
   18000724b:	44 0f b6 44 11 f2    	movzx  r8d,BYTE PTR [rcx+rdx*1-0xe]
   180007251:	45 8d 48 bf          	lea    r9d,[r8-0x41]
   180007255:	45 8d 50 20          	lea    r10d,[r8+0x20]
   180007259:	41 80 f9 1a          	cmp    r9b,0x1a
   18000725d:	45 0f b6 ca          	movzx  r9d,r10b
   180007261:	45 0f 43 c8          	cmovae r9d,r8d
   180007265:	41 80 f9 69          	cmp    r9b,0x69
   180007269:	0f 85 d5 01 00 00    	jne    0x180007444
   18000726f:	44 0f b6 44 11 f3    	movzx  r8d,BYTE PTR [rcx+rdx*1-0xd]
   180007275:	45 8d 48 bf          	lea    r9d,[r8-0x41]
   180007279:	45 8d 50 20          	lea    r10d,[r8+0x20]
   18000727d:	41 80 f9 1a          	cmp    r9b,0x1a
   180007281:	45 0f b6 ca          	movzx  r9d,r10b
   180007285:	45 0f 43 c8          	cmovae r9d,r8d
   180007289:	41 80 f9 6f          	cmp    r9b,0x6f
   18000728d:	0f 85 b1 01 00 00    	jne    0x180007444
   180007293:	44 0f b6 44 11 f4    	movzx  r8d,BYTE PTR [rcx+rdx*1-0xc]
   180007299:	45 8d 48 bf          	lea    r9d,[r8-0x41]
   18000729d:	45 8d 50 20          	lea    r10d,[r8+0x20]
   1800072a1:	41 80 f9 1a          	cmp    r9b,0x1a
   1800072a5:	45 0f b6 ca          	movzx  r9d,r10b
   1800072a9:	45 0f 43 c8          	cmovae r9d,r8d
   1800072ad:	41 80 f9 6c          	cmp    r9b,0x6c
   1800072b1:	0f 85 8d 01 00 00    	jne    0x180007444
   1800072b7:	44 0f b6 44 11 f5    	movzx  r8d,BYTE PTR [rcx+rdx*1-0xb]
   1800072bd:	45 8d 48 bf          	lea    r9d,[r8-0x41]
   1800072c1:	45 8d 50 20          	lea    r10d,[r8+0x20]
   1800072c5:	41 80 f9 1a          	cmp    r9b,0x1a
   1800072c9:	45 0f b6 ca          	movzx  r9d,r10b
   1800072cd:	45 0f 43 c8          	cmovae r9d,r8d
   1800072d1:	41 80 f9 6f          	cmp    r9b,0x6f
   1800072d5:	0f 85 69 01 00 00    	jne    0x180007444
   1800072db:	44 0f b6 44 11 f6    	movzx  r8d,BYTE PTR [rcx+rdx*1-0xa]
   1800072e1:	45 8d 48 bf          	lea    r9d,[r8-0x41]
   1800072e5:	45 8d 50 20          	lea    r10d,[r8+0x20]
   1800072e9:	41 80 f9 1a          	cmp    r9b,0x1a
   1800072ed:	45 0f b6 ca          	movzx  r9d,r10b
   1800072f1:	45 0f 43 c8          	cmovae r9d,r8d
   1800072f5:	41 80 f9 61          	cmp    r9b,0x61
   1800072f9:	0f 85 45 01 00 00    	jne    0x180007444
   1800072ff:	44 0f b6 44 11 f7    	movzx  r8d,BYTE PTR [rcx+rdx*1-0x9]
   180007305:	45 8d 48 bf          	lea    r9d,[r8-0x41]
   180007309:	45 8d 50 20          	lea    r10d,[r8+0x20]
   18000730d:	41 80 f9 1a          	cmp    r9b,0x1a
   180007311:	45 0f b6 ca          	movzx  r9d,r10b
   180007315:	45 0f 43 c8          	cmovae r9d,r8d
   180007319:	41 80 f9 64          	cmp    r9b,0x64
   18000731d:	0f 85 21 01 00 00    	jne    0x180007444
   180007323:	44 0f b6 44 11 f8    	movzx  r8d,BYTE PTR [rcx+rdx*1-0x8]
   180007329:	45 8d 48 bf          	lea    r9d,[r8-0x41]
   18000732d:	45 8d 50 20          	lea    r10d,[r8+0x20]
   180007331:	41 80 f9 1a          	cmp    r9b,0x1a
   180007335:	45 0f b6 ca          	movzx  r9d,r10b
   180007339:	45 0f 43 c8          	cmovae r9d,r8d
   18000733d:	41 80 f9 65          	cmp    r9b,0x65
   180007341:	0f 85 fd 00 00 00    	jne    0x180007444
   180007347:	44 0f b6 44 11 f9    	movzx  r8d,BYTE PTR [rcx+rdx*1-0x7]
   18000734d:	45 8d 48 bf          	lea    r9d,[r8-0x41]
   180007351:	45 8d 50 20          	lea    r10d,[r8+0x20]
   180007355:	41 80 f9 1a          	cmp    r9b,0x1a
   180007359:	45 0f b6 ca          	movzx  r9d,r10b
   18000735d:	45 0f 43 c8          	cmovae r9d,r8d
   180007361:	41 80 f9 72          	cmp    r9b,0x72
   180007365:	0f 85 d9 00 00 00    	jne    0x180007444
   18000736b:	44 0f b6 44 11 fa    	movzx  r8d,BYTE PTR [rcx+rdx*1-0x6]
   180007371:	45 8d 48 bf          	lea    r9d,[r8-0x41]
   180007375:	45 8d 50 20          	lea    r10d,[r8+0x20]
   180007379:	41 80 f9 1a          	cmp    r9b,0x1a
   18000737d:	45 0f b6 ca          	movzx  r9d,r10b
   180007381:	45 0f 43 c8          	cmovae r9d,r8d
   180007385:	41 80 f9 5c          	cmp    r9b,0x5c
   180007389:	0f 85 b5 00 00 00    	jne    0x180007444
   18000738f:	44 0f b6 44 11 fb    	movzx  r8d,BYTE PTR [rcx+rdx*1-0x5]
   180007395:	45 8d 48 bf          	lea    r9d,[r8-0x41]
   180007399:	45 8d 50 20          	lea    r10d,[r8+0x20]
   18000739d:	41 80 f9 1a          	cmp    r9b,0x1a
   1800073a1:	45 0f b6 ca          	movzx  r9d,r10b
   1800073a5:	45 0f 43 c8          	cmovae r9d,r8d
   1800073a9:	41 80 f9 62          	cmp    r9b,0x62
   1800073ad:	0f 85 91 00 00 00    	jne    0x180007444
   1800073b3:	44 0f b6 44 11 fc    	movzx  r8d,BYTE PTR [rcx+rdx*1-0x4]
   1800073b9:	45 8d 48 bf          	lea    r9d,[r8-0x41]
   1800073bd:	45 8d 50 20          	lea    r10d,[r8+0x20]
   1800073c1:	41 80 f9 1a          	cmp    r9b,0x1a
   1800073c5:	45 0f b6 ca          	movzx  r9d,r10b
   1800073c9:	45 0f 43 c8          	cmovae r9d,r8d
   1800073cd:	41 80 f9 75          	cmp    r9b,0x75
   1800073d1:	75 71                	jne    0x180007444
   1800073d3:	44 0f b6 44 11 fd    	movzx  r8d,BYTE PTR [rcx+rdx*1-0x3]
   1800073d9:	45 8d 48 bf          	lea    r9d,[r8-0x41]
   1800073dd:	45 8d 50 20          	lea    r10d,[r8+0x20]
   1800073e1:	41 80 f9 1a          	cmp    r9b,0x1a
   1800073e5:	45 0f b6 ca          	movzx  r9d,r10b
   1800073e9:	45 0f 43 c8          	cmovae r9d,r8d
   1800073ed:	41 80 f9 69          	cmp    r9b,0x69
   1800073f1:	75 51                	jne    0x180007444
   1800073f3:	44 0f b6 44 11 fe    	movzx  r8d,BYTE PTR [rcx+rdx*1-0x2]
   1800073f9:	45 8d 48 bf          	lea    r9d,[r8-0x41]
   1800073fd:	45 8d 50 20          	lea    r10d,[r8+0x20]
   180007401:	41 80 f9 1a          	cmp    r9b,0x1a
   180007405:	45 0f b6 ca          	movzx  r9d,r10b
   180007409:	45 0f 43 c8          	cmovae r9d,r8d
   18000740d:	41 80 f9 6c          	cmp    r9b,0x6c
   180007411:	75 31                	jne    0x180007444
   180007413:	0f b6 54 11 ff       	movzx  edx,BYTE PTR [rcx+rdx*1-0x1]
   180007418:	44 8d 42 bf          	lea    r8d,[rdx-0x41]
   18000741c:	44 8d 4a 20          	lea    r9d,[rdx+0x20]
   180007420:	41 80 f8 1a          	cmp    r8b,0x1a
   180007424:	45 0f b6 c1          	movzx  r8d,r9b
   180007428:	44 0f 43 c2          	cmovae r8d,edx
   18000742c:	41 80 f8 64          	cmp    r8b,0x64
   180007430:	75 12                	jne    0x180007444
   180007432:	80 39 00             	cmp    BYTE PTR [rcx],0x0
   180007435:	48 8d 49 01          	lea    rcx,[rcx+0x1]
   180007439:	75 f7                	jne    0x180007432
   18000743b:	c6 41 ec 00          	mov    BYTE PTR [rcx-0x14],0x0
   18000743f:	b8 01 00 00 00       	mov    eax,0x1
   180007444:	c3                   	ret
   180007445:	cc                   	int3
   180007446:	cc                   	int3
   180007447:	cc                   	int3
   180007448:	cc                   	int3
   180007449:	cc                   	int3
   18000744a:	cc                   	int3
   18000744b:	cc                   	int3
   18000744c:	cc                   	int3
   18000744d:	cc                   	int3
   18000744e:	cc                   	int3
   18000744f:	cc                   	int3
   180007450:	41 56                	push   r14
   180007452:	56                   	push   rsi
   180007453:	57                   	push   rdi
   180007454:	53                   	push   rbx
   180007455:	48 83 ec 28          	sub    rsp,0x28
   180007459:	48 85 d2             	test   rdx,rdx
   18000745c:	0f 84 f1 03 00 00    	je     0x180007853
   180007462:	48 89 d6             	mov    rsi,rdx
   180007465:	48 89 cf             	mov    rdi,rcx
   180007468:	48 8b 05 d9 3b 00 00 	mov    rax,QWORD PTR [rip+0x3bd9]        # 0x18000b048
   18000746f:	ba 18 00 00 00       	mov    edx,0x18
   180007474:	48 89 f1             	mov    rcx,rsi
   180007477:	ff 50 60             	call   QWORD PTR [rax+0x60]
   18000747a:	85 c0                	test   eax,eax
   18000747c:	0f 84 d1 03 00 00    	je     0x180007853
   180007482:	80 3d 57 85 00 00 00 	cmp    BYTE PTR [rip+0x8557],0x0        # 0x18000f9e0
   180007489:	0f 84 8d 01 00 00    	je     0x18000761c
   18000748f:	48 8b 3e             	mov    rdi,QWORD PTR [rsi]
   180007492:	48 85 ff             	test   rdi,rdi
   180007495:	0f 84 b8 03 00 00    	je     0x180007853
   18000749b:	48 8b 5e 08          	mov    rbx,QWORD PTR [rsi+0x8]
   18000749f:	48 85 db             	test   rbx,rbx
   1800074a2:	0f 84 ab 03 00 00    	je     0x180007853
   1800074a8:	48 89 da             	mov    rdx,rbx
   1800074ab:	48 29 fa             	sub    rdx,rdi
   1800074ae:	0f 82 9f 03 00 00    	jb     0x180007853
   1800074b4:	0f 94 c0             	sete   al
   1800074b7:	48 b9 87 f1 2a 8d 3b 	movabs rcx,0xe530a33b8d2af187
   1800074be:	a3 30 e5 
   1800074c1:	48 0f af ca          	imul   rcx,rdx
   1800074c5:	48 c1 c9 03          	ror    rcx,0x3
   1800074c9:	49 b8 82 e8 34 67 9b 	movabs r8,0x7979b6734e882
   1800074d0:	97 07 00 
   1800074d3:	4c 39 c1             	cmp    rcx,r8
   1800074d6:	0f 97 c1             	seta   cl
   1800074d9:	48 81 fa b8 8f 08 00 	cmp    rdx,0x88fb8
   1800074e0:	41 0f 93 c0          	setae  r8b
   1800074e4:	41 08 c0             	or     r8b,al
   1800074e7:	41 08 c8             	or     r8b,cl
   1800074ea:	0f 85 63 03 00 00    	jne    0x180007853
   1800074f0:	48 8b 05 51 3b 00 00 	mov    rax,QWORD PTR [rip+0x3b51]        # 0x18000b048
   1800074f7:	48 89 f9             	mov    rcx,rdi
   1800074fa:	ff 50 60             	call   QWORD PTR [rax+0x60]
   1800074fd:	85 c0                	test   eax,eax
   1800074ff:	0f 95 c0             	setne  al
   180007502:	48 39 fb             	cmp    rbx,rdi
   180007505:	0f 97 c1             	seta   cl
   180007508:	20 c1                	and    cl,al
   18000750a:	80 f9 01             	cmp    cl,0x1
   18000750d:	74 21                	je     0x180007530
   18000750f:	e9 3f 03 00 00       	jmp    0x180007853
   180007514:	66 66 66 2e 0f 1f 84 	data16 data16 cs nop WORD PTR [rax+rax*1+0x0]
   18000751b:	00 00 00 00 00 
   180007520:	48 81 c7 b8 21 00 00 	add    rdi,0x21b8
   180007527:	48 39 df             	cmp    rdi,rbx
   18000752a:	0f 83 23 03 00 00    	jae    0x180007853
   180007530:	48 8b 77 08          	mov    rsi,QWORD PTR [rdi+0x8]
   180007534:	48 85 f6             	test   rsi,rsi
   180007537:	74 e7                	je     0x180007520
   180007539:	4c 8b 77 10          	mov    r14,QWORD PTR [rdi+0x10]
   18000753d:	4d 85 f6             	test   r14,r14
   180007540:	74 de                	je     0x180007520
   180007542:	4c 89 f2             	mov    rdx,r14
   180007545:	48 29 f2             	sub    rdx,rsi
   180007548:	72 d6                	jb     0x180007520
   18000754a:	48 81 fa 00 10 00 00 	cmp    rdx,0x1000
   180007551:	77 cd                	ja     0x180007520
   180007553:	89 d0                	mov    eax,edx
   180007555:	83 e0 0f             	and    eax,0xf
   180007558:	75 c6                	jne    0x180007520
   18000755a:	49 39 f6             	cmp    r14,rsi
   18000755d:	74 c1                	je     0x180007520
   18000755f:	48 8b 05 e2 3a 00 00 	mov    rax,QWORD PTR [rip+0x3ae2]        # 0x18000b048
   180007566:	48 89 f1             	mov    rcx,rsi
   180007569:	ff 50 60             	call   QWORD PTR [rax+0x60]
   18000756c:	85 c0                	test   eax,eax
   18000756e:	0f 95 c0             	setne  al
   180007571:	4c 39 f6             	cmp    rsi,r14
   180007574:	0f 92 c1             	setb   cl
   180007577:	20 c1                	and    cl,al
   180007579:	80 f9 01             	cmp    cl,0x1
   18000757c:	75 a2                	jne    0x180007520
   18000757e:	f3 0f 10 05 8e 3a 00 	movss  xmm0,DWORD PTR [rip+0x3a8e]        # 0x18000b014
   180007585:	00 
   180007586:	f3 0f 10 0d 82 3a 00 	movss  xmm1,DWORD PTR [rip+0x3a82]        # 0x18000b010
   18000758d:	00 
   18000758e:	f3 0f 10 15 76 3a 00 	movss  xmm2,DWORD PTR [rip+0x3a76]        # 0x18000b00c
   180007595:	00 
   180007596:	f3 0f 10 1d 6a 3a 00 	movss  xmm3,DWORD PTR [rip+0x3a6a]        # 0x18000b008
   18000759d:	00 
   18000759e:	48 8b 05 13 84 00 00 	mov    rax,QWORD PTR [rip+0x8413]        # 0x18000f9b8
   1800075a5:	eb 25                	jmp    0x1800075cc
   1800075a7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   1800075ae:	00 00 
   1800075b0:	f2 0f 10 6e 08       	movsd  xmm5,QWORD PTR [rsi+0x8]
   1800075b5:	0f 14 e4             	unpcklps xmm4,xmm4
   1800075b8:	0f 59 e5             	mulps  xmm4,xmm5
   1800075bb:	0f 13 66 08          	movlps QWORD PTR [rsi+0x8],xmm4
   1800075bf:	48 83 c6 10          	add    rsi,0x10
   1800075c3:	4c 39 f6             	cmp    rsi,r14
   1800075c6:	0f 83 54 ff ff ff    	jae    0x180007520
   1800075cc:	48 8b 0e             	mov    rcx,QWORD PTR [rsi]
   1800075cf:	48 85 c0             	test   rax,rax
   1800075d2:	74 16                	je     0x1800075ea
   1800075d4:	48 39 c1             	cmp    rcx,rax
   1800075d7:	75 11                	jne    0x1800075ea
   1800075d9:	48 8b 0d e0 83 00 00 	mov    rcx,QWORD PTR [rip+0x83e0]        # 0x18000f9c0
   1800075e0:	48 89 0e             	mov    QWORD PTR [rsi],rcx
   1800075e3:	48 8b 05 ce 83 00 00 	mov    rax,QWORD PTR [rip+0x83ce]        # 0x18000f9b8
   1800075ea:	0f 28 e3             	movaps xmm4,xmm3
   1800075ed:	48 3b 0d d4 83 00 00 	cmp    rcx,QWORD PTR [rip+0x83d4]        # 0x18000f9c8
   1800075f4:	74 ba                	je     0x1800075b0
   1800075f6:	0f 28 e2             	movaps xmm4,xmm2
   1800075f9:	48 3b 0d d0 83 00 00 	cmp    rcx,QWORD PTR [rip+0x83d0]        # 0x18000f9d0
   180007600:	74 ae                	je     0x1800075b0
   180007602:	0f 28 e1             	movaps xmm4,xmm1
   180007605:	48 3b 0d b4 83 00 00 	cmp    rcx,QWORD PTR [rip+0x83b4]        # 0x18000f9c0
   18000760c:	74 a2                	je     0x1800075b0
   18000760e:	0f 28 e0             	movaps xmm4,xmm0
   180007611:	48 3b 0d c0 83 00 00 	cmp    rcx,QWORD PTR [rip+0x83c0]        # 0x18000f9d8
   180007618:	75 a5                	jne    0x1800075bf
   18000761a:	eb 94                	jmp    0x1800075b0
   18000761c:	48 85 ff             	test   rdi,rdi
   18000761f:	0f 84 2e 02 00 00    	je     0x180007853
   180007625:	48 8b 05 1c 3a 00 00 	mov    rax,QWORD PTR [rip+0x3a1c]        # 0x18000b048
   18000762c:	48 85 c0             	test   rax,rax
   18000762f:	0f 95 c1             	setne  cl
   180007632:	4c 8b 35 17 3a 00 00 	mov    r14,QWORD PTR [rip+0x3a17]        # 0x18000b050
   180007639:	4d 85 f6             	test   r14,r14
   18000763c:	0f 95 c2             	setne  dl
   18000763f:	20 ca                	and    dl,cl
   180007641:	80 fa 01             	cmp    dl,0x1
   180007644:	0f 85 09 02 00 00    	jne    0x180007853
   18000764a:	48 81 78 18 44 a8 2a 	cmp    QWORD PTR [rax+0x18],0x2aa844
   180007651:	00 
   180007652:	0f 82 fb 01 00 00    	jb     0x180007853
   180007658:	49 8d 9e 30 a8 2a 00 	lea    rbx,[r14+0x2aa830]
   18000765f:	48 8b 40 60          	mov    rax,QWORD PTR [rax+0x60]
   180007663:	48 85 c0             	test   rax,rax
   180007666:	74 12                	je     0x18000767a
   180007668:	ba 14 00 00 00       	mov    edx,0x14
   18000766d:	48 89 d9             	mov    rcx,rbx
   180007670:	ff d0                	call   rax
   180007672:	85 c0                	test   eax,eax
   180007674:	0f 84 d9 01 00 00    	je     0x180007853
   18000767a:	80 3b 40             	cmp    BYTE PTR [rbx],0x40
   18000767d:	0f 85 d0 01 00 00    	jne    0x180007853
   180007683:	41 80 be 31 a8 2a 00 	cmp    BYTE PTR [r14+0x2aa831],0x55
   18000768a:	55 
   18000768b:	0f 85 c2 01 00 00    	jne    0x180007853
   180007691:	41 80 be 32 a8 2a 00 	cmp    BYTE PTR [r14+0x2aa832],0x57
   180007698:	57 
   180007699:	0f 85 b4 01 00 00    	jne    0x180007853
   18000769f:	41 80 be 33 a8 2a 00 	cmp    BYTE PTR [r14+0x2aa833],0x41
   1800076a6:	41 
   1800076a7:	0f 85 a6 01 00 00    	jne    0x180007853
   1800076ad:	41 80 be 34 a8 2a 00 	cmp    BYTE PTR [r14+0x2aa834],0x56
   1800076b4:	56 
   1800076b5:	0f 85 98 01 00 00    	jne    0x180007853
   1800076bb:	41 80 be 35 a8 2a 00 	cmp    BYTE PTR [r14+0x2aa835],0x48
   1800076c2:	48 
   1800076c3:	0f 85 8a 01 00 00    	jne    0x180007853
   1800076c9:	41 80 be 36 a8 2a 00 	cmp    BYTE PTR [r14+0x2aa836],0x8b
   1800076d0:	8b 
   1800076d1:	0f 85 7c 01 00 00    	jne    0x180007853
   1800076d7:	41 80 be 37 a8 2a 00 	cmp    BYTE PTR [r14+0x2aa837],0xec
   1800076de:	ec 
   1800076df:	0f 85 6e 01 00 00    	jne    0x180007853
   1800076e5:	41 80 be 38 a8 2a 00 	cmp    BYTE PTR [r14+0x2aa838],0x48
   1800076ec:	48 
   1800076ed:	0f 85 60 01 00 00    	jne    0x180007853
   1800076f3:	41 80 be 39 a8 2a 00 	cmp    BYTE PTR [r14+0x2aa839],0x83
   1800076fa:	83 
   1800076fb:	0f 85 52 01 00 00    	jne    0x180007853
   180007701:	41 80 be 3a a8 2a 00 	cmp    BYTE PTR [r14+0x2aa83a],0xec
   180007708:	ec 
   180007709:	0f 85 44 01 00 00    	jne    0x180007853
   18000770f:	41 80 be 3b a8 2a 00 	cmp    BYTE PTR [r14+0x2aa83b],0x40
   180007716:	40 
   180007717:	0f 85 36 01 00 00    	jne    0x180007853
   18000771d:	41 80 be 3c a8 2a 00 	cmp    BYTE PTR [r14+0x2aa83c],0x48
   180007724:	48 
   180007725:	0f 85 28 01 00 00    	jne    0x180007853
   18000772b:	41 80 be 3d a8 2a 00 	cmp    BYTE PTR [r14+0x2aa83d],0xc7
   180007732:	c7 
   180007733:	0f 85 1a 01 00 00    	jne    0x180007853
   180007739:	41 80 be 3e a8 2a 00 	cmp    BYTE PTR [r14+0x2aa83e],0x45
   180007740:	45 
   180007741:	0f 85 0c 01 00 00    	jne    0x180007853
   180007747:	41 80 be 3f a8 2a 00 	cmp    BYTE PTR [r14+0x2aa83f],0xe0
   18000774e:	e0 
   18000774f:	0f 85 fe 00 00 00    	jne    0x180007853
   180007755:	41 80 be 40 a8 2a 00 	cmp    BYTE PTR [r14+0x2aa840],0xfe
   18000775c:	fe 
   18000775d:	0f 85 f0 00 00 00    	jne    0x180007853
   180007763:	41 80 be 41 a8 2a 00 	cmp    BYTE PTR [r14+0x2aa841],0xff
   18000776a:	ff 
   18000776b:	0f 85 e2 00 00 00    	jne    0x180007853
   180007771:	41 80 be 42 a8 2a 00 	cmp    BYTE PTR [r14+0x2aa842],0xff
   180007778:	ff 
   180007779:	0f 85 d4 00 00 00    	jne    0x180007853
   18000777f:	41 80 be 43 a8 2a 00 	cmp    BYTE PTR [r14+0x2aa843],0xff
   180007786:	ff 
   180007787:	0f 85 c6 00 00 00    	jne    0x180007853
   18000778d:	bb 30 a8 2a 00       	mov    ebx,0x2aa830
   180007792:	48 03 1d b7 38 00 00 	add    rbx,QWORD PTR [rip+0x38b7]        # 0x18000b050
   180007799:	48 8d 15 67 11 00 00 	lea    rdx,[rip+0x1167]        # 0x180008907
   1800077a0:	48 89 f9             	mov    rcx,rdi
   1800077a3:	ff d3                	call   rbx
   1800077a5:	48 89 05 1c 82 00 00 	mov    QWORD PTR [rip+0x821c],rax        # 0x18000f9c8
   1800077ac:	48 8d 15 72 1a 00 00 	lea    rdx,[rip+0x1a72]        # 0x180009225
   1800077b3:	48 89 f9             	mov    rcx,rdi
   1800077b6:	ff d3                	call   rbx
   1800077b8:	48 89 05 11 82 00 00 	mov    QWORD PTR [rip+0x8211],rax        # 0x18000f9d0
   1800077bf:	48 8d 15 1c 12 00 00 	lea    rdx,[rip+0x121c]        # 0x1800089e2
   1800077c6:	48 89 f9             	mov    rcx,rdi
   1800077c9:	ff d3                	call   rbx
   1800077cb:	48 89 05 ee 81 00 00 	mov    QWORD PTR [rip+0x81ee],rax        # 0x18000f9c0
   1800077d2:	48 8d 15 53 1a 00 00 	lea    rdx,[rip+0x1a53]        # 0x18000922c
   1800077d9:	48 89 f9             	mov    rcx,rdi
   1800077dc:	ff d3                	call   rbx
   1800077de:	48 89 05 f3 81 00 00 	mov    QWORD PTR [rip+0x81f3],rax        # 0x18000f9d8
   1800077e5:	48 8d 15 23 11 00 00 	lea    rdx,[rip+0x1123]        # 0x18000890f
   1800077ec:	48 89 f9             	mov    rcx,rdi
   1800077ef:	ff d3                	call   rbx
   1800077f1:	48 89 05 c0 81 00 00 	mov    QWORD PTR [rip+0x81c0],rax        # 0x18000f9b8
   1800077f8:	f3 0f 7e 05 d0 81 00 	movq   xmm0,QWORD PTR [rip+0x81d0]        # 0x18000f9d0
   1800077ff:	00 
   180007800:	f3 0f 7e 0d c0 81 00 	movq   xmm1,QWORD PTR [rip+0x81c0]        # 0x18000f9c8
   180007807:	00 
   180007808:	66 0f 6c c8          	punpcklqdq xmm1,xmm0
   18000780c:	f3 0f 7e 05 c4 81 00 	movq   xmm0,QWORD PTR [rip+0x81c4]        # 0x18000f9d8
   180007813:	00 
   180007814:	f3 0f 7e 15 a4 81 00 	movq   xmm2,QWORD PTR [rip+0x81a4]        # 0x18000f9c0
   18000781b:	00 
   18000781c:	66 0f 6c d0          	punpcklqdq xmm2,xmm0
   180007820:	66 0f ef c0          	pxor   xmm0,xmm0
   180007824:	66 0f 76 d0          	pcmpeqd xmm2,xmm0
   180007828:	66 0f 76 c8          	pcmpeqd xmm1,xmm0
   18000782c:	66 0f 6f c1          	movdqa xmm0,xmm1
   180007830:	0f c6 c2 dd          	shufps xmm0,xmm2,0xdd
   180007834:	0f c6 ca 88          	shufps xmm1,xmm2,0x88
   180007838:	0f 54 c8             	andps  xmm1,xmm0
   18000783b:	0f 50 c1             	movmskps eax,xmm1
   18000783e:	85 c0                	test   eax,eax
   180007840:	74 1c                	je     0x18000785e
   180007842:	48 8b 05 ff 37 00 00 	mov    rax,QWORD PTR [rip+0x37ff]        # 0x18000b048
   180007849:	48 8d 0d 81 20 00 00 	lea    rcx,[rip+0x2081]        # 0x1800098d1
   180007850:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180007853:	90                   	nop
   180007854:	48 83 c4 28          	add    rsp,0x28
   180007858:	5b                   	pop    rbx
   180007859:	5f                   	pop    rdi
   18000785a:	5e                   	pop    rsi
   18000785b:	41 5e                	pop    r14
   18000785d:	c3                   	ret
   18000785e:	c6 05 7b 81 00 00 01 	mov    BYTE PTR [rip+0x817b],0x1        # 0x18000f9e0
   180007865:	48 8b 05 dc 37 00 00 	mov    rax,QWORD PTR [rip+0x37dc]        # 0x18000b048
   18000786c:	48 8d 0d 7b 0d 00 00 	lea    rcx,[rip+0xd7b]        # 0x1800085ee
   180007873:	ff 50 38             	call   QWORD PTR [rax+0x38]
   180007876:	48 8b 3e             	mov    rdi,QWORD PTR [rsi]
   180007879:	48 85 ff             	test   rdi,rdi
   18000787c:	0f 85 19 fc ff ff    	jne    0x18000749b
   180007882:	eb cf                	jmp    0x180007853
   180007884:	cc                   	int3
   180007885:	cc                   	int3
   180007886:	cc                   	int3
   180007887:	cc                   	int3
   180007888:	cc                   	int3
   180007889:	cc                   	int3
   18000788a:	cc                   	int3
   18000788b:	cc                   	int3
   18000788c:	cc                   	int3
   18000788d:	cc                   	int3
   18000788e:	cc                   	int3
   18000788f:	cc                   	int3
   180007890:	41 56                	push   r14
   180007892:	56                   	push   rsi
   180007893:	57                   	push   rdi
   180007894:	53                   	push   rbx
   180007895:	48 83 ec 28          	sub    rsp,0x28
   180007899:	48 85 c9             	test   rcx,rcx
   18000789c:	0f 84 f7 00 00 00    	je     0x180007999
   1800078a2:	48 89 cf             	mov    rdi,rcx
   1800078a5:	48 8b 05 9c 37 00 00 	mov    rax,QWORD PTR [rip+0x379c]        # 0x18000b048
   1800078ac:	ba 98 d2 00 00       	mov    edx,0xd298
   1800078b1:	ff 50 60             	call   QWORD PTR [rax+0x60]
   1800078b4:	85 c0                	test   eax,eax
   1800078b6:	0f 84 dd 00 00 00    	je     0x180007999
   1800078bc:	48 8b b7 80 d2 00 00 	mov    rsi,QWORD PTR [rdi+0xd280]
   1800078c3:	48 8b 9f 88 d2 00 00 	mov    rbx,QWORD PTR [rdi+0xd288]
   1800078ca:	48 8b 8f 90 d2 00 00 	mov    rcx,QWORD PTR [rdi+0xd290]
   1800078d1:	48 85 f6             	test   rsi,rsi
   1800078d4:	0f 94 c0             	sete   al
   1800078d7:	48 85 db             	test   rbx,rbx
   1800078da:	0f 94 c2             	sete   dl
   1800078dd:	08 c2                	or     dl,al
   1800078df:	48 85 c9             	test   rcx,rcx
   1800078e2:	0f 94 c0             	sete   al
   1800078e5:	48 39 f3             	cmp    rbx,rsi
   1800078e8:	41 0f 92 c0          	setb   r8b
   1800078ec:	41 08 c0             	or     r8b,al
   1800078ef:	41 08 d0             	or     r8b,dl
   1800078f2:	48 39 d9             	cmp    rcx,rbx
   1800078f5:	0f 92 c0             	setb   al
   1800078f8:	44 08 c0             	or     al,r8b
   1800078fb:	0f 85 98 00 00 00    	jne    0x180007999
   180007901:	48 29 f1             	sub    rcx,rsi
   180007904:	49 89 d8             	mov    r8,rbx
   180007907:	49 29 f0             	sub    r8,rsi
   18000790a:	41 0f 94 c1          	sete   r9b
   18000790e:	49 ba 83 2d d8 82 2d 	movabs r10,0x2d82d82d82d82d83
   180007915:	d8 82 2d 
   180007918:	4c 89 c0             	mov    rax,r8
   18000791b:	49 f7 e2             	mul    r10
   18000791e:	48 c1 ea 07          	shr    rdx,0x7
   180007922:	48 69 c2 d0 02 00 00 	imul   rax,rdx,0x2d0
   180007929:	4d 89 c3             	mov    r11,r8
   18000792c:	49 29 c3             	sub    r11,rax
   18000792f:	48 89 c8             	mov    rax,rcx
   180007932:	49 f7 e2             	mul    r10
   180007935:	48 c1 ea 07          	shr    rdx,0x7
   180007939:	48 69 c2 d0 02 00 00 	imul   rax,rdx,0x2d0
   180007940:	48 89 ca             	mov    rdx,rcx
   180007943:	48 29 c2             	sub    rdx,rax
   180007946:	4c 09 da             	or     rdx,r11
   180007949:	0f 95 c0             	setne  al
   18000794c:	49 81 f8 d0 02 2d 00 	cmp    r8,0x2d02d0
   180007953:	0f 93 c2             	setae  dl
   180007956:	48 81 f9 d0 02 5a 00 	cmp    rcx,0x5a02d0
   18000795d:	0f 93 c1             	setae  cl
   180007960:	08 d1                	or     cl,dl
   180007962:	44 08 c9             	or     cl,r9b
   180007965:	08 c1                	or     cl,al
   180007967:	75 30                	jne    0x180007999
   180007969:	48 8b 05 d8 36 00 00 	mov    rax,QWORD PTR [rip+0x36d8]        # 0x18000b048
   180007970:	48 89 f1             	mov    rcx,rsi
   180007973:	4c 89 c2             	mov    rdx,r8
   180007976:	ff 50 60             	call   QWORD PTR [rax+0x60]
   180007979:	85 c0                	test   eax,eax
   18000797b:	0f 94 c0             	sete   al
   18000797e:	48 39 de             	cmp    rsi,rbx
   180007981:	0f 93 c1             	setae  cl
   180007984:	0f b6 15 e5 3b 00 00 	movzx  edx,BYTE PTR [rip+0x3be5]        # 0x18000b570
   18000798b:	84 d2                	test   dl,dl
   18000798d:	41 0f 94 c0          	sete   r8b
   180007991:	41 08 c8             	or     r8b,cl
   180007994:	41 08 c0             	or     r8b,al
   180007997:	74 0c                	je     0x1800079a5
   180007999:	31 c0                	xor    eax,eax
   18000799b:	48 83 c4 28          	add    rsp,0x28
   18000799f:	5b                   	pop    rbx
   1800079a0:	5f                   	pop    rdi
   1800079a1:	5e                   	pop    rsi
   1800079a2:	41 5e                	pop    r14
   1800079a4:	c3                   	ret
   1800079a5:	31 c0                	xor    eax,eax
   1800079a7:	48 8d 3d c2 3b 00 00 	lea    rdi,[rip+0x3bc2]        # 0x18000b570
   1800079ae:	4c 8d 35 ac 08 00 00 	lea    r14,[rip+0x8ac]        # 0x180008261
   1800079b5:	41 89 d0             	mov    r8d,edx
   1800079b8:	eb 15                	jmp    0x1800079cf
   1800079ba:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   1800079c0:	45 31 c0             	xor    r8d,r8d
   1800079c3:	48 81 c6 d0 02 00 00 	add    rsi,0x2d0
   1800079ca:	48 39 de             	cmp    rsi,rbx
   1800079cd:	73 cc                	jae    0x18000799b
   1800079cf:	45 84 c0             	test   r8b,r8b
   1800079d2:	74 ec                	je     0x1800079c0
   1800079d4:	48 8b 0d 6d 36 00 00 	mov    rcx,QWORD PTR [rip+0x366d]        # 0x18000b048
   1800079db:	4c 8b 49 60          	mov    r9,QWORD PTR [rcx+0x60]
   1800079df:	4d 85 c9             	test   r9,r9
   1800079e2:	74 1d                	je     0x180007a01
   1800079e4:	ba d0 02 00 00       	mov    edx,0x2d0
   1800079e9:	48 89 f1             	mov    rcx,rsi
   1800079ec:	41 ff d1             	call   r9
   1800079ef:	89 c1                	mov    ecx,eax
   1800079f1:	31 c0                	xor    eax,eax
   1800079f3:	0f b6 15 76 3b 00 00 	movzx  edx,BYTE PTR [rip+0x3b76]        # 0x18000b570
   1800079fa:	41 89 d0             	mov    r8d,edx
   1800079fd:	85 c9                	test   ecx,ecx
   1800079ff:	74 c2                	je     0x1800079c3
   180007a01:	80 3e 72             	cmp    BYTE PTR [rsi],0x72
   180007a04:	75 bd                	jne    0x1800079c3
   180007a06:	41 b1 72             	mov    r9b,0x72
   180007a09:	b9 01 00 00 00       	mov    ecx,0x1
   180007a0e:	66 90                	xchg   ax,ax
   180007a10:	45 84 c9             	test   r9b,r9b
   180007a13:	74 14                	je     0x180007a29
   180007a15:	44 0f b6 0c 0e       	movzx  r9d,BYTE PTR [rsi+rcx*1]
   180007a1a:	4c 8d 51 01          	lea    r10,[rcx+0x1]
   180007a1e:	46 3a 0c 31          	cmp    r9b,BYTE PTR [rcx+r14*1]
   180007a22:	4c 89 d1             	mov    rcx,r10
   180007a25:	74 e9                	je     0x180007a10
   180007a27:	eb 9a                	jmp    0x1800079c3
   180007a29:	38 96 b4 00 00 00    	cmp    BYTE PTR [rsi+0xb4],dl
   180007a2f:	75 2a                	jne    0x180007a5b
   180007a31:	b9 b5 00 00 00       	mov    ecx,0xb5
   180007a36:	41 89 d0             	mov    r8d,edx
   180007a39:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   180007a40:	45 84 c0             	test   r8b,r8b
   180007a43:	74 1e                	je     0x180007a63
   180007a45:	44 0f b6 04 0e       	movzx  r8d,BYTE PTR [rsi+rcx*1]
   180007a4a:	4c 8d 49 01          	lea    r9,[rcx+0x1]
   180007a4e:	44 3a 84 39 4c ff ff 	cmp    r8b,BYTE PTR [rcx+rdi*1-0xb4]
   180007a55:	ff 
   180007a56:	4c 89 c9             	mov    rcx,r9
   180007a59:	74 e5                	je     0x180007a40
   180007a5b:	41 89 d0             	mov    r8d,edx
   180007a5e:	e9 60 ff ff ff       	jmp    0x1800079c3
   180007a63:	48 89 f0             	mov    rax,rsi
   180007a66:	e9 30 ff ff ff       	jmp    0x18000799b
   180007a6b:	cc                   	int3
   180007a6c:	cc                   	int3
   180007a6d:	cc                   	int3
   180007a6e:	cc                   	int3
   180007a6f:	cc                   	int3
   180007a70:	cc                   	int3
   180007a71:	cc                   	int3
   180007a72:	cc                   	int3
   180007a73:	cc                   	int3
   180007a74:	cc                   	int3
   180007a75:	cc                   	int3
   180007a76:	cc                   	int3
   180007a77:	cc                   	int3
   180007a78:	cc                   	int3
   180007a79:	cc                   	int3
   180007a7a:	cc                   	int3
   180007a7b:	cc                   	int3
   180007a7c:	cc                   	int3
   180007a7d:	cc                   	int3
   180007a7e:	cc                   	int3
   180007a7f:	cc                   	int3
   180007a80:	80 3d 31 38 00 00 00 	cmp    BYTE PTR [rip+0x3831],0x0        # 0x18000b2b8
   180007a87:	74 07                	je     0x180007a90
   180007a89:	c6 05 34 38 00 00 01 	mov    BYTE PTR [rip+0x3834],0x1        # 0x18000b2c4
   180007a90:	c6 05 a5 7f 00 00 00 	mov    BYTE PTR [rip+0x7fa5],0x0        # 0x18000fa3c
   180007a97:	e9 04 00 00 00       	jmp    0x180007aa0
   180007a9c:	cc                   	int3
   180007a9d:	cc                   	int3
   180007a9e:	cc                   	int3
   180007a9f:	cc                   	int3
   180007aa0:	c6 05 11 38 00 00 00 	mov    BYTE PTR [rip+0x3811],0x0        # 0x18000b2b8
   180007aa7:	c7 05 0f 38 00 00 00 	mov    DWORD PTR [rip+0x380f],0x0        # 0x18000b2c0
   180007aae:	00 00 00 
   180007ab1:	c7 05 a5 38 00 00 00 	mov    DWORD PTR [rip+0x38a5],0x0        # 0x18000b360
   180007ab8:	00 00 00 
   180007abb:	66 0f ef c0          	pxor   xmm0,xmm0
   180007abf:	66 0f 7f 05 39 38 00 	movdqa XMMWORD PTR [rip+0x3839],xmm0        # 0x18000b300
   180007ac6:	00 
   180007ac7:	66 0f 7f 05 41 38 00 	movdqa XMMWORD PTR [rip+0x3841],xmm0        # 0x18000b310
   180007ace:	00 
   180007acf:	66 0f 7f 05 49 38 00 	movdqa XMMWORD PTR [rip+0x3849],xmm0        # 0x18000b320
   180007ad6:	00 
   180007ad7:	66 0f 7f 05 51 38 00 	movdqa XMMWORD PTR [rip+0x3851],xmm0        # 0x18000b330
   180007ade:	00 
   180007adf:	66 0f 7f 05 59 38 00 	movdqa XMMWORD PTR [rip+0x3859],xmm0        # 0x18000b340
   180007ae6:	00 
   180007ae7:	66 0f 7f 05 61 38 00 	movdqa XMMWORD PTR [rip+0x3861],xmm0        # 0x18000b350
   180007aee:	00 
   180007aef:	c6 05 ee 7e 00 00 00 	mov    BYTE PTR [rip+0x7eee],0x0        # 0x18000f9e4
   180007af6:	c6 05 eb 7e 00 00 00 	mov    BYTE PTR [rip+0x7eeb],0x0        # 0x18000f9e8
   180007afd:	c6 05 e8 7e 00 00 00 	mov    BYTE PTR [rip+0x7ee8],0x0        # 0x18000f9ec
   180007b04:	c6 05 e5 7e 00 00 00 	mov    BYTE PTR [rip+0x7ee5],0x0        # 0x18000f9f0
   180007b0b:	c6 05 26 7f 00 00 00 	mov    BYTE PTR [rip+0x7f26],0x0        # 0x18000fa38
   180007b12:	c6 05 a3 37 00 00 00 	mov    BYTE PTR [rip+0x37a3],0x0        # 0x18000b2bc
   180007b19:	c3                   	ret
   180007b1a:	cc                   	int3
   180007b1b:	cc                   	int3
   180007b1c:	cc                   	int3
   180007b1d:	cc                   	int3
   180007b1e:	cc                   	int3
   180007b1f:	cc                   	int3
   180007b20:	48 83 ec 28          	sub    rsp,0x28
   180007b24:	e8 77 ff ff ff       	call   0x180007aa0
   180007b29:	80 3d 94 37 00 00 00 	cmp    BYTE PTR [rip+0x3794],0x0        # 0x18000b2c4
   180007b30:	74 10                	je     0x180007b42
   180007b32:	e8 a9 dd ff ff       	call   0x1800058e0
   180007b37:	85 c0                	test   eax,eax
   180007b39:	74 07                	je     0x180007b42
   180007b3b:	c6 05 82 37 00 00 00 	mov    BYTE PTR [rip+0x3782],0x0        # 0x18000b2c4
   180007b42:	48 83 c4 28          	add    rsp,0x28
   180007b46:	48 8b 05 fb 34 00 00 	mov    rax,QWORD PTR [rip+0x34fb]        # 0x18000b048
   180007b4d:	c3                   	ret
   180007b4e:	cc                   	int3
   180007b4f:	cc                   	int3
   180007b50:	cc                   	int3
   180007b51:	cc                   	int3
   180007b52:	cc                   	int3
   180007b53:	cc                   	int3
   180007b54:	cc                   	int3
   180007b55:	cc                   	int3
   180007b56:	cc                   	int3
   180007b57:	cc                   	int3
   180007b58:	cc                   	int3
   180007b59:	cc                   	int3
   180007b5a:	cc                   	int3
   180007b5b:	cc                   	int3
   180007b5c:	cc                   	int3
   180007b5d:	cc                   	int3
   180007b5e:	cc                   	int3
   180007b5f:	cc                   	int3
   180007b60:	51                   	push   rcx
   180007b61:	52                   	push   rdx
   180007b62:	41 50                	push   r8
   180007b64:	41 51                	push   r9
   180007b66:	41 52                	push   r10
   180007b68:	41 53                	push   r11
   180007b6a:	48 81 ec 88 00 00 00 	sub    rsp,0x88
   180007b71:	0f 11 44 24 20       	movups XMMWORD PTR [rsp+0x20],xmm0
   180007b76:	0f 11 4c 24 30       	movups XMMWORD PTR [rsp+0x30],xmm1
   180007b7b:	0f 11 54 24 40       	movups XMMWORD PTR [rsp+0x40],xmm2
   180007b80:	0f 11 5c 24 50       	movups XMMWORD PTR [rsp+0x50],xmm3
   180007b85:	0f 11 64 24 60       	movups XMMWORD PTR [rsp+0x60],xmm4
   180007b8a:	0f 11 6c 24 70       	movups XMMWORD PTR [rsp+0x70],xmm5
   180007b8f:	80 3d 22 37 00 00 00 	cmp    BYTE PTR [rip+0x3722],0x0        # 0x18000b2b8
   180007b96:	75 12                	jne    0x180007baa
   180007b98:	e8 43 dd ff ff       	call   0x1800058e0
   180007b9d:	85 c0                	test   eax,eax
   180007b9f:	74 0e                	je     0x180007baf
   180007ba1:	c6 05 1c 37 00 00 00 	mov    BYTE PTR [rip+0x371c],0x0        # 0x18000b2c4
   180007ba8:	eb 05                	jmp    0x180007baf
   180007baa:	b8 01 00 00 00       	mov    eax,0x1
   180007baf:	0f 10 44 24 20       	movups xmm0,XMMWORD PTR [rsp+0x20]
   180007bb4:	0f 10 4c 24 30       	movups xmm1,XMMWORD PTR [rsp+0x30]
   180007bb9:	0f 10 54 24 40       	movups xmm2,XMMWORD PTR [rsp+0x40]
   180007bbe:	0f 10 5c 24 50       	movups xmm3,XMMWORD PTR [rsp+0x50]
   180007bc3:	0f 10 64 24 60       	movups xmm4,XMMWORD PTR [rsp+0x60]
   180007bc8:	0f 10 6c 24 70       	movups xmm5,XMMWORD PTR [rsp+0x70]
   180007bcd:	48 81 c4 88 00 00 00 	add    rsp,0x88
   180007bd4:	41 5b                	pop    r11
   180007bd6:	41 5a                	pop    r10
   180007bd8:	41 59                	pop    r9
   180007bda:	41 58                	pop    r8
   180007bdc:	5a                   	pop    rdx
   180007bdd:	59                   	pop    rcx
   180007bde:	c3                   	ret
   180007bdf:	cc                   	int3
   180007be0:	cc                   	int3
   180007be1:	cc                   	int3
   180007be2:	cc                   	int3
   180007be3:	cc                   	int3
   180007be4:	cc                   	int3
   180007be5:	cc                   	int3
   180007be6:	cc                   	int3
   180007be7:	cc                   	int3
   180007be8:	cc                   	int3
   180007be9:	cc                   	int3
   180007bea:	cc                   	int3
   180007beb:	cc                   	int3
   180007bec:	cc                   	int3
   180007bed:	cc                   	int3
   180007bee:	cc                   	int3
   180007bef:	cc                   	int3
   180007bf0:	cc                   	int3
   180007bf1:	cc                   	int3
   180007bf2:	cc                   	int3
   180007bf3:	cc                   	int3
   180007bf4:	cc                   	int3
   180007bf5:	cc                   	int3
   180007bf6:	cc                   	int3
   180007bf7:	cc                   	int3
   180007bf8:	cc                   	int3
   180007bf9:	cc                   	int3
   180007bfa:	cc                   	int3
   180007bfb:	cc                   	int3
   180007bfc:	cc                   	int3
   180007bfd:	cc                   	int3
   180007bfe:	cc                   	int3
   180007bff:	cc                   	int3

Disassembly of section .utext:

0000000180012000 <.utext>:
   180012000:	b8 03 00 00 00       	mov    eax,0x3
   180012005:	c3                   	ret
   180012006:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   18001200d:	00 00 00 
   180012010:	56                   	push   rsi
   180012011:	57                   	push   rdi
   180012012:	48 83 ec 28          	sub    rsp,0x28
   180012016:	48 89 ce             	mov    rsi,rcx
   180012019:	48 89 0d e0 1f 00 00 	mov    QWORD PTR [rip+0x1fe0],rcx        # 0x180014000
   180012020:	48 85 c9             	test   rcx,rcx
   180012023:	74 06                	je     0x18001202b
   180012025:	48 8b 46 10          	mov    rax,QWORD PTR [rsi+0x10]
   180012029:	eb 02                	jmp    0x18001202d
   18001202b:	31 c0                	xor    eax,eax
   18001202d:	48 89 05 d4 1f 00 00 	mov    QWORD PTR [rip+0x1fd4],rax        # 0x180014008
   180012034:	48 85 d2             	test   rdx,rdx
   180012037:	74 15                	je     0x18001204e
   180012039:	48 8d 05 3e 11 00 00 	lea    rax,[rip+0x113e]        # 0x18001317e
   180012040:	48 89 02             	mov    QWORD PTR [rdx],rax
   180012043:	48 8d 05 54 12 00 00 	lea    rax,[rip+0x1254]        # 0x18001329e
   18001204a:	48 89 42 08          	mov    QWORD PTR [rdx+0x8],rax
   18001204e:	bf 01 00 00 00       	mov    edi,0x1
   180012053:	48 85 f6             	test   rsi,rsi
   180012056:	74 25                	je     0x18001207d
   180012058:	48 8b 46 38          	mov    rax,QWORD PTR [rsi+0x38]
   18001205c:	48 85 c0             	test   rax,rax
   18001205f:	74 09                	je     0x18001206a
   180012061:	48 8d 0d 9c 10 00 00 	lea    rcx,[rip+0x109c]        # 0x180013104
   180012068:	ff d0                	call   rax
   18001206a:	83 3e 03             	cmp    DWORD PTR [rsi],0x3
   18001206d:	75 0e                	jne    0x18001207d
   18001206f:	31 ff                	xor    edi,edi
   180012071:	48 83 3d 8f 1f 00 00 	cmp    QWORD PTR [rip+0x1f8f],0x0        # 0x180014008
   180012078:	00 
   180012079:	40 0f 94 c7          	sete   dil
   18001207d:	89 f8                	mov    eax,edi
   18001207f:	48 83 c4 28          	add    rsp,0x28
   180012083:	5f                   	pop    rdi
   180012084:	5e                   	pop    rsi
   180012085:	c3                   	ret
   180012086:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   18001208d:	00 00 00 
   180012090:	48 83 ec 38          	sub    rsp,0x38
   180012094:	48 8b 15 65 1f 00 00 	mov    rdx,QWORD PTR [rip+0x1f65]        # 0x180014000
   18001209b:	48 85 d2             	test   rdx,rdx
   18001209e:	0f 95 c0             	setne  al
   1800120a1:	48 8b 0d 60 1f 00 00 	mov    rcx,QWORD PTR [rip+0x1f60]        # 0x180014008
   1800120a8:	48 85 c9             	test   rcx,rcx
   1800120ab:	41 0f 95 c0          	setne  r8b
   1800120af:	41 20 c0             	and    r8b,al
   1800120b2:	b8 01 00 00 00       	mov    eax,0x1
   1800120b7:	41 80 f8 01          	cmp    r8b,0x1
   1800120bb:	0f 85 9a 00 00 00    	jne    0x18001215b
   1800120c1:	4c 8b 52 50          	mov    r10,QWORD PTR [rdx+0x50]
   1800120c5:	4d 85 d2             	test   r10,r10
   1800120c8:	0f 84 8d 00 00 00    	je     0x18001215b
   1800120ce:	48 81 c1 70 a9 4f 00 	add    rcx,0x4fa970
   1800120d5:	48 c7 44 24 30 00 00 	mov    QWORD PTR [rsp+0x30],0x0
   1800120dc:	00 00 
   1800120de:	48 8d 05 2d 0f 00 00 	lea    rax,[rip+0xf2d]        # 0x180013012
   1800120e5:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
   1800120ea:	48 c7 44 24 20 12 00 	mov    QWORD PTR [rsp+0x20],0x12
   1800120f1:	00 00 
   1800120f3:	48 8d 15 66 00 00 00 	lea    rdx,[rip+0x66]        # 0x180012160
   1800120fa:	4c 8d 0d ff 0e 00 00 	lea    r9,[rip+0xeff]        # 0x180013000
   180012101:	4c 8d 44 24 30       	lea    r8,[rsp+0x30]
   180012106:	41 ff d2             	call   r10
   180012109:	85 c0                	test   eax,eax
   18001210b:	74 2b                	je     0x180012138
   18001210d:	48 8b 44 24 30       	mov    rax,QWORD PTR [rsp+0x30]
   180012112:	48 89 05 f7 1e 00 00 	mov    QWORD PTR [rip+0x1ef7],rax        # 0x180014010
   180012119:	48 8b 05 e0 1e 00 00 	mov    rax,QWORD PTR [rip+0x1ee0]        # 0x180014000
   180012120:	48 8b 50 38          	mov    rdx,QWORD PTR [rax+0x38]
   180012124:	31 c0                	xor    eax,eax
   180012126:	48 85 d2             	test   rdx,rdx
   180012129:	74 30                	je     0x18001215b
   18001212b:	48 8d 0d ea 10 00 00 	lea    rcx,[rip+0x10ea]        # 0x18001321c
   180012132:	ff d2                	call   rdx
   180012134:	31 c0                	xor    eax,eax
   180012136:	eb 23                	jmp    0x18001215b
   180012138:	48 8b 05 c1 1e 00 00 	mov    rax,QWORD PTR [rip+0x1ec1]        # 0x180014000
   18001213f:	48 8b 50 38          	mov    rdx,QWORD PTR [rax+0x38]
   180012143:	b8 01 00 00 00       	mov    eax,0x1
   180012148:	48 85 d2             	test   rdx,rdx
   18001214b:	74 0e                	je     0x18001215b
   18001214d:	48 8d 0d 42 10 00 00 	lea    rcx,[rip+0x1042]        # 0x180013196
   180012154:	ff d2                	call   rdx
   180012156:	b8 01 00 00 00       	mov    eax,0x1
   18001215b:	48 83 c4 38          	add    rsp,0x38
   18001215f:	c3                   	ret
   180012160:	41 57                	push   r15
   180012162:	41 56                	push   r14
   180012164:	56                   	push   rsi
   180012165:	57                   	push   rdi
   180012166:	55                   	push   rbp
   180012167:	53                   	push   rbx
   180012168:	48 83 ec 38          	sub    rsp,0x38
   18001216c:	48 8b 05 9d 1e 00 00 	mov    rax,QWORD PTR [rip+0x1e9d]        # 0x180014010
   180012173:	48 85 c0             	test   rax,rax
   180012176:	0f 84 fc 00 00 00    	je     0x180012278
   18001217c:	48 89 d6             	mov    rsi,rdx
   18001217f:	48 89 cf             	mov    rdi,rcx
   180012182:	48 8b 9c 24 98 00 00 	mov    rbx,QWORD PTR [rsp+0x98]
   180012189:	00 
   18001218a:	4c 8b b4 24 90 00 00 	mov    r14,QWORD PTR [rsp+0x90]
   180012191:	00 
   180012192:	48 89 5c 24 28       	mov    QWORD PTR [rsp+0x28],rbx
   180012197:	4c 89 74 24 20       	mov    QWORD PTR [rsp+0x20],r14
   18001219c:	45 89 c7             	mov    r15d,r8d
   18001219f:	44 89 cd             	mov    ebp,r9d
   1800121a2:	ff d0                	call   rax
   1800121a4:	84 c0                	test   al,al
   1800121a6:	0f 85 ce 00 00 00    	jne    0x18001227a
   1800121ac:	48 85 ff             	test   rdi,rdi
   1800121af:	0f 94 c1             	sete   cl
   1800121b2:	48 85 f6             	test   rsi,rsi
   1800121b5:	0f 94 c2             	sete   dl
   1800121b8:	08 ca                	or     dl,cl
   1800121ba:	0f 85 ba 00 00 00    	jne    0x18001227a
   1800121c0:	83 bf 58 02 00 00 01 	cmp    DWORD PTR [rdi+0x258],0x1
   1800121c7:	0f 85 ad 00 00 00    	jne    0x18001227a
   1800121cd:	83 be 20 01 00 00 03 	cmp    DWORD PTR [rsi+0x120],0x3
   1800121d4:	0f 85 a0 00 00 00    	jne    0x18001227a
   1800121da:	45 89 f8             	mov    r8d,r15d
   1800121dd:	45 89 fb             	mov    r11d,r15d
   1800121e0:	41 83 eb 01          	sub    r11d,0x1
   1800121e4:	0f 92 c2             	setb   dl
   1800121e7:	41 89 e9             	mov    r9d,ebp
   1800121ea:	83 fd 01             	cmp    ebp,0x1
   1800121ed:	41 0f 94 c2          	sete   r10b
   1800121f1:	89 e9                	mov    ecx,ebp
   1800121f3:	44 09 f9             	or     ecx,r15d
   1800121f6:	74 0b                	je     0x180012203
   1800121f8:	41 83 fb 02          	cmp    r11d,0x2
   1800121fc:	72 05                	jb     0x180012203
   1800121fe:	44 20 d2             	and    dl,r10b
   180012201:	74 77                	je     0x18001227a
   180012203:	c7 86 20 01 00 00 00 	mov    DWORD PTR [rsi+0x120],0x0
   18001220a:	00 00 00 
   18001220d:	48 8b 05 fc 1d 00 00 	mov    rax,QWORD PTR [rip+0x1dfc]        # 0x180014010
   180012214:	85 c9                	test   ecx,ecx
   180012216:	74 6f                	je     0x180012287
   180012218:	48 89 5c 24 28       	mov    QWORD PTR [rsp+0x28],rbx
   18001221d:	4c 89 74 24 20       	mov    QWORD PTR [rsp+0x20],r14
   180012222:	48 89 f9             	mov    rcx,rdi
   180012225:	48 89 f2             	mov    rdx,rsi
   180012228:	ff d0                	call   rax
   18001222a:	84 c0                	test   al,al
   18001222c:	0f 94 c1             	sete   cl
   18001222f:	c7 86 20 01 00 00 03 	mov    DWORD PTR [rsi+0x120],0x3
   180012236:	00 00 00 
   180012239:	48 8b 15 c0 1d 00 00 	mov    rdx,QWORD PTR [rip+0x1dc0]        # 0x180014000
   180012240:	48 85 d2             	test   rdx,rdx
   180012243:	41 0f 94 c0          	sete   r8b
   180012247:	44 0a 05 ca 1d 00 00 	or     r8b,BYTE PTR [rip+0x1dca]        # 0x180014018
   18001224e:	41 08 c8             	or     r8b,cl
   180012251:	41 f6 c0 01          	test   r8b,0x1
   180012255:	75 23                	jne    0x18001227a
   180012257:	48 8b 52 38          	mov    rdx,QWORD PTR [rdx+0x38]
   18001225b:	48 85 d2             	test   rdx,rdx
   18001225e:	74 1a                	je     0x18001227a
   180012260:	c6 05 b1 1d 00 00 01 	mov    BYTE PTR [rip+0x1db1],0x1        # 0x180014018
   180012267:	48 8d 0d ca 0d 00 00 	lea    rcx,[rip+0xdca]        # 0x180013038
   18001226e:	48 89 c6             	mov    rsi,rax
   180012271:	ff d2                	call   rdx
   180012273:	48 89 f0             	mov    rax,rsi
   180012276:	eb 02                	jmp    0x18001227a
   180012278:	31 c0                	xor    eax,eax
   18001227a:	48 83 c4 38          	add    rsp,0x38
   18001227e:	5b                   	pop    rbx
   18001227f:	5d                   	pop    rbp
   180012280:	5f                   	pop    rdi
   180012281:	5e                   	pop    rsi
   180012282:	41 5e                	pop    r14
   180012284:	41 5f                	pop    r15
   180012286:	c3                   	ret
   180012287:	0f 57 c0             	xorps  xmm0,xmm0
   18001228a:	0f 11 44 24 20       	movups XMMWORD PTR [rsp+0x20],xmm0
   18001228f:	48 89 f9             	mov    rcx,rdi
   180012292:	48 89 f2             	mov    rdx,rsi
   180012295:	41 b8 01 00 00 00    	mov    r8d,0x1
   18001229b:	45 31 c9             	xor    r9d,r9d
   18001229e:	ff d0                	call   rax
   1800122a0:	84 c0                	test   al,al
   1800122a2:	74 1e                	je     0x1800122c2
   1800122a4:	4d 85 f6             	test   r14,r14
   1800122a7:	74 07                	je     0x1800122b0
   1800122a9:	41 c7 06 00 00 00 00 	mov    DWORD PTR [r14],0x0
   1800122b0:	48 85 db             	test   rbx,rbx
   1800122b3:	74 19                	je     0x1800122ce
   1800122b5:	c7 03 00 00 00 00    	mov    DWORD PTR [rbx],0x0
   1800122bb:	31 c9                	xor    ecx,ecx
   1800122bd:	e9 6d ff ff ff       	jmp    0x18001222f
   1800122c2:	c7 86 20 01 00 00 03 	mov    DWORD PTR [rsi+0x120],0x3
   1800122c9:	00 00 00 
   1800122cc:	eb ac                	jmp    0x18001227a
   1800122ce:	31 c9                	xor    ecx,ecx
   1800122d0:	e9 5a ff ff ff       	jmp    0x18001222f
   1800122d5:	cc                   	int3
   1800122d6:	cc                   	int3
   1800122d7:	cc                   	int3
   1800122d8:	cc                   	int3
   1800122d9:	cc                   	int3
   1800122da:	cc                   	int3
   1800122db:	cc                   	int3
   1800122dc:	cc                   	int3
   1800122dd:	cc                   	int3
   1800122de:	cc                   	int3
   1800122df:	cc                   	int3
   1800122e0:	cc                   	int3
   1800122e1:	cc                   	int3
   1800122e2:	cc                   	int3
   1800122e3:	cc                   	int3
   1800122e4:	cc                   	int3
   1800122e5:	cc                   	int3
   1800122e6:	cc                   	int3
   1800122e7:	cc                   	int3
   1800122e8:	cc                   	int3
   1800122e9:	cc                   	int3
   1800122ea:	cc                   	int3
   1800122eb:	cc                   	int3
   1800122ec:	cc                   	int3
   1800122ed:	cc                   	int3
   1800122ee:	cc                   	int3
   1800122ef:	cc                   	int3
   1800122f0:	cc                   	int3
   1800122f1:	cc                   	int3
   1800122f2:	cc                   	int3
   1800122f3:	cc                   	int3
   1800122f4:	cc                   	int3
   1800122f5:	cc                   	int3
   1800122f6:	cc                   	int3
   1800122f7:	cc                   	int3
   1800122f8:	cc                   	int3
   1800122f9:	cc                   	int3
   1800122fa:	cc                   	int3
   1800122fb:	cc                   	int3
   1800122fc:	cc                   	int3
   1800122fd:	cc                   	int3
   1800122fe:	cc                   	int3
   1800122ff:	cc                   	int3
   180012300:	48 8b 05 41 8d ff ff 	mov    rax,QWORD PTR [rip+0xffffffffffff8d41]        # 0x18000b048
   180012307:	48 89 05 f2 1c 00 00 	mov    QWORD PTR [rip+0x1cf2],rax        # 0x180014000
   18001230e:	48 8b 0d 3b 8d ff ff 	mov    rcx,QWORD PTR [rip+0xffffffffffff8d3b]        # 0x18000b050
   180012315:	48 89 0d ec 1c 00 00 	mov    QWORD PTR [rip+0x1cec],rcx        # 0x180014008
   18001231c:	48 83 3d ec 1c 00 00 	cmp    QWORD PTR [rip+0x1cec],0x0        # 0x180014010
   180012323:	00 
   180012324:	75 05                	jne    0x18001232b
   180012326:	e8 65 fd ff ff       	call   0x180012090
   18001232b:	48 8b 05 16 8d ff ff 	mov    rax,QWORD PTR [rip+0xffffffffffff8d16]        # 0x18000b048
   180012332:	48 85 c0             	test   rax,rax
   180012335:	0f 84 ef f6 fe ff    	je     0x180001a2a
   18001233b:	e9 a7 f2 fe ff       	jmp    0x1800015e7
   180012340:	cc                   	int3
   180012341:	cc                   	int3
   180012342:	cc                   	int3
   180012343:	cc                   	int3
   180012344:	cc                   	int3
   180012345:	cc                   	int3
   180012346:	cc                   	int3
   180012347:	cc                   	int3
   180012348:	cc                   	int3
   180012349:	cc                   	int3
   18001234a:	cc                   	int3
   18001234b:	cc                   	int3
   18001234c:	cc                   	int3
   18001234d:	cc                   	int3
   18001234e:	cc                   	int3
   18001234f:	cc                   	int3
   180012350:	cc                   	int3
   180012351:	cc                   	int3
   180012352:	cc                   	int3
   180012353:	cc                   	int3
   180012354:	cc                   	int3
   180012355:	cc                   	int3
   180012356:	cc                   	int3
   180012357:	cc                   	int3
   180012358:	cc                   	int3
   180012359:	cc                   	int3
   18001235a:	cc                   	int3
   18001235b:	cc                   	int3
   18001235c:	cc                   	int3
   18001235d:	cc                   	int3
   18001235e:	cc                   	int3
   18001235f:	cc                   	int3
   180012360:	cc                   	int3
   180012361:	cc                   	int3
   180012362:	cc                   	int3
   180012363:	cc                   	int3
   180012364:	cc                   	int3
   180012365:	cc                   	int3
   180012366:	cc                   	int3
   180012367:	cc                   	int3
   180012368:	cc                   	int3
   180012369:	cc                   	int3
   18001236a:	cc                   	int3
   18001236b:	cc                   	int3
   18001236c:	cc                   	int3
   18001236d:	cc                   	int3
   18001236e:	cc                   	int3
   18001236f:	cc                   	int3
   180012370:	cc                   	int3
   180012371:	cc                   	int3
   180012372:	cc                   	int3
   180012373:	cc                   	int3
   180012374:	cc                   	int3
   180012375:	cc                   	int3
   180012376:	cc                   	int3
   180012377:	cc                   	int3
   180012378:	cc                   	int3
   180012379:	cc                   	int3
   18001237a:	cc                   	int3
   18001237b:	cc                   	int3
   18001237c:	cc                   	int3
   18001237d:	cc                   	int3
   18001237e:	cc                   	int3
   18001237f:	cc                   	int3
   180012380:	cc                   	int3
   180012381:	cc                   	int3
   180012382:	cc                   	int3
   180012383:	cc                   	int3
   180012384:	cc                   	int3
   180012385:	cc                   	int3
   180012386:	cc                   	int3
   180012387:	cc                   	int3
   180012388:	cc                   	int3
   180012389:	cc                   	int3
   18001238a:	cc                   	int3
   18001238b:	cc                   	int3
   18001238c:	cc                   	int3
   18001238d:	cc                   	int3
   18001238e:	cc                   	int3
   18001238f:	cc                   	int3
   180012390:	cc                   	int3
   180012391:	cc                   	int3
   180012392:	cc                   	int3
   180012393:	cc                   	int3
   180012394:	cc                   	int3
   180012395:	cc                   	int3
   180012396:	cc                   	int3
   180012397:	cc                   	int3
   180012398:	cc                   	int3
   180012399:	cc                   	int3
   18001239a:	cc                   	int3
   18001239b:	cc                   	int3
   18001239c:	cc                   	int3
   18001239d:	cc                   	int3
   18001239e:	cc                   	int3
   18001239f:	cc                   	int3
   1800123a0:	cc                   	int3
   1800123a1:	cc                   	int3
   1800123a2:	cc                   	int3
   1800123a3:	cc                   	int3
   1800123a4:	cc                   	int3
   1800123a5:	cc                   	int3
   1800123a6:	cc                   	int3
   1800123a7:	cc                   	int3
   1800123a8:	cc                   	int3
   1800123a9:	cc                   	int3
   1800123aa:	cc                   	int3
   1800123ab:	cc                   	int3
   1800123ac:	cc                   	int3
   1800123ad:	cc                   	int3
   1800123ae:	cc                   	int3
   1800123af:	cc                   	int3
   1800123b0:	cc                   	int3
   1800123b1:	cc                   	int3
   1800123b2:	cc                   	int3
   1800123b3:	cc                   	int3
   1800123b4:	cc                   	int3
   1800123b5:	cc                   	int3
   1800123b6:	cc                   	int3
   1800123b7:	cc                   	int3
   1800123b8:	cc                   	int3
   1800123b9:	cc                   	int3
   1800123ba:	cc                   	int3
   1800123bb:	cc                   	int3
   1800123bc:	cc                   	int3
   1800123bd:	cc                   	int3
   1800123be:	cc                   	int3
   1800123bf:	cc                   	int3
   1800123c0:	cc                   	int3
   1800123c1:	cc                   	int3
   1800123c2:	cc                   	int3
   1800123c3:	cc                   	int3
   1800123c4:	cc                   	int3
   1800123c5:	cc                   	int3
   1800123c6:	cc                   	int3
   1800123c7:	cc                   	int3
   1800123c8:	cc                   	int3
   1800123c9:	cc                   	int3
   1800123ca:	cc                   	int3
   1800123cb:	cc                   	int3
   1800123cc:	cc                   	int3
   1800123cd:	cc                   	int3
   1800123ce:	cc                   	int3
   1800123cf:	cc                   	int3
   1800123d0:	cc                   	int3
   1800123d1:	cc                   	int3
   1800123d2:	cc                   	int3
   1800123d3:	cc                   	int3
   1800123d4:	cc                   	int3
   1800123d5:	cc                   	int3
   1800123d6:	cc                   	int3
   1800123d7:	cc                   	int3
   1800123d8:	cc                   	int3
   1800123d9:	cc                   	int3
   1800123da:	cc                   	int3
   1800123db:	cc                   	int3
   1800123dc:	cc                   	int3
   1800123dd:	cc                   	int3
   1800123de:	cc                   	int3
   1800123df:	cc                   	int3
   1800123e0:	cc                   	int3
   1800123e1:	cc                   	int3
   1800123e2:	cc                   	int3
   1800123e3:	cc                   	int3
   1800123e4:	cc                   	int3
   1800123e5:	cc                   	int3
   1800123e6:	cc                   	int3
   1800123e7:	cc                   	int3
   1800123e8:	cc                   	int3
   1800123e9:	cc                   	int3
   1800123ea:	cc                   	int3
   1800123eb:	cc                   	int3
   1800123ec:	cc                   	int3
   1800123ed:	cc                   	int3
   1800123ee:	cc                   	int3
   1800123ef:	cc                   	int3
   1800123f0:	cc                   	int3
   1800123f1:	cc                   	int3
   1800123f2:	cc                   	int3
   1800123f3:	cc                   	int3
   1800123f4:	cc                   	int3
   1800123f5:	cc                   	int3
   1800123f6:	cc                   	int3
   1800123f7:	cc                   	int3
   1800123f8:	cc                   	int3
   1800123f9:	cc                   	int3
   1800123fa:	cc                   	int3
   1800123fb:	cc                   	int3
   1800123fc:	cc                   	int3
   1800123fd:	cc                   	int3
   1800123fe:	cc                   	int3
   1800123ff:	cc                   	int3
