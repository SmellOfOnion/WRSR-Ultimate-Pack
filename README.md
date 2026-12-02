# WRSR Ultimate Pack (Source Code — WRSR 1.2.0.9)

Open-source (**GPL-3.0**) port of **Republic Mod Loader (RML 1.2.0)** and the **Ultimate-Universe** plugins for *Workers & Resources: Soviet Republic* build **1.2.0.9** (`SOVIET64.exe` SHA-256 `3eb4649c...6d28`), plus `RailManualLaying`.

- **Steam Workshop item:** https://steamcommunity.com/sharedfiles/filedetails/?id=3838038411
- **Original author repositories (Ultimate-Universe):** https://github.com/Ultimate-Universe?tab=repositories
- **Original Republic Mod Loader (Steam Workshop):** https://steamcommunity.com/sharedfiles/filedetails/?id=3787969749

## Repository Contents
- `source/WRSR-RepublicModLoader/` — Republic Mod Loader 1.2.0 launcher (Go) and runtime (C++), including bundled-buildings sync (`bundled_buildings_windows.go`) and Plugin Options UI (`plugin_options_windows.go`).
- `source/WRSR-UltimatePack/` — single-DLL plugin wrapper (`UltimatePack.cpp`) hosting the 16 plugins under one `UltimatePack.ini`.
- `source/WRSR-*/` — full sources of all ported plugins (original work by Ultimate-Universe + `WRSR-RailManualLaying`).
- `source/port1209/` — analysis and porting scripts used to re-derive hook addresses and structure offsets for game build `1.2.0.9`.
- `config/` — default `UltimatePack.ini` and `UltimatePack.rml.json`.
- `LICENSE`, `CREDITS.md`, `CHANGES.md`, `RML_CHANGELOG.md` — full license, attribution, and changelog.

*(Compiled `.exe` and `.dll` binaries are intentionally excluded from this source repository; the four binary-patched plugins' porting scripts are in `source/port1209/` and rely on original upstream baselines from Ultimate-Universe.)*

## Security & Binary Verification (Pack v1.1.2 for WRSR 1.2.0.9)
Because *Workers & Resources: Soviet Republic* has no native scripting API for these gameplay mechanics, RML uses native C++/Go binaries and in-process game hooks. Unsigned open-source binaries can occasionally trigger 1–2 generic heuristic false positives in minor antivirus engines.

SHA-256 checksums and public VirusTotal reports for the 3 binaries shipped in Steam Workshop item `3838038411`:

| File | SHA-256 | VirusTotal |
| --- | --- | --- |
| `RepublicModLoader.exe` | `0ed8ecba5a3a34b49b193012b8a9ccdab3c4d88008670f2ac82173bfc678f686` | [Report](https://www.virustotal.com/gui/file/0ed8ecba5a3a34b49b193012b8a9ccdab3c4d88008670f2ac82173bfc678f686) |
| `rml_runtime.dll` | `24f38dadf7b6fb2e2848c1c311bb08e9bbf8e1b5086e8624b4abf3fb2ef0912d` | [Report](https://www.virustotal.com/gui/file/24f38dadf7b6fb2e2848c1c311bb08e9bbf8e1b5086e8624b4abf3fb2ef0912d) |
| `rml/plugins/UltimatePack.dll` | `111a8b572a5c06b09ae6bc3d537c22b52fe09b95e8cb82ccdd62204657c06d8b` | [Report](https://www.virustotal.com/gui/file/111a8b572a5c06b09ae6bc3d537c22b52fe09b95e8cb82ccdd62204657c06d8b) |

## Credits & License
Original authorship of Republic Mod Loader and all Ultimate-Universe plugins belongs to **Ultimate-Universe** (https://github.com/Ultimate-Universe?tab=repositories). Ported to game build `1.2.0.9` with the original author's permission and AI assistance (Claude, Anthropic).

Licensed under **GNU General Public License v3.0 (GPL-3.0)** — see [LICENSE](LICENSE) and [CREDITS.md](CREDITS.md).
