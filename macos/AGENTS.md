# AGENTS.md

## Scope

These instructions apply to the `macos/` subtree. This area explores an experimental Apple Silicon runtime for selected 64-bit Windows applications. It is currently at the source-baseline and design stage; do not describe it as a working build until a reproducible test proves that claim.

## Invariants

- Preserve the cloned DWProton history and keep the upstream remote available.
- Keep downloaded toolchains, build output, prefixes, logs, games, and generated SDK files out of Git.
- Never add proprietary Apple, Microsoft, game, or D3DMetal binaries.
- Pin external sources; document their origin, revision, license, and review status.
- Keep Linux-only Proton behavior isolated from the macOS path.
- Do not install packages, change global Wine state, or modify user prefixes without explicit approval.
- Prioritize the D3D11 proof point over D3D12, packaging, launchers, or broad compatibility claims.

## Working method

1. Inspect the pinned dependency and relevant upstream code before proposing a patch.
2. Make the smallest reversible change that advances the current milestone.
3. Keep generated files in ignored, repository-local directories.
4. Add a focused validation step and record exact failure output.
5. Update the roadmap only after the result is reproducible.

## Source boundaries

- `../wine/` is a third-party experimental fork and must be audited before it is trusted.
- `vendor/dxmt/` follows upstream DXMT and should remain a pinned submodule.
- DWProton patches should be classified as portable, Linux-only, or graphics-backend-specific before import.
- Avoid large vendored copies when an auditable submodule or documented fetch step is sufficient.

## Validation

Documentation-only commits must pass `git diff --check` and contain no broken local links. Future shell scripts must pass syntax checks and fail clearly when a dependency is missing. A successful build alone is not a compatibility result: retain the exact source revisions, commands, logs, and smoke-test outcome.
