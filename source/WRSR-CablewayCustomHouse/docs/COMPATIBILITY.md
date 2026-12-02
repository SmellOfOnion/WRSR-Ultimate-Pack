# Compatibility

## Supported runtime

- Workers & Resources: Soviet Republic: **1.1.1.13**
- Architecture: **Windows x86-64**
- TesmioLoader plugin API: **4** (minimum accepted API: 3)
- Workshop item: **3780813529**

The plugin deliberately targets one verified executable layout. It checks the
complete transfer-call signature before installing anything. A future WRSR
update requires a fresh native-layout verification and a new DLL release.

Published v1.0.0 DLL SHA-256:

`d5e32e2216e46fc11b987035e93cd5571cdfadd478d2cecf1afca3dac8d54eae`

## Mod interaction

Only two direct calls inside the cableway updater are redirected. Plugins that
rewrite the same call sites or replace the central transfer routine may be
incompatible. Ordinary buildings and non-cableway vehicles do not enter this
plugin's transaction engine.

## Save behavior

The buildings remain ordinary Workshop building assets in a save. The DLL is
required for cableway customs transactions. Role and visit caches are process
state and are reconstructed naturally from the first arrivals after a load.

Back up important saves before using any native-code WRSR plugin after a game
update.
