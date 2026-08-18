# Architecture

## Objective

The first version is a macOS-native project shell around an x86_64 Wine process running through Rosetta 2. Windows D3D10/11 calls are translated by DXMT into Metal. The launcher owns an isolated Wine prefix and does not modify a system Wine installation.

```text
Windows game (x86_64 PE)
        │
        ▼
Wine x86_64 + selected DWProton patches
        │
        ├── Win32/NT APIs ──────► macOS APIs
        ├── D3D10/11 + DXGI ────► DXMT ───► Metal
        └── audio/input/files ───► Wine macOS drivers
```

Rosetta 2 translates the x86_64 macOS-side Wine process on Apple Silicon. It is not expected to translate arbitrary Linux binaries, and this project does not ship the Linux Proton SDK runtime.

## Reused ideas

- Wine compatibility and game-specific patches from DWProton, after review.
- Proton-style per-game environment configuration.
- Isolated runtime/prefix layout and structured diagnostic logs.

## Replaced components

| Proton/DWProton component | macOS direction |
| --- | --- |
| Linux Proton SDK container | Xcode/Clang macOS toolchain |
| DXVK for D3D10/11 | DXMT to Metal |
| vkd3d-proton for D3D12 | Deferred research |
| pressure-vessel/Steam Linux Runtime | Project-local macOS runtime |
| ALSA/PulseAudio/PipeWire | Wine CoreAudio path |
| udev/evdev | macOS input APIs through Wine |
| fsync/ntsync Linux paths | Disabled or replaced only after profiling |
| Steam Play compatibility-tool registration | Independent launcher; Windows Steam research later |

## Local directories

- `.sources/`: upstream Git repositories.
- `.build/`: compiler and toolchain output.
- `.prefixes/`: disposable, per-project Wine prefixes.
- `logs/`: runtime diagnostics.

These directories are ignored and may contain large or application-specific data.

## Security boundary

Windows executables are untrusted inputs. The launcher must not receive access to unrelated user directories by default. Future GUI packaging should make file access explicit and compatible with macOS sandbox and privacy controls where possible.
