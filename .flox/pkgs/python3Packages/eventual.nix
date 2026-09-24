{ runCommand, catalogs }:
let
  dep_eventual = catalogs.brantley.eventual;
  dep_python3Packages_flox_boolex = catalogs.brantley.python3Packages.flox-boolex;
  dep_python3Packages_flox_isdr_client = catalogs.brantley.python3Packages.flox-isdr-client;
  dep_python3Packages_flox_odin = catalogs.brantley.python3Packages.flox-odin;
in
runCommand "eventual-1" { pname = "eventual"; version = "1"; inputs = [ dep_eventual dep_python3Packages_flox_boolex dep_python3Packages_flox_isdr_client dep_python3Packages_flox_odin ]; } ''
  sleep 4
  mkdir -p "$out/share"
  printf '%s\n' "python3Packages.eventual" > "$out/share/name"
  for i in $inputs; do printf '%s\n' "$i"; done > "$out/share/inputs"
''
