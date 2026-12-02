import re,sys,pathlib
here=pathlib.Path(__file__).parent
src=(here/'UltimatePack.cpp').read_text()
files=re.findall(r'\{"[A-Za-z]+",\s*"([^"]+\.dll)"\}',src)
out=[]
for i,f in enumerate(files):
    out.append('%d RCDATA "%s"'%(100+i,(here/'Input'/f).as_posix()))
out.append('''1 VERSIONINFO
FILEVERSION 1,1,2,0
PRODUCTVERSION 1,1,2,0
BEGIN
 BLOCK "StringFileInfo"
 BEGIN
  BLOCK "040904B0"
  BEGIN
   VALUE "CompanyName", "Ultimate Universe (port for 1.2.0.9)"
   VALUE "FileDescription", "Ultimate Pack - all Ultimate-Universe plugins in one DLL"
   VALUE "FileVersion", "1.1.2.0"
   VALUE "InternalName", "UltimatePack"
   VALUE "OriginalFilename", "UltimatePack.dll"
   VALUE "ProductName", "Ultimate Pack"
   VALUE "ProductVersion", "1.1.2.0"
   VALUE "LegalCopyright", "GPL-3.0"
  END
 END
 BLOCK "VarFileInfo"
 BEGIN
  VALUE "Translation", 0x409, 1200
 END
END''')
(pathlib.Path(sys.argv[1])).write_text('\n'.join(out)+'\n')
print(len(files),'plugins')
