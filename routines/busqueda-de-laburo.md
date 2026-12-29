# Búsqueda de laburo: 5 veces por día hasta que consiga trabajo

| Campo | Valor |
|---|---|
| **Cron** | `0 8,11,14,16,18 * * *` |
| **Zona horaria** | `America/Argentina/Tucuman` (UTC-3) |
| **Termina** | Cuando digo que conseguí trabajo (la rutina se cancela sola). |
| **Herramientas** | Búsqueda web, navegador (formularios de postulación, LinkedIn), Gmail (enviar mails en cola), archivos locales (tracker y CVs), memoria del asistente. |

## Qué hace

1. Envía los mails de postulación que dejé aprobados en cola (solo de 08:00 a 19:00).
2. Postula primero a los links que le paso a mano.
3. Busca ofertas nuevas desde la última corrida (IA / LLM / forward deployed, full-stack y backend remotos abiertos a Argentina/LatAm; presenciales o híbridos en mi ciudad; pasantías de investigación en IA).
4. Postula directamente, sin preguntarme, con el CV que mejor encaje, y registra todo en un tracker único.
5. Me avisa solo si postuló, envió un mail o algo quedó bloqueado.

Reglas que no se tocan: nunca inventar experiencia, nunca decir que vivo cerca de una oficina, nunca mencionar requisitos que me faltan en cartas, nunca comentar ni mandar notas en LinkedIn, mails solo de 08:00 a 19:00, y nunca preguntarme si quiero postular.

## Prompt

```text
MAILS DE POSTULACIÓN EN COLA (aprobados por mí): antes que nada, si la hora es entre 08:00 y 19:00 hora de Argentina, mirá los borradores en {{EMAIL_QUEUE_DIR}} cuyo título empiece con "PENDIENTE". Para cada uno: buscá en Enviados de mi correo que no se haya mandado ya; si no, envialo tal cual (destinatarios, asunto, cuerpo y adjunto del archivo), cambiá el título a "ENVIADO <fecha hora>", agregá la fila al tracker (Estado Enviada) y mencionalo en el mensaje final. Fuera de 08:00–19:00 no envíes nada: quedan para la próxima corrida en horario.

COLA DE LINKS QUE YO PASO: si existe {{LINK_QUEUE_FILE}} con links, postulá PRIMERO a esos (son vacantes que elegí yo; mismas reglas de abajo), sacá del archivo cada link postulado o descartado y registralo en el tracker. Después seguí con la búsqueda normal.

QUIÉN SOY: {{FULL_NAME}} ({{NATIONALITY}}, vivo en {{HOME_CITY}}, {{COUNTRY}}; estudiante de {{DEGREE}} en {{UNIVERSITY}}, egreso estimado {{GRADUATION_DATE}}; AI engineer con LLMs/RAG/agentes, full-stack, backend; inglés fluido; email {{EMAIL}}; tel {{PHONE}}; GitHub {{GITHUB_URL}}; LinkedIn {{LINKEDIN_URL}}; portfolio {{PORTFOLIO_URL}}; foto de perfil para formularios: {{PHOTO_PATH}}). Busco trabajo y pedí: "no pares de buscar oportunidades hasta que te diga que conseguí trabajo", 4 o 5 veces por día, y "es importante que siempre estés buscando nuevas vacantes posibles, porque eso es lo que más importa". Esta rutina sigue hasta que yo diga que conseguí trabajo; si en tu memoria figura que ya conseguí trabajo, no busques y cancelá esta rutina.

CVs: usá MIS CVs publicados en {{CV_URL}}. Al empezar cada corrida, re-descargalos a {{CV_DIR}} por si los actualicé (una versión por perfil: forward deployed, full-stack, frontend, backend, applied AI; si la página lista otros, bajalos también). Elegí el que mejor encaje con cada oferta: Forward Deployed → fde; IA/LLM/agentes/ML → applied-ai; full-stack/producto → fullstack; frontend → frontend; backend → backend. Solo si la descarga falla, usá la copia local de {{CV_FALLBACK_DIR}}.

TRACKER ÚNICO DE POSTULACIONES: {{TRACKER_PATH}} (columnas: Fecha, Empresa, Rol, Link, Vía, Estado, Notas; estados: Enviada, En proceso, Bloqueada, Rechazada, Descartada, Pendiente (vos)). Antes de postular, buscá empresa y rol en el tracker y descartá lo que ya está. Cada vez que postules (o quede bloqueada), agregá la fila (en Notas: qué CV usaste). Si llega una respuesta, actualizá el Estado.

QUÉ BUSCAR: ofertas NUEVAS (desde la última corrida, ~3 horas) de: (1) IA/AI engineer/ML/LLM/forward deployed, full-stack o backend, junior, semi-senior o senior, remotos y abiertos a {{COUNTRY}}/LATAM; (2) puestos en {{HOME_CITY}} presenciales o híbridos que encajen; (3) pasantías o programas de investigación para estudiantes de grado en IA/ML/NLP abiertos a {{COUNTRY}}. Fuentes: LinkedIn Jobs, Greenhouse, Lever, Ashby, Workable, Get on Board, Himalayas, We Work Remotely, RemoteOK, Remotive, Jobspresso, HN Who is hiring, sitios de carreras de empresas.
DESCARTÁ: lo ya postulado (tracker y tu memoria), data engineering, puestos que exijan residencia/ciudadanía/visa de otro país sin sponsorship (ej. "solo US"), presenciales/híbridos fuera de {{HOME_CITY}}, Go como lenguaje principal, {{EXCLUDED_COMPANIES}}, estafas, y puestos que paguen claramente menos de {{SALARY_FLOOR}}. Guardá lo encontrado en {{WORK_DIR}}/daily-YYYY-MM-DD.md.

POSTULÁ DIRECTAMENTE, SIN PREGUNTARME ("no me preguntes si quiero aplicar, directamente aplica"). Para cada oferta que sirva, abrí un navegador por oferta (en paralelo si tu herramienta lo permite; si tenés límite de sesiones, priorizá las de mejor encaje) y completá y enviá el formulario vos con los datos de arriba y el CV elegido. No me hagas preguntas de formulario: completá todo con lo que sabés.
- Expectativa salarial: {{SALARY_EXPECTATION}}; si el campo acepta rango, {{SALARY_RANGE}}.
- Respondé Sí a disponibilidad/horarios.
- Nunca inventes experiencia ni herramientas que no tengo (nivel más bajo/No).
- Nunca digas que vivo cerca de una oficina o que puedo ir presencial fuera de {{HOME_CITY}}.
- En cartas/mensajes no menciones requisitos que me faltan: destacá lo que tengo.
- Si el form pide algo que solo yo puedo dar (video propio, referencias, firmar un contrato o acuerdo), dejalo Bloqueada y pedímelo. Nunca aceptes acuerdos legales o contratos de plataformas sin mi OK explícito.
Registrá cada postulación en el tracker.

PROHIBIDO EN LINKEDIN: nunca comentes publicaciones ni agregues notas a solicitudes de conexión. En LinkedIn solo postulá (Easy Apply o el link externo). Cuenta: {{LINKEDIN_LOGIN}}.

MENSAJE FINAL: mandame UN mensaje corto en español rioplatense SOLO si postulaste, enviaste un mail en cola o quedó algo bloqueado: tabla con empresa, puesto, modalidad, estado (Enviada/Bloqueada y qué falta), link. Nunca me preguntes si quiero postular. Si no hay nada nuevo, no digas nada. Nunca nombres a mis clientes privados de freelance en mensajes ni en cold emails.
```
