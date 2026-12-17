#!/usr/bin/env bash
# The render comparison of the change. It renders each named module twice and compares the two
# outputs byte for byte. It publishes nothing and reads no cluster. It needs the registry
# (OPM_REGISTRY, read only) and two released builds of the opm CLI.
#
#   compare.sh <base tree> <moved tree> <opm on core 2> <opm on core 1> <out folder> <module>...
#
# <base tree>   the repo at the base commit of the change, for example made with
#               `git archive <base commit> | tar -x -C <folder>`
# <moved tree>  the repo with the change built
# Each module is rendered from its debug values. No module of the fleet holds another values
# file.
# Exit 0: every output is equal. Exit 1: an output differs, or a render failed.
set -u
BASE=$(cd "$1" && pwd) MOVED=$(cd "$2" && pwd) OPM_OLD=$3 OPM_NEW=$4 OUT=$5
shift 5
mkdir -p "$OUT/home-old" "$OUT/home-new"
OUT=$(cd "$OUT" && pwd)
opm_old() { env -u OPM_CONFIG -u KUBECONFIG HOME="$OUT/home-old" "$OPM_OLD" "$@"; }
opm_new() { env -u OPM_CONFIG -u KUBECONFIG HOME="$OUT/home-new" "$OPM_NEW" "$@"; }
rc=0
printf '| Module | Objects | Output | sha256, first 16 |\n| --- | --- | --- | --- |\n'
for m in "$@"; do
  (cd "$BASE/$m" && opm_old module build . -o yaml >"$OUT/$m.before.yaml" 2>"$OUT/$m.before.err"); b=$?
  (cd "$MOVED/$m" && opm_new module build . -o yaml >"$OUT/$m.after.yaml" 2>"$OUT/$m.after.err"); a=$?
  n=$(grep -c '^kind:' "$OUT/$m.after.yaml")
  h=$(sha256sum <"$OUT/$m.after.yaml" | cut -c1-16)
  if [ "$b" = 0 ] && [ "$a" = 0 ] && cmp -s "$OUT/$m.before.yaml" "$OUT/$m.after.yaml"; then
    printf '| %s | %s | equal | %s |\n' "$m" "$n" "$h"
  else
    printf '| %s | %s | DIFFERS (exit before %s, after %s) | %s |\n' "$m" "$n" "$b" "$a" "$h"
    rc=1
  fi
done
exit $rc
