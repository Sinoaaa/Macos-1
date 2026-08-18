# Licensing notes

This repository is an independent experiment and is not affiliated with Dawn Winery, Valve, CodeWeavers, Apple, or the DXMT maintainers.

Important constraints:

- Wine and DXMT use their respective upstream licenses.
- The initial Wine submodule is the independent `Shiyukine/wine-dwproton-macos` fork and retains its Wine LGPL licensing and history.
- DWProton contains many separately licensed components and patches.
- Imported patches must retain provenance and attribution.
- Apple SDKs and proprietary translation libraries must not be committed or redistributed from this repository.
- Game binaries, prefixes, shader caches, logs containing personal paths, and account data must not be published.

Before publishing a combined binary distribution, perform a component-by-component license review and add the required license texts and source offers. Until that review is complete, the repository is source and build tooling only.
