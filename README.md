# eventual-lib

Mock package repository reproducing part of a customer build graph for
FloxHub Factory demonstrations. Each package sleeps for a fixed number of
seconds and writes its name and the store paths of its catalog inputs.

| package | build time | catalog inputs |
|---|---|---|
| `perlPackages.Flox-Systems-Monitoring-Eventual` | 2 s |  |
| `python3Packages.eventual` | 4 s | `flox`, `eventual`, `python3Packages.flox-boolex`, `python3Packages.flox-isdr-client`, `python3Packages.flox-odin`, `python3Packages.kerberos`, `python3Packages.netgroup` |
