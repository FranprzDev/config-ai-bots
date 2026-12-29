# Rutinas importables

Los prompts completos de mis rutinas programadas, listos para pegar en la función de tareas programadas / automatizaciones de cualquier asistente (Claude, ChatGPT, Grok, Cursor, OpenCode, etc.). [`AUTOMATIONS.md`](../AUTOMATIONS.md) las resume; acá está el prompt entero de cada una.

> Repo público: los datos privados van como `{{PLACEHOLDERS}}`. Completalos en el asistente, nunca en este repo.

## Índice

| Rutina | Cron | Zona horaria | Herramientas | Archivo |
|---|---|---|---|---|
| Búsqueda de laburo: 5 veces por día hasta que consiga trabajo | `0 8,11,14,16,18 * * *` | `America/Argentina/Tucuman` | Web, navegador, Gmail, archivos | [`busqueda-de-laburo.md`](busqueda-de-laburo.md) |
| Avisar entrevistas de laburo | `0 8-22/3 * * *` | `America/Argentina/Tucuman` | Gmail | [`avisar-entrevistas.md`](avisar-entrevistas.md) |
| Programas de embajador estudiantil de IA | `0 10 * * *` | `America/Argentina/Tucuman` | Web, navegador, archivos | [`embajador-estudiantil.md`](embajador-estudiantil.md) |
| Actualizar repo config-ai-bots (diario) | `0 22 * * *` | `America/Argentina/Tucuman` | GitHub, memoria del asistente | [`actualizar-config-ai-bots.md`](actualizar-config-ai-bots.md) |
| Enviar mails de postulación aprobados en cola | `0 8-19 * * *` | `America/Argentina/Tucuman` | Gmail, archivos | [`enviar-mails-en-cola.md`](enviar-mails-en-cola.md) |
| Brief matutino | `0 8 * * *` | `America/Argentina/Tucuman` | Gmail, Calendar, GitHub, archivos | [`brief-matutino.md`](brief-matutino.md) |
| Mis Pull Requests: estado de mis PRs abiertos | `0 * * * *` | `America/Argentina/Tucuman` | GitHub | [`mis-pull-requests.md`](mis-pull-requests.md) |
| Mis Postulaciones: solo las que avanzaron | `0 */4 * * *` | `America/Argentina/Tucuman` | Gmail, archivos | [`mis-postulaciones.md`](mis-postulaciones.md) |
| En Stand By: lo que espera una decisión mía | `0 0 * * *` | `America/Argentina/Tucuman` | Gmail, memoria del asistente, archivos | [`en-stand-by.md`](en-stand-by.md) |
| Canal de YouTube: 5 Shorts de heurísticas por día (cuando esté activo) | `0 9 * * *` | `America/Argentina/Tucuman` | Shell (fframes), navegador, archivos | [`youtube-shorts-heuristicas.md`](youtube-shorts-heuristicas.md) |
| Plantilla: reclamar recompensa por un PR open source (una sola vez) | fecha puntual | `America/Argentina/Tucuman` | GitHub, navegador, archivos | [`reclamo-recompensa-open-source.md`](reclamo-recompensa-open-source.md) |

## Cómo importarlas

1. Abrí la función de tareas programadas de tu asistente:
   - **ChatGPT**: Tasks (programar una tarea desde el chat o el menú de tareas).
   - **Claude**: tareas programadas / *scheduled tasks* (Claude Code o la app, según tu plan).
   - **Grok**: Tasks.
   - **Cursor**: Background Agents / automatizaciones del proyecto.
   - **OpenCode u otro agente CLI**: un cron del sistema (`crontab -e`) que corra el agente con el prompt, con `TZ=America/Argentina/Tucuman`.
2. Creá una tarea por rutina con el **cron** y la **zona horaria** de la tabla. Si la herramienta no acepta cron, usá el horario equivalente (ej. "todos los días a las 10:00").
3. Copiá el bloque **Prompt** del archivo y reemplazá cada `{{PLACEHOLDER}}` por tu valor real (en privado, dentro del asistente).
4. Conectá las herramientas que pide la rutina (correo, GitHub, navegador). Sin navegador, las rutinas que postulan solo pueden buscar y avisar.
5. Verificá que la primera corrida ocurra de verdad (ver `INSIGHTS.md` §9: una tarea pausada o fallando no avisa).

