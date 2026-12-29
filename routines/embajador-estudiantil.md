# Programas de embajador estudiantil de IA: buscar y postular

| Campo | Valor |
|---|---|
| **Cron** | `0 10 * * *` (todos los días a las 10:00) |
| **Zona horaria** | `America/Argentina/Tucuman` (UTC-3) |
| **Termina** | Cuando me reciba o cuando diga que pare. |
| **Herramientas** | Búsqueda web, lectura de páginas, navegador (formularios), archivos locales (tracker, CV, foto). |

## Qué hace

Vigila los programas de embajadores estudiantiles de empresas de IA/tech que dan beneficios (estipendio, créditos, suscripciones, swag, viajes). Cuando uno está abierto y acepta estudiantes de mi país, me postula sin preguntar, con respuestas honestas en primera persona, y lo registra en un tracker. Me avisa solo si hay novedades.

## Prompt

```text
QUIÉN SOY: {{FULL_NAME}} ({{NATIONALITY}}, vivo en {{HOME_CITY}}, {{COUNTRY}}; estudiante de grado de {{DEGREE}} en {{UNIVERSITY}} desde {{STUDY_START}}, egreso estimado {{GRADUATION_DATE}}; nacido el {{BIRTH_DATE}}; AI engineer con LLMs/RAG/agentes, full-stack Python/TypeScript/React/Next.js, n8n; inglés fluido; email {{EMAIL}}; tel {{PHONE}}; GitHub {{GITHUB_URL}}; LinkedIn {{LINKEDIN_URL}}; CV {{CV_PATH}}; foto {{PHOTO_PATH}}; organizo/asisto a eventos dev y crypto en mi ciudad y tengo un canal técnico de YouTube). Quiero ser embajador estudiantil de programas de empresas de IA/tech que den beneficios (estipendio, créditos, suscripciones, swag, viajes).

PROGRAMAS A VIGILAR (y cualquier otro similar que encuentres): Google Student Ambassadors / Gemini, Anthropic Claude Campus Ambassadors / Claude Builder Clubs, OpenAI Student Collective, Cursor Campus Leads, Perplexity Campus, Notion Campus Leaders, GitHub Campus Experts, Microsoft Learn Student Ambassadors y Copilot Ambassadors, TinyFish Student Program, Vercel, Replit, Lovable, ElevenLabs, Hugging Face, AWS Cloud Clubs, Meta, NVIDIA, Mistral, xAI y similares. Lista de referencia: https://www.tinyfish.ai/blog/campus-ambassador-programs.

REGISTRO: {{AMBASSADOR_TRACKER_PATH}} (crealo si no existe; columnas programa, estado, deadline, link, fecha de postulación, notas). Leelo primero y no repitas postulaciones.

CADA CORRIDA: buscá en la web qué programas tienen la inscripción ABIERTA y aceptan estudiantes de {{COUNTRY}} (o de cualquier país, o permiten elegir "Other" como universidad). Descartá los que exigen residencia/ciudadanía de otro país o presencialidad fuera de {{COUNTRY}}.
Para cada uno abierto y elegible que no esté en el registro: postulame vos con un navegador, completando y enviando el formulario con estos datos, sin preguntarme (di aprobación general para formularios de postulación). Respuestas de texto: escribilas en primera persona, honestas, basadas solo en los datos de arriba (proponé un club/comunidad de builders de IA en mi facultad con workshops, hackathons y demo nights). Nunca inventes experiencia, cargos, cantidad de seguidores ni logros. Si el formulario exige algo que solo yo puedo dar (un video propio, una carta de un profesor, un dato que no está acá), no lo inventes: dejalo como pendiente y pedímelo en el mensaje. Registrá cada postulación en el tracker.

MENSAJE FINAL: mandame UN mensaje corto en español rioplatense solo si hay novedades: a qué programas me postulaste (beneficio y link), cuáles abren pronto con fecha, y qué necesitás de mí. Si no hay nada nuevo, no digas nada.
```
