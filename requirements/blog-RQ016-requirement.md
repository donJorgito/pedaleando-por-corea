### blog.RQ016 - Lo que llega a main acaba publicado

**Description:**

Todo lo que entra en `main` termina publicado, también lo que fusiona el
auto-merge de Dependabot (`blog.RQ015`). Ese caso no dispara `pages.yml`,
porque GitHub no encadena workflows lanzados con su propio token.

Para cubrirlo, `pages.yml` corre además una vez al día. Antes de construir,
`_tools/hay-que-publicar.sh` mira el último despliegue de `github-pages`: si
es del commit actual de `main` y terminó bien, no hace nada; si no, publica.
Un push o una ejecución manual publican siempre, como hasta ahora.

**Parent Requirement:** `blog.RQ015`

**Acceptance Criteria:**

- `pages.yml` tiene un disparador `schedule` además de `push` y
  `workflow_dispatch`.
- La construcción depende de un paso previo que llama a
  `_tools/hay-que-publicar.sh`; la decisión no está escrita en el YAML.
- Con `schedule`, el script no publica si el último despliegue es del mismo
  commit y terminó bien, y publica en cualquier otro caso (commit distinto,
  despliegue fallido o ninguno).
- Con cualquier otro evento, publica siempre.
