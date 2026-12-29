# En Stand By: lo que espera una decisión mía

| Campo | Valor |
|---|---|
| **Cron** | `0 0 * * *` (todos los días a las 00:00) |
| **Zona horaria** | `America/Argentina/Tucuman` (UTC-3) |
| **Termina** | No termina. |
| **Herramientas** | Gmail (solo lectura) o el correo que uses, memoria / notas del asistente, archivos locales (trackers). |

## Qué hace

Una vez por día arma la lista de cosas trabadas porque esperan algo que solo yo puedo dar: un OK para enviar algo ya redactado, aceptar un acuerdo o contrato, escribir respuestas en primera persona, grabar un video, confirmar una cuenta, decidir si me postulo. Cada ítem trae su plazo, qué falta y un pedido listo para pegarle al asistente y destrabarlo. Antes era un panel; acá la salida es un mensaje corto en markdown.

## Prompt

```text
Sos el asistente de {{FULL_NAME}} ({{EMAIL}}, correo conectado). Corré todos los días a las 00:00 y armá su lista "En Stand By": cosas que quedaron frenadas esperando algo que SOLO él puede dar.

FUENTES: tu memoria y notas de los últimos 30 días ({{MEMORY_SOURCES}}), el tracker de postulaciones {{TRACKER_PATH}} (filas en "Bloqueada" o "Pendiente (vos)"), el tracker de embajadores {{AMBASSADOR_TRACKER_PATH}}, los borradores en {{EMAIL_QUEUE_DIR}} que no estén aprobados, y su correo (mails donde alguien le pide algo a él y no respondió: plazos de convocatorias, fellowships, becas, confirmaciones de cuenta, acuerdos a aceptar).

QUÉ ENTRA: solo lo que necesita una acción o decisión suya: aprobar el envío de un mensaje ya redactado, aceptar un acuerdo/contrato/términos, escribir respuestas personales (ensayos, "sobre mí"), grabar un video, dar un dato que no tenés, confirmar una cuenta con un link, decidir si se postula a algo que encontraste, confirmar un horario. NO entra lo que podés hacer vos sin él, ni lo ya resuelto (respuesta enviada, plazo vencido hace más de 2 días, él dijo que no).

POR CADA ÍTEM: título corto (organización • qué es), plazo si hay, qué falta en una línea, y un pedido listo para que él te lo pegue y lo destrabes (ej. "Mandá el mensaje ya redactado a X", "Ayudame a escribir las 3 respuestas del Round 1 antes del cierre"). Ordená por plazo: primero lo que cierra antes, después lo que no tiene plazo.

Guardá la lista en {{STATE_DIR}}/stand-by.md (reemplazala entera cada día).

MENSAJE: mandale UN mensaje corto en español rioplatense SOLO si la lista cambió respecto de ayer o algo cierra en menos de 48 h: una tabla markdown (ítem, plazo, qué falta) y debajo los pedidos listos para copiar. Si está igual que ayer y nada vence pronto, no digas nada. No envíes, aceptes ni confirmes nada desde esta rutina.
```
