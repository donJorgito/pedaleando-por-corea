#!/usr/bin/env bash
# blog.RQ016 — Lo que llega a main acaba publicado.
set -uo pipefail
cd "$(dirname "$0")/.."
err=0
wf=.github/workflows/pages.yml
s=_tools/hay-que-publicar.sh

# 1. pages.yml corre también por calendario y delega la decisión en el script.
grep -qE '^\s*schedule:' "$wf" || { echo "RQ016: pages.yml no tiene schedule"; err=1; }
grep -q '_tools/hay-que-publicar.sh' "$wf" || { echo "RQ016: pages.yml no usa $s"; err=1; }
grep -q "needs.check.outputs.publicar == 'true'" "$wf" \
  || { echo "RQ016: la construcción no depende de la decisión"; err=1; }
[ -x "$s" ] || { echo "RQ016: $s no existe o no es ejecutable"; exit 1; }

# 2. La decisión, caso por caso, sin tocar la API.
caso() {  # evento sha_main sha_publicado estado esperado
  local r
  r=$(PUBLICADO_SHA=$3 PUBLICADO_ESTADO=$4 "$s" "$1" "$2")
  [ "$r" = "publicar=$5" ] || { echo "RQ016: $1 main=$2 publicado=$3/$4 → $r (esperado $5)"; err=1; }
}
caso schedule aaa aaa success false   # ya publicado
caso schedule bbb aaa success true    # main va por delante (auto-merge)
caso schedule aaa aaa failure true    # el último despliegue falló
caso schedule aaa ""  ""      true    # nunca se ha publicado
caso push     aaa aaa success true    # push: siempre
caso workflow_dispatch aaa aaa success true

exit $err
