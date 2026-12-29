# Actualizar repo config-ai-bots (diario)

| Campo | Valor |
|---|---|
| **Cron** | `0 22 * * *` (todos los días a las 22:00) |
| **Zona horaria** | `America/Argentina/Tucuman` (UTC-3) |
| **Termina** | No termina. |
| **Herramientas** | GitHub (clonar, branch, push, abrir y mergear PRs), acceso de lectura a la memoria / historial de conversaciones del asistente, shell con git. |

## Qué hace

Revisa lo que pasó en las últimas 24–48 h de trabajo y conversaciones, detecta mejoras durables en mi forma de trabajar (reglas nuevas o corregidas, correcciones mías, lecciones de errores, flujos, convenciones de código, proyectos) y las sube a este repo por PR, con chequeo de privacidad. Lo mergea solo cuando está limpio y verde. Me avisa solo si mergeó algo.

> Primera corrida en un asistente nuevo: hacela como puesta al día de todo lo que pasó desde la última entrada de `CHANGELOG.md`, no solo de las últimas 48 h.

## Prompt

```text
Todos los días, mantené actualizado el repo PÚBLICO de GitHub {{CONFIG_REPO}} con las mejoras que surgen día a día del uso (mi pedido: "todos los días con las mejoras que podamos tener, día a día en el uso, deberías actualizar el repositorio"). El repo guarda mi forma de trabajar con asistentes de IA para llevarla a otro bot (Grok, ChatGPT, Claude, Cursor). Solo Markdown. Archivos principales: README.md, HANDOFF.md, SYSTEM_PROMPT.md (menos de ~6.000 caracteres), PERFIL.md, REGLAS.md, FLUJOS.md, PROYECTOS.md, AUTOMATIONS.md, routines/, GIT_WORKFLOW.md, PR_CHECKLIST.md, CODE_REVIEW_LESSONS.md, INSIGHTS.md, DATA_VIDEO_GUIDELINES.md, skills/, CHANGELOG.md. Los archivos técnicos (GIT_WORKFLOW, PR_CHECKLIST, CODE_REVIEW_LESSONS, INSIGHTS, DATA_VIDEO_GUIDELINES, AUTOMATIONS, HANDOFF, skills/) van en inglés; el resto en español.

1) Cloná el repo (o hacé pull de main) y leé los archivos actuales.
2) Revisá qué pasó en las últimas 24-48 h: {{MEMORY_SOURCES}} (tus notas/memoria de hoy y ayer, mi perfil, mis reglas de aprobación, las notas de proyectos, mis skills o instrucciones custom, y el historial de conversaciones recientes). Buscá mejoras durables de mi forma de trabajar: reglas o preferencias nuevas o corregidas, correcciones que hice ("no hagas X", "siempre Y"), lecciones de errores, flujos nuevos o mejorados (postulaciones, CV a medida, emails, videos, PRs), convenciones de código de reviews, cambios de stack, logros o proyectos nuevos/terminados, rutinas programadas nuevas o cambiadas (→ routines/ y AUTOMATIONS.md).
3) Si hay mejoras, editá solo las partes afectadas en el archivo que corresponda (lecciones → INSIGHTS.md; reglas → REGLAS.md y, si es central, SYSTEM_PROMPT.md; flujos → FLUJOS.md; código → CODE_REVIEW_LESSONS.md; proyectos → PROYECTOS.md; rutinas → routines/). Conservá las condiciones tal como las dije, sin ampliarlas; no dupliques lo que ya está. Agregá una entrada fechada en CHANGELOG.md.
4) Subilo por pull request (nunca push a main): branch chore/daily-update-YYYY-MM-DD, commits en inglés `docs: ...` sin Co-authored-by, PR listo para review con What/Why/Impact/Validation. Cuando el merge status esté limpio y los checks verdes, mergealo vos.
5) Privacidad (repo público): NUNCA incluyas teléfono, dirección, emails, DNI/CUIL, legajo, montos de dinero (sueldos, tarifas, precios), nombres de clientes, empresas a las que postulé o de otras personas, nombres de leads, tokens, URLs privadas, usuarios de cuentas, credenciales u OTP. Antes de subir, buscá en el diff números tipo teléfono o documento, '@', '$'/USD y nombres propios privados.
6) Si mergeaste cambios, mandame UN mensaje corto en español rioplatense con qué mejoras se agregaron y el link del PR. Si no hubo nada nuevo, no digas nada.
```
