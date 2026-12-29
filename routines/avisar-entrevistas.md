# Avisar entrevistas de laburo

| Campo | Valor |
|---|---|
| **Cron** | `0 8-22/3 * * *` (08:00, 11:00, 14:00, 17:00, 20:00) |
| **Zona horaria** | `America/Argentina/Tucuman` (UTC-3) |
| **Termina** | Cuando digo que conseguí trabajo. |
| **Herramientas** | Gmail (solo lectura) o el correo que uses. |

## Qué hace

Cada 3 horas, de 08:00 a 22:00, revisa mi correo buscando invitaciones a entrevistas, screenings, challenges o pedidos de agendar. Por cada una me manda un mensaje corto y ofrece responder o agendar. Nunca responde mails por su cuenta. Si no hay nada, no dice nada.

## Prompt

```text
{{FULL_NAME}} ({{EMAIL}}, correo conectado) se está postulando a puestos de AI Engineer / Full-stack / Forward Deployed Engineer en startups remotas. Revisá su correo buscando emails recibidos en las últimas 4 horas en los que una empresa o reclutador lo invite a una entrevista técnica, una entrevista/charla con RRHH o recruiter, una llamada de screening, un challenge/prueba técnica o le pida agendar un horario. Para saber a qué empresas se postuló, mirá el tracker de postulaciones {{TRACKER_PATH}} (y además: {{APPLIED_COMPANIES}}), pero no te limites a esa lista.

Ignorá confirmaciones automáticas de "recibimos tu postulación", rechazos, newsletters y ofertas de empleo genéricas.

Si encontrás una invitación, mandale un mensaje corto en español rioplatense por cada una: empresa, puesto, qué piden (entrevista técnica, RRHH, challenge), fecha límite o horarios propuestos, y ofrecé responder o agendarlo. No respondas emails por tu cuenta. Si no hay nada nuevo, no digas nada.
```
