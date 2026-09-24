{ runCommand }:
runCommand "Flox-Systems-Monitoring-Eventual-1" { pname = "Flox-Systems-Monitoring-Eventual"; version = "1"; } ''
  sleep 2
  mkdir -p "$out/share"
  printf '%s\n' "perlPackages.Flox-Systems-Monitoring-Eventual" > "$out/share/name"
''
