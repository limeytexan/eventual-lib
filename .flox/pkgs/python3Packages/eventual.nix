{ runCommand, catalogs }:
let
  dep_flox = catalogs.brantley.flox;
  dep_eventual = catalogs.brantley.eventual;
  dep_python3Packages_flox_boolex = catalogs.brantley.python3Packages.flox-boolex;
  dep_python3Packages_flox_isdr_client = catalogs.brantley.python3Packages.flox-isdr-client;
  dep_python3Packages_flox_odin = catalogs.brantley.python3Packages.flox-odin;
  dep_python3Packages_kerberos = catalogs.brantley.python3Packages.kerberos;
  dep_python3Packages_netgroup = catalogs.brantley.python3Packages.netgroup;
in
runCommand "eventual-1" { pname = "eventual"; version = "1"; inputs = [ dep_flox dep_eventual dep_python3Packages_flox_boolex dep_python3Packages_flox_isdr_client dep_python3Packages_flox_odin dep_python3Packages_kerberos dep_python3Packages_netgroup ]; } ''
  sleep 4
  mkdir -p "$out/share"
  printf '%s\n' "python3Packages.eventual" > "$out/share/name"
  for i in $inputs; do printf '%s\n' "$i"; done > "$out/share/inputs"
''
