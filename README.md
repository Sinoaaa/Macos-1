# Macos-1 (dwproton-mac)

An experimental plan for adapting selected DWProton components into a macOS compatibility runtime.

> **Status:** planning only. No working macOS build or compatibility claim exists yet.

This project will explore a separate macOS path rather than trying to run the Linux-oriented Proton runtime unchanged. The initial design combines an x86_64 Wine process under Rosetta 2 with DXMT for Direct3D 10/11-to-Metal translation.

## Initial target

- Apple Silicon and macOS 14 or newer
- 64-bit Windows applications
- x86_64 Wine through Rosetta 2
- Direct3D 10/11 through DXMT and Metal
- Isolated Wine prefixes and a command-line launcher

Direct3D 12, kernel anti-cheat, VR, 32-bit-only software, and native Steam Play integration are outside the first milestone.

## Planned source baseline

- DWProton branch `dwproton/11.0-11` as the compatibility reference tree
- A reviewed and pinned macOS-capable Wine fork
- A pinned DXMT revision as the proposed D3D11 backend

Every third-party source must be audited and have its revision and license recorded before it becomes a build dependency.

## Proposed architecture

```text
Windows x86_64 application
        ↓
Wine x86_64 Windows API implementation
        ↓
DXMT Direct3D 10/11 translation
        ↓
Metal → Apple Silicon GPU

Wine x86_64 CPU code → Rosetta 2 → Apple Silicon CPU
```

Linux-only pieces such as the Steam Linux Runtime, the DXVK/Vulkan path, and containerized Proton packaging will not be carried into the first macOS prototype unchanged.

## First proof point

1. Import and audit the selected source revisions.
2. Build Wine on a clean Apple Silicon host.
3. Start an isolated prefix and run `cmd /c ver`.
4. Build DXMT against that exact Wine toolchain.
5. Run one redistributable 64-bit D3D11 sample.
6. Record exact commands, logs, dependencies, and failures.

## Two-day execution outline

- Day one: source audit, host toolchain, Wine build, prefix creation, and a non-graphics smoke test.
- Day two: DXMT build, local DLL deployment, a public D3D11 sample, and reproducibility notes.

A failed milestone should produce useful logs and a smaller next experiment, not an unsupported compatibility claim.

## Project principles

1. Port incrementally; do not pretend Proton is already macOS-native.
2. Keep build products, prefixes, logs, games, and proprietary binaries out of Git.
3. Pin and review every external source.
4. Prove one D3D11 path before considering D3D12 or broad compatibility.
5. Keep experiments reversible and local to the repository.

See [ROADMAP.md](ROADMAP.md) for milestones and [AGENTS.md](AGENTS.md) for contributor and coding-agent rules.
