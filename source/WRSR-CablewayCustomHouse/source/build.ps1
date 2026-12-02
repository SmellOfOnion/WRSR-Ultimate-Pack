param(
    [string]$LlvmMingw = $env:LLVM_MINGW
)

$ErrorActionPreference = 'Stop'
$SourceRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$ToolBin = if ($LlvmMingw) {
    if (Test-Path (Join-Path $LlvmMingw 'bin')) { Join-Path $LlvmMingw 'bin' }
    else { $LlvmMingw }
} else { '' }

function Tool([string]$Name) {
    if ($ToolBin) { return Join-Path $ToolBin ($Name + '.exe') }
    return $Name
}

$Compiler = Tool 'x86_64-w64-mingw32-clang++'
$Windres = Tool 'x86_64-w64-mingw32-windres'
$Stripper = Tool 'x86_64-w64-mingw32-strip'
$Build = Join-Path $SourceRoot 'build'
$Plugins = Join-Path $Build 'plugins'
New-Item -ItemType Directory -Force $Plugins | Out-Null

& $Windres (Join-Path $SourceRoot 'src\CablewayCustomsHouse.rc') -O coff `
    -o (Join-Path $Build 'CablewayCustomsHouse.res')

& $Compiler -std=c++17 -O2 -DNDEBUG -Wall -Wextra -Werror `
    -shared -static -static-libgcc -static-libstdc++ `
    -Wl,--dynamicbase,--high-entropy-va,--nxcompat,--enable-reloc-section `
    -Wl,--no-insert-timestamp `
    -o (Join-Path $Plugins 'CablewayCustomsHouse.dll') `
    (Join-Path $SourceRoot 'src\CablewayCustomsHouse.cpp') `
    (Join-Path $Build 'CablewayCustomsHouse.res') `
    (Join-Path $SourceRoot 'src\CablewayCustomsHouse.def')

& $Stripper --strip-unneeded (Join-Path $Plugins 'CablewayCustomsHouse.dll')
python (Join-Path $SourceRoot 'tools\finalize_pe.py') `
    (Join-Path $Plugins 'CablewayCustomsHouse.dll')
python (Join-Path $SourceRoot 'tools\verify_pe.py') `
    (Join-Path $Plugins 'CablewayCustomsHouse.dll')
Copy-Item (Join-Path $SourceRoot '..\mod\plugins\CablewayCustomsHouse.ini') $Plugins -Force

Write-Host "Built $(Join-Path $Plugins 'CablewayCustomsHouse.dll')"
