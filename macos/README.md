# dwproton-mac

An experimental plan for adapting selected DWProton components into a macOS compatibility runtime.

This repository starts from the DWProton `11.0-11` source tree and its history. The macOS track is deliberately separate from the original Linux-oriented Proton build: it proposes an x86_64 Wine process running through Rosetta 2, with Direct3D 10/11 translated to Metal by DXMT.

> [!WARNING]
> This is currently a source baseline and engineering outline, not a working macOS build. It is unofficial and is not affiliated with Dawn Winery, Valve, CodeWeavers, Apple, or the referenced Wine fork.

## Initial target

- Apple Silicon and macOS 14 or newer
- 64-bit Windows applications
- x86_64 Wine through Rosetta 2
- Direct3D 10/11 through DXMT and Metal
- Isolated Wine prefixes and a command-line launcher

Direct3D 12, kernel anti-cheat, VR, 32-bit-only software, and native Steam Play integration are outside the first milestone.

## Source baseline

- DWProton: cloned from the upstream mirror at branch `dwproton/11.0-11`
- Wine: pinned as a submodule to the existing experimental `Shiyukine/wine-dwproton-macos` fork
- DXMT: pinned as a submodule from the upstream `3Shain/dxmt` repository

The third-party Wine fork has not yet received a full code or security review. Its Rosetta and macOS changes must be audited before the project treats it as a trusted build dependency.

## Proposed architecture

```text
Windows x86_64 application
        ↓
Wine x86_64 Windows API implementation
        ↓
DXMT Direct3D 10/11 translation
        ↓
Metal
        ↓
Apple Silicon GPU

Wine x86_64 CPU code → Rosetta 2 → Apple Silicon CPU
```

DWProton remains the compatibility-patch source and reference tree. Linux-only pieces such as the Steam Linux Runtime, DXVK/Vulkan path, and containerized Proton packaging will not be carried into the first macOS prototype unchanged.

## First proof point

1. Audit and build the pinned Wine fork on a clean Apple Silicon host.
2. Start an isolated prefix and run `cmd /c ver`.
3. Build DXMT against that exact Wine toolchain.
4. Run one redistributable 64-bit D3D11 sample.
5. Record the commands, logs, dependencies, and failures before expanding scope.

## Two-day outline

Day one focuses on the toolchain, Wine audit/build, prefix creation, and a non-graphics smoke test. Day two focuses on DXMT, DLL deployment, a public D3D11 sample, and documenting the reproducible result. A failed milestone should produce useful logs and a narrower next experiment rather than an unsupported compatibility claim.

## Project principles

1. Port incrementally; do not pretend the Linux Proton runtime is macOS-native.
2. Keep build products, prefixes, logs, game files, and proprietary binaries out of Git.
3. Pin and review every external source used in a build.
4. Prove one D3D11 path before considering D3D12 or broad game support.
5. Keep all experiments reversible and local to the repository.

See [ROADMAP.md](ROADMAP.md) for milestones and [AGENTS.md](AGENTS.md) for contributor and coding-agent rules.
