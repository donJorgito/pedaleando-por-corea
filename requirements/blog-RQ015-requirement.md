### blog.RQ015 - Las subidas menores de Dependabot se fusionan solas

**Description:**

Dependabot abre un PR cada vez que sale una versión nueva de una acción de
GitHub. Las subidas **patch** (correcciones) y **minor** (novedades
compatibles) se fusionan solas en cuanto pasan los 4 gates obligatorios de
`main`. Las **major** pueden romper cosas y se quedan abiertas para que las
revise una persona.

El workflow no fusiona nada por su cuenta: solo activa el auto-merge del PR.
Fusiona GitHub, y solo si la protección de rama da el visto bueno.

Limitación conocida: lo que fusiona el `GITHUB_TOKEN` no dispara otros
workflows, así que tras un auto-merge no se republica el sitio. No hace falta,
porque estas subidas solo tocan `.github/` y no el contenido. El siguiente
push normal a `main` despliega con las acciones ya actualizadas.

**Parent Requirement:** N/A

**Acceptance Criteria:**

- Existe `.github/workflows/dependabot-automerge.yml` y solo actúa sobre PR de
  `dependabot[bot]`.
- Solo activa el auto-merge con `version-update:semver-patch` o
  `version-update:semver-minor`; nunca con `semver-major`.
- No hace checkout del código del PR, que es lo que hace seguro usar
  `pull_request_target`.
- Todas sus acciones van pineadas a un SHA de 40 caracteres.
- El repositorio tiene activado «Allow auto-merge» (ajuste de GitHub, no
  comprobable desde el código).
