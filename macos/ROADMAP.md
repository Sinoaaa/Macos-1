# Roadmap

## Milestone 0 — source baseline and design

- [x] Clone the DWProton `11.0-11` source tree with history
- [x] Pin an existing experimental macOS DWProton Wine fork
- [x] Add and pin DXMT as the proposed D3D11 backend
- [x] Document the architecture, scope, and agent rules
- [ ] Audit the Wine fork's macOS and Rosetta-specific changes
- [ ] Choose and document a reproducible host dependency strategy

## Milestone 1 — first executable

- [ ] Add host diagnostics without modifying the system
- [ ] Build the pinned x86_64 macOS Wine runtime
- [ ] Run `cmd /c ver` in an isolated prefix
- [ ] Capture reproducible logs and compatibility notes

## Milestone 2 — first D3D11 frame

- [ ] Build DXMT against the exact Wine toolchain from Milestone 1
- [ ] Stage DXMT DLLs in a repository-local runtime directory
- [ ] Run one redistributable 64-bit D3D11 sample
- [ ] Document rendering, input, audio, and shutdown behavior

## Milestone 3 — DWProton patch intake

- [ ] Inventory the DWProton Wine patch stack
- [ ] Classify patches as portable, Linux-only, or graphics-backend-specific
- [ ] Import one low-risk game compatibility patch
- [ ] Add patch application and reversal tests

## Milestone 4 — usable launcher

- [ ] Per-game prefixes and environment profiles
- [ ] Structured logs and diagnostics bundle
- [ ] Controller and CoreAudio validation
- [ ] Signed local `.app` packaging experiment

## Later research

- [ ] D3D12 backend evaluation
- [ ] Windows Steam-in-Wine experiment
- [ ] ARM64EC Wine path
- [ ] Compatibility database automation
