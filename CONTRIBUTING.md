# Contributing

Thank you for helping explore a macOS path for DWProton. This is experimental compatibility work, so reproducibility, provenance, and honest status reporting matter more than the number of supported applications.

## Before starting

- Read `README.md`, `macos/README.md`, `macos/ROADMAP.md`, and the applicable `AGENTS.md` files.
- Search existing issues before opening a new one.
- Open an issue before a large architectural change, new dependency, license-sensitive import, or public interface change.
- Keep each contribution focused on one milestone or clearly defined problem.

## Branches and commits

- Work on a topic branch; do not commit directly to `main` in a shared workflow.
- Suggested prefixes are `docs/`, `build/`, `fix/`, `compat/`, and `research/`.
- Write small commits with imperative subjects, for example `macos: detect a missing Metal toolchain`.
- Do not force-push `main`, commit generated output, or rewrite upstream history.

## Pull requests

A pull request should include:

1. The problem and the intended result.
2. The files or components changed.
3. Exact validation commands and their results.
4. Known limitations, regressions, and follow-up work.
5. Source, author, revision, and license information for imported code or patches.
6. Redacted logs when runtime behavior changes.

External contributions require at least one maintainer approval. Required checks must pass, review conversations must be resolved, and license or provenance questions must be answered before merge. Maintainers may request a smaller change when a pull request combines unrelated work.

## Compatibility reports

Include the macOS version, Mac model and chip, Wine revision, DXMT revision, prefix state, exact launch command, and a redacted log. Describe rendering, input, audio, save data, and shutdown separately. Do not use “playable” unless a representative session has tested all of them.

## Security and privacy

- Treat Windows executables and third-party build scripts as untrusted inputs.
- Never attach game files, account data, credentials, private paths, full prefixes, or unredacted logs.
- Do not publish a security vulnerability before maintainers have had a reasonable chance to assess it; contact a maintainer privately or use GitHub private vulnerability reporting when available.
- Do not add proprietary Apple, Microsoft, game, or D3DMetal binaries.

## Conduct

Be respectful, specific, and evidence-driven. Critique code and claims rather than people. Harassment, discrimination, threats, doxxing, or deliberate disruption are not accepted. Maintainers may edit, hide, or remove contributions that violate these rules.

## Local checks

For macOS tooling changes:

```bash
cd macos
make check
```

Run additional build or smoke tests only when the required toolchain is available, and report missing dependencies instead of claiming success.
