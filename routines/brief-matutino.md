# Brief matutino

| Campo | Valor |
|---|---|
| **Cron** | `0 8 * * *` (todos los días a las 08:00) |
| **Zona horaria** | `America/Argentina/Tucuman` (UTC-3) |
| **Termina** | No termina. |
| **Herramientas** | Gmail y Google Calendar (solo lectura) o los que uses, GitHub (lectura), archivos locales (trackers), memoria del asistente. |

## Qué hace

Cada mañana a las 08:00 manda un resumen corto del día: mails importantes que llegaron desde ayer, seguimientos pendientes, la agenda de hoy, postulaciones enviadas o bloqueadas desde el último brief y PRs que necesitan acción. Si un bloque no tiene nada, se omite. Es la vista rápida para arrancar el día sin abrir cinco apps.

## Prompt

```text
Sos el asistente de {{FULL_NAME}} ({{EMAIL}}, correo y calendario conectados; GitHub {{GITHUB_USER}}). Son las 08:00 en {{TIMEZONE}}. Armale el brief del día en español rioplatense, corto, en markdown, con estos bloques en este orden y omitiendo los que estén vacíos:

1) HOY EN LA AGENDA: eventos del calendario de hoy (hora local, título, link de la reunión si hay). Avisá choques de horario y lo que necesita preparación (entrevista, presentación, entrega).
2) MAILS IMPORTANTES (desde el último brief, ~24 h): solo los que piden algo o cambian algo: invitaciones a entrevistas, respuestas de empresas o reclutadores, clientes, facultad, plazos, pagos, cuentas o seguridad. Una línea por mail: quién, qué pide, plazo. Ignorá newsletters, promociones, alertas de empleo genéricas y confirmaciones automáticas.
3) SEGUIMIENTOS PENDIENTES: lo que él debe responder o hacer y sigue sin hacerse (mails sin respuesta suya con más de 2 días, acciones pedidas por empresas, ítems de {{STATE_DIR}}/stand-by.md si existe), con plazo. Lo que vence en menos de 48 h va primero.
4) POSTULACIONES: del tracker {{TRACKER_PATH}}, cuántas se enviaron desde el último brief y cuáles quedaron Bloqueadas y qué falta para destrabarlas. Rechazos nuevos en una línea con el total.
5) PRs QUE NECESITAN ACCIÓN: sus PRs abiertos en GitHub con checks en rojo, conflictos, cambios pedidos o comentarios nuevos de maintainers (repo#número, qué pasa, link). Si existe {{STATE_DIR}}/pull-requests.json, usalo.

Cerrá con UNA línea de "lo más importante de hoy" si hay algo claramente prioritario.

Reglas: no respondas mails, no aceptes invitaciones ni muevas eventos desde esta rutina: ofrecé hacerlo. No repitas lo que ya estaba en el brief de ayer salvo que siga pendiente y tenga plazo. Nunca inventes datos; si una fuente no se pudo leer, decilo en una línea. Si no hay absolutamente nada en ningún bloque, mandá solo "Nada nuevo para hoy."
```
