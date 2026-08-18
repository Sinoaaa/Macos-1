# DWProton patch staging

Only reviewed patches that are relevant to the macOS runtime belong here.

Each imported patch must document:

- upstream DWProton commit or patch source;
- original license and author attribution;
- whether Linux-specific code was removed or guarded;
- the Wine revision against which it was tested;
- the application or regression it addresses.

Do not copy the full DWProton patch set into this directory. Import patches incrementally after the base Wine and DXMT smoke tests pass.