Las rutinas de seguimiento (Mis Pull Requests, Mis Postulaciones, En Stand By) eran paneles que se refrescaban solos; acá mandan un resumen en markdown y solo cuando cambió algo. Guardan su estado en `{{STATE_DIR}}` para comparar con la corrida anterior, y el brief matutino lo reutiliza.

Reglas comunes que ya están dentro de cada prompt: avisar solo cuando hay novedades, en español rioplatense y corto; nunca inventar nada; no responder mails por mi cuenta salvo lo que la rutina dice; mails de postulación solo de 08:00 a 19:00; en LinkedIn nunca comentar ni mandar notas.

## Placeholders

| Placeholder | Qué va |
|---|---|
| `{{FULL_NAME}}` | Nombre completo. |
| `{{NATIONALITY}}`, `{{COUNTRY}}`, `{{HOME_CITY}}` | Nacionalidad, país y ciudad donde vivo. |
| `{{BIRTH_DATE}}` | Fecha de nacimiento (algunos formularios la piden). |
| `{{EMAIL}}`, `{{PHONE}}` | Email y teléfono de contacto. |
| `{{DEGREE}}`, `{{UNIVERSITY}}`, `{{STUDY_START}}`, `{{GRADUATION_DATE}}` | Carrera, facultad, inicio y egreso estimado. |
| `{{GITHUB_URL}}`, `{{GITHUB_USER}}`, `{{LINKEDIN_URL}}`, `{{PORTFOLIO_URL}}` | Perfiles públicos. |
| `{{CV_URL}}` | Página del portfolio donde están publicados los CVs. |
| `{{CV_DIR}}`, `{{CV_FALLBACK_DIR}}`, `{{CV_PATH}}` | Carpeta donde se descargan los CVs, copia local de respaldo y CV único (rutina de embajadores). |
| `{{PHOTO_PATH}}` | Foto de perfil para formularios. |
| `{{TRACKER_PATH}}` | Tracker único de postulaciones (xlsx/tsv/hoja de cálculo). |
| `{{AMBASSADOR_TRACKER_PATH}}` | Tracker de programas de embajadores. |
| `{{WORK_DIR}}`, `{{EMAIL_QUEUE_DIR}}`, `{{LINK_QUEUE_FILE}}` | Carpeta de trabajo de la búsqueda, borradores de mails aprobados en cola y archivo con links que paso a mano. |
| `{{SALARY_EXPECTATION}}`, `{{SALARY_RANGE}}`, `{{SALARY_FLOOR}}` | Pretensión salarial, rango si el campo lo acepta y piso por debajo del cual se descarta. |
| `{{EXCLUDED_COMPANIES}}` | Empresas a no postular. |
| `{{APPLIED_COMPANIES}}` | Empresas a las que ya postulé (opcional si el tracker está accesible). |
| `{{LINKEDIN_LOGIN}}` | Cuenta con la que se entra a LinkedIn. |
| `{{CONFIG_REPO}}` | Este repo (`owner/config-ai-bots`). |
| `{{MEMORY_SOURCES}}` | Dónde guarda el asistente su memoria, notas e historial. |
| `{{REWARD_PROGRAM_NAME}}`, `{{REWARD_PROGRAM_URL}}`, `{{PROGRAM_LOGIN}}`, `{{MAX_CLAIMS_PER_MONTH}}` | Programa de recompensas, URL del formulario, cuenta y límite de envíos por mes. |
| `{{PR_URL}}`, `{{MERGE_SHA}}`, `{{CLAIMS_TRACKER_PATH}}` | PR a reclamar, su merge commit y el tracker de reclamos. |
| `{{DAY}}`, `{{MONTH}}` | Fecha de la corrida única. |
| `{{TIMEZONE}}` | Zona horaria (ej. `America/Argentina/Tucuman`). |
| `{{STATE_DIR}}` | Carpeta donde las rutinas de seguimiento guardan su estado entre corridas. |
| `{{NO_AUTO_MERGE_REPOS}}` | Repos donde nunca se mergea sin mi OK explícito. |
| `{{YOUTUBE_CHANNEL}}`, `{{YOUTUBE_LOGIN}}` | Canal de YouTube y cuenta con la que se entra a Studio. |
| `{{VIDEO_PIPELINE_DIR}}`, `{{VIDEO_BATCHES_DIR}}`, `{{CHANNEL_NOTES}}` | Pipeline de videos, carpeta de lotes y notas del canal (temas, métricas, próximo tema). |
