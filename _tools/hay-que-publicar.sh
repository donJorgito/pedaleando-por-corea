#!/usr/bin/env bash
# blog.RQ016 — ¿Hay en main algo que no esté publicado?
#
# Imprime `publicar=true` o `publicar=false` (formato de $GITHUB_OUTPUT).
#
# Uso:  _tools/hay-que-publicar.sh <evento> <sha-de-main>
#
# - Cualquier evento que no sea `schedule` (push, ejecución manual) publica
#   siempre: es una petición explícita.
# - Con `schedule`, publica si el último despliegue de github-pages no es de
#   ese commit o no terminó bien. Es lo que recoge lo que fusiona el
#   auto-merge de Dependabot, que no dispara pages.yml.
#
# Para los tests, PUBLICADO_SHA y PUBLICADO_ESTADO sustituyen a la consulta
# a la API.
set -euo pipefail

evento=${1:?falta el evento}
head=${2:?falta el sha de main}

if [ "$evento" != "schedule" ]; then
  echo "publicar=true"; exit 0
fi

if [ -z "${PUBLICADO_SHA+x}" ]; then
  repo=${GITHUB_REPOSITORY:?falta GITHUB_REPOSITORY}
  ultimo=$(gh api "repos/$repo/deployments?environment=github-pages&per_page=1" \
           --jq '.[0] | "\(.sha // "") \(.statuses_url // "")"')
  PUBLICADO_SHA=${ultimo%% *}
  url=${ultimo#* }
  PUBLICADO_ESTADO=""
  if [ -n "$url" ]; then
    PUBLICADO_ESTADO=$(gh api "$url" --jq '.[0].state // ""')
  fi
fi

if [ "$PUBLICADO_SHA" = "$head" ] && [ "${PUBLICADO_ESTADO:-}" = "success" ]; then
  echo "publicar=false"
else
  echo "publicar=true"
fi
