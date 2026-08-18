# Contributing

The project is intentionally narrow while the first D3D11 milestone is incomplete.

The repository-wide rules in [`../CONTRIBUTING.md`](../CONTRIBUTING.md) apply. This file adds macOS-specific requirements.

Before opening a change:

1. Run `make check`.
2. Keep generated files outside Git.
3. Document new host requirements in `docs/DEPENDENCIES.md`.
4. Record observable compatibility changes in `docs/COMPATIBILITY.md`.
5. Include provenance and license notes for imported patches.

Bug reports should include the macOS version, Mac model/chip, Wine revision, DXMT revision, exact launch command, and a redacted log. Never attach game files or account data.
