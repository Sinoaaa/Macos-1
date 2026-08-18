# Repository agent guidance

## Scope and status

These instructions apply to the entire repository. The upstream DWProton tree remains Linux-oriented; experimental macOS work lives under `macos/` and has additional rules in `macos/AGENTS.md`.

The macOS port is not yet a working runtime. Do not claim that an application builds, launches, renders, or is playable without a reproducible test result.

## Repository invariants

- Preserve DWProton history and keep the Dawn Winery mirror configured as the `upstream` remote.
- Treat `wine/`, `macos/vendor/dxmt/`, and other submodules as pinned external sources; do not vendor their working trees into the parent repository.
- Never commit build output, Wine prefixes, game files, account data, private logs, credentials, proprietary SDK payloads, or D3DMetal binaries.
- Record the source revision, author, license, and purpose of every imported patch or dependency.
- Keep Linux-only Proton behavior isolated from the experimental macOS path.
- Do not install packages, alter global Wine state, change system security settings, or modify user prefixes without explicit approval.
- Prioritize the current roadmap milestone over speculative D3D12, GUI, packaging, or broad compatibility work.

## Working method

1. Read the nearest `AGENTS.md`, relevant documentation, and pinned dependency history before editing.
2. Open or reference an issue before starting a change that alters architecture, dependencies, licensing, or public interfaces.
3. Make the smallest reversible change that advances one milestone.
4. Keep generated data in ignored, repository-local directories.
5. Add a focused validation step and retain exact failure output.
6. Update documentation and the roadmap only when the result is reproducible.

## Validation

- Documentation changes must pass `git diff --check` and have valid local links.
- Shell changes must pass `bash -n`; run `make check` from `macos/` for macOS tooling changes.
- Builds and smoke tests must record the host, source revisions, commands, and outcome.
- A successful process launch is not a compatibility result. Rendering, input, audio, save data, and shutdown behavior must be reported separately.

## Contribution hygiene

- Keep commits focused and use imperative, descriptive subjects.
- Do not mix formatting-only changes with functional changes.
- Do not rewrite shared branch history or force-push `main`.
- Follow `CONTRIBUTING.md` and complete the pull request template.
