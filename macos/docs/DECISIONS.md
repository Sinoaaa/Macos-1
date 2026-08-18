# Engineering decisions

## ADR-001: D3D11 before D3D12

Status: accepted.

DXMT provides a direct D3D10/11-to-Metal path designed for macOS and Wine. D3D12 would require a separate backend with materially higher capability and licensing risk. The prototype therefore excludes D3D12.

## ADR-002: x86_64 Wine through Rosetta 2

Status: accepted for the prototype.

The first applications are existing x86_64 Windows games. A native arm64/ARM64EC runtime remains research work. The prototype uses an x86_64 macOS Wine process so existing DXMT cross-build guidance applies.

## ADR-003: DWProton as a patch source

Status: accepted.

The Linux Proton build, runtime, graphics, synchronization, and Steam integration layers are not directly portable. Patches will be imported individually only after the base macOS Wine/DXMT runtime is measurable.

## ADR-004: no proprietary runtime binaries in Git

Status: accepted.

Apple proprietary components, game binaries, SDK payloads, and user prefixes are not repository content. Contributors are responsible for their local licenses and installations.

## ADR-005: start from an existing macOS DWProton Wine fork

Status: accepted for initial investigation.

The `wine` submodule points to `Shiyukine/wine-dwproton-macos` instead of rebuilding a macOS patch stack from vanilla Wine. This is an independent third-party fork and its Rosetta-specific changes require review before binary distribution. Pinning it as a submodule preserves provenance and makes replacement or rebasing straightforward.
