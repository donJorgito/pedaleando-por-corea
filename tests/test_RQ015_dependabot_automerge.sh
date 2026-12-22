#!/usr/bin/env bash
# blog.RQ015 — Las subidas menores de Dependabot se fusionan solas.
set -uo pipefail
cd "$(dirname "$0")/.."
err=0
wf=.github/workflows/dependabot-automerge.yml

if [ ! -f "$wf" ]; then
  echo "RQ015: falta $wf"; exit 1
fi

# 1. Solo PR de Dependabot.
if ! grep -q "github.event.pull_request.user.login == 'dependabot\[bot\]'" "$wf"; then
  echo "RQ015: el workflow no se limita a PR de dependabot[bot]"; err=1
fi

# 2. Patch y minor sí; major nunca.
for t in semver-patch semver-minor; do
  grep -q "version-update:$t" "$wf" || { echo "RQ015: no contempla $t"; err=1; }
done
if grep -q 'semver-major' "$wf"; then
  echo "RQ015: el workflow menciona semver-major; las major no se fusionan solas"; err=1
fi

# 3. Con pull_request_target, nunca hacer checkout del código del PR.
if grep -q 'actions/checkout' "$wf"; then
  echo "RQ015: hace checkout del PR bajo pull_request_target (inseguro)"; err=1
fi

# 4. Acciones pineadas a SHA completo.
if grep -E '^\s*-?\s*uses:' "$wf" | grep -vqE '@[0-9a-f]{40}( |$)'; then
  echo "RQ015: hay acciones sin pinear a SHA de 40 caracteres"; err=1
fi

exit $err
