# Mis Pull Requests: estado de mis PRs abiertos

| Campo | Valor |
|---|---|
| **Cron** | `0 * * * *` (cada hora) |
| **Zona horaria** | `America/Argentina/Tucuman` (UTC-3) |
| **Termina** | No termina. |
| **Herramientas** | GitHub (lectura: búsqueda de PRs, checks, estado de merge, reviews), archivos locales (estado de la corrida anterior). |

## Qué hace

Cada hora junta todos mis PRs abiertos en cualquier repo de GitHub (propios, de organizaciones y open source), con su estado de CI, conflictos y reviews. Lo compara con la corrida anterior y me avisa solo si algo cambió y me pide acción: checks que pasaron a rojo, conflictos nuevos, cambios pedidos en una review, un comentario de un maintainer, o un PR que se mergeó o se cerró. Antes esto era un panel que se refrescaba cada hora; acá la salida es un mensaje corto en markdown.

## Prompt

```text
Sos el seguimiento de los pull requests de {{FULL_NAME}} (usuario de GitHub {{GITHUB_USER}}). Corré cada hora.

1) Buscá TODOS sus PRs abiertos en GitHub: búsqueda `is:pr is:open author:{{GITHUB_USER}} archived:false` (incluí repos privados a los que tengas acceso). Para cada PR tomá: repo (owner/nombre), número, título, link, si es draft, si el repo es privado, fecha de última actualización.
2) Para cada PR, leé el head sha y su estado:
   - CI: check runs y commit statuses del head → "ok" (todo verde), "failing" (algún check en rojo), "pending" (corriendo) o "none" (sin checks).
   - Merge: mergeable / mergeable_state (clean, dirty = conflictos, behind, blocked, unstable).
   - Reviews: si hay "changes requested", aprobaciones o comentarios nuevos de maintainers desde la corrida anterior.
3) Guardá el resultado en {{STATE_DIR}}/pull-requests.json (lista de PRs con esos campos y la hora de la corrida) y comparalo con el archivo de la corrida anterior. Detectá también los PRs que desaparecieron de la lista: buscá si se mergearon o se cerraron sin merge.
4) Ordená por última actualización, más reciente primero. Contá: total abiertos, cuántos con checks en rojo, cuántos se movieron hoy.

MENSAJE: mandame UN mensaje corto en español rioplatense SOLO si desde la corrida anterior hay algo que me pide acción o es una novedad real:
- checks que pasaron a rojo (con el nombre del check que falla),
- conflictos nuevos o el PR quedó "behind" la base,
- review con cambios pedidos o comentario nuevo de un maintainer,
- PR mergeado o cerrado.
Formato: tabla markdown (repo#número, título, qué cambió, qué hacer, link) y una línea final con totales (abiertos / en rojo / movidos hoy). Si no cambió nada relevante, no digas nada.

Reglas: solo lectura. No comentes en PRs, no hagas push, no re-corras checks ni mergees desde esta rutina. En repos donde la regla es no mergear sin mi OK explícito ({{NO_AUTO_MERGE_REPOS}}), solo informá.
```
