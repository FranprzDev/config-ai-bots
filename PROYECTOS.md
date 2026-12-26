# Proyectos actuales (actualizado al 26/12/2026)

Descriptos a nivel público; los detalles privados (clientes, leads, montos, procesos de selección) no van acá.

> Patrón que se repite: **MCP-first**. Muchos productos míos se exponen como servidor MCP para que cualquier agente (ChatGPT, Claude, Codex, OpenCode…) los use, con una landing o web mínima en vez de un frontend de app completo. Ver `FLUJOS.md` §6.

## 1. Concurso de visualización de datos — video «¿Dónde arde Argentina?»
- Video de ≤ 60 s, categoría *Historia visual*, para un concurso nacional universitario de visualización con datos abiertos. Se presenta con seudónimo.
- Tema: incendios en la Argentina. Datos: focos de calor satelitales (NASA FIRMS VIIRS), área quemada (MODIS MCD64A1), imágenes Sentinel-2, dataset oficial de causas del Ministerio de Ambiente, límites INDEC/IGN.
- Métrica principal de área: "superficie que ardió al menos una vez, 2012–2025" (cada píxel cuenta una vez).
- Estado: **presentado el 14/10/2026**; fallo previsto la semana del 16/11/2026.
- Código: [github.com/FranprzDev/donde-arde-argentina](https://github.com/FranprzDev/donde-arde-argentina) (pipeline de datos + harness de video 100% Rust con fframes, `harness-rs/`). Sin videos ni datos pesados commiteados.

## 2. Turnero web para escribanías de Tucumán
- Producto propio: turnos online (firma, entrega de documentación, estado del trámite), panel para el escribano, simulación de bot de WhatsApp. A futuro: CRM + lectura de documentos con IA.
- Validación con demos personalizadas por escribanía (URL privada no adivinable, `noindex`) + campaña de cold email con follow-ups.
- Stack: Astro (estático, TypeScript), Vitest + Playwright, Netlify con deploy automático. Repo público [FranprzDev/escribanias](https://github.com/FranprzDev/escribanias) con datos de ejemplo inventados.
- Estado: la campaña de validación corrió del 13 al 16 de octubre de 2026; sin siguiente fase definida.

## 3. Búsqueda laboral
- Activa. Roles de AI Engineer, AI Product Engineer, Forward Deployed Engineer, Full-Stack, Backend y Frontend (remoto desde Argentina, horario de EE. UU. y Europa; startups de IA, fintech, SaaS; también roles IT en Tucumán y oportunidades en Europa con sponsorship, sobre todo después de diciembre 2027).
- CVs base: [franprz.vercel.app/cv](https://franprz.vercel.app/cv) (Applied AI, FDE, Backend, Frontend, Fullstack; EN y ES), más un CV de una página a medida por aviso. Ver `PERFIL.md`, `FLUJOS.md` §1, `INSIGHTS.md` §2, [`skills/tailored-cv-apply`](skills/tailored-cv-apply/SKILL.md) y [`skills/direct-applications-from-posts`](skills/direct-applications-from-posts/SKILL.md).
- Sprint intensivo FDE + IA: 25–31 de diciembre de 2026.

## 4. Automatizaciones freelance
- Sistemas de automatización para pymes y estudios profesionales con n8n, agentes de IA, Supabase/Postgres e integraciones con Google Workspace y WhatsApp.
- **Caso real en producción**: sistema de vencimientos impositivos para un estudio contable (repo privado del cliente; nov. 2025–ago. 2026, soporte en curso): Next.js, Node.js, PostgreSQL, APIs de Google Workspace y Docker. Calendario de vencimientos, flujo de aprobaciones con devoluciones y bloqueo de entidades, historial de cambios, PDFs mensuales, borradores en Gmail vía OAuth (scopes mínimos documentados), deploy con Docker Compose en un VPS. Lo desarrollo junto a un socio. En ese repo **ningún PR se mergea sin mi OK explícito** (dejo un reporte de pruebas en el PR y espero). Nunca nombrar al cliente.
- **Nota de arquitectura** (plataforma de vencimientos): la vista de vencimientos lee los responsables del cliente **en vivo** desde la asignación actual de responsables (igual que Clientes), no desde el snapshot guardado en el vencimiento.
- **RepuestoShop** (e-commerce de autopartes, Argentina, dic. 2025–oct. 2026): asistente multi-agente en producción con LangGraph y CRM interno; más de 50 leads por día.
- **Producto para un restaurante**: frontend Next.js y backend TypeScript.
- Propuestas freelance (oct. 2026): agente de voz con IA para atención telefónica, agente de prospección B2B con IA, y una web freelance. Términos en `REGLAS.md` §2b.

## 5. Proofy (hackathon web3)
- Escrow en Solana con pagos por hitos: cada hito se libera cuando el código entregado pasa chequeos estáticos y tests dinámicos. Prototipo en devnet, no listo para producción. Hecho con un co-creador.
- Repo: [github.com/FranprzDev/Proofy](https://github.com/FranprzDev/Proofy) · Demo: [proofyai.vercel.app](https://proofyai.vercel.app)

## 6. AdHorarium
- Planificador académico para carreras de la UTN (trabajo del Seminario Integrador): Next.js, Neon Postgres + Drizzle, Auth.js (email + contraseña, Google como opción secundaria), panel de admin con importación de horarios oficiales (plan 2023 de Sistemas cargado; planes 2008 y 2023 nunca se mezclan).
- Entregado: documentación formal en español (habilitación de trabajo final + manual de usuario, en PDF) y deck web para la presentación oral ([adhorarium-slides](https://github.com/FranprzDev/adhorarium-slides)).
- Repo: [github.com/FranprzDev/AdHorarium](https://github.com/FranprzDev/AdHorarium) · App: [adhorarium.vercel.app](https://adhorarium.vercel.app)

## 7. ScopeProfit
- Copiloto de alcance para freelancers: idea desordenada del cliente → brief versionado (entrevista por rondas de preguntas, glosario y decisiones, estilo *grill with docs*) → documento de propuesta (PDF/DOCX). Sin cotización ni precios: fuera de alcance.
- MCP-first: servidor MCP (Streamable HTTP + stdio, API keys y OAuth 2.1 para ChatGPT) + landing, sin frontend de app.
- Estado: activo en **NestJS/TypeScript** con el runtime MCP migrado a **xmcp** (la reescritura a FastAPI quedó descartada y el bot de Telegram se eliminó); landing en rediseño. Repo: [FranprzDev/ScopeProfit](https://github.com/FranprzDev/ScopeProfit).

## 8. Presu
- App de ChatGPT (servidor MCP): una persona con una idea de producto la convierte en un alcance claro mediante *grilling with docs*; al final genera un PDF con alcance y cotización. Proyectos guardables, créditos gratuitos, pagos de créditos extra solo en testnet.
- Estado: en desarrollo; plugin todavía no publicado. Video intro 720p para C-levels en borrador. Repo: [FranprzDev/presu](https://github.com/FranprzDev/presu).

## 9. Reelsmith (harness de videos promocionales → MCP)
- Servidor MCP en un único binario Rust (`rmcp`, stdio) que convierte una carpeta de clips en videos promocionales verticales: lista clips, escribe el brief, renderiza preview 360p, borrador 720p y final 1080p, y hace QA (duración, −14 LUFS, true peak, frames negros). Herramienta `animate_svg` (SVG → `.mov` con alpha para intros/end cards). Encoder por hardware autodetectado (NVENC/AMF/QSV/VAAPI/VideoToolbox → x264). Subtítulos quemados apagados por defecto (exporta SRT).
- Pensado para un cliente que hace promos de servidores de Minecraft y corre todo local en su PC con GPU. Pendiente: medir tiempos reales en esa GPU.
- Decisión: **no generar videos sueltos a mano**; mejorar el harness/producto. Repo: [FranprzDev/reelsmith](https://github.com/FranprzDev/reelsmith).

## 10. Canal de YouTube sobre algoritmos heurísticos
- Shorts técnicos en inglés sobre heurísticas y metaheurísticas (A*, recocido simulado, genéticos, tabú…) y la serie "Is AI just an LLM?". Hechos con fframes (Rust); cada número en pantalla sale de correr el algoritmo de verdad. 15 Shorts públicos a mediados de octubre de 2026.
- Lo que mejor funcionó al principio (muestra chica): comparaciones "X vs Y" y hooks contraintuitivos; deep dives sobre el tema con mejor retención.
- Si no elijo tema, se usa directamente el siguiente sugerido (próximo sugerido: Ant Colony Optimization).

## 11. Portfolio + servidor MCP
- [franprz.vercel.app](https://franprz.vercel.app) (repo [FranprzDev/Me](https://github.com/FranprzDev/Me)): Next.js 16, React 19, Tailwind v4, Motion, React Three Fiber; bilingüe ES/EN; SEO y JSON-LD; CV en PDF generado desde los mismos datos.
- `/api/mcp`: servidor MCP público, sin estado y de solo lectura (perfil, experiencia, proyectos, contacto) para que un agente de IA pueda "contratarme". Portfolio y servidor MCP se presentan como **dos cosas distintas**.
- Video promocional del portfolio (v5, 1080p) terminado; post de lanzamiento en LinkedIn en borrador (tono natural, que no suene a IA).

## 12. UTN-MCP
- Servidor MCP **no oficial** de la UTN: el agente busca y lee material del aula virtual y, con confirmación, publica en foros o entrega tareas. Local (stdio) o HTTP con OAuth. Repo: [FranprzDev/utn-mcp](https://github.com/FranprzDev/utn-mcp).

## 13. GeoArg
- MCP de geodatos públicos de Argentina: descubre capas WFS, WMS y ArcGIS REST, consulta datos y geocodifica. HTTP público y stdio local, solo lectura. Antes se llamaba GeoTucumán. Repo: [FranprzDev/geoarg](https://github.com/FranprzDev/geoarg).

## 14. talent-mcp
- Búsqueda de personas sobre fuentes abiertas: un perfil en lenguaje natural → personas con cargo, organización, país y el registro público que respalda cada una. Servidor MCP, sin keys. Repo: [FranprzDev/talent-mcp](https://github.com/FranprzDev/talent-mcp).
- Postulaciones a grants OSS (25/12/2026): Claude for Open Source, Codex for Open Source, Exa for Open Source.

## 15. ohp-programming-lab
- Experimento y paper de *Output Head Patching*: readout de ridge reconstruido y un demostrador de parche de dos filas en la cabeza de salida. Repo: [FranprzDev/ohp-programming-lab](https://github.com/FranprzDev/ohp-programming-lab).

## 16. Benchmark de extracción de ventanas de fechas en español
- Benchmark de LLMs para extraer ventanas de fechas desde texto en español.

## 17. Árbol genealógico
- Repo público: [FranprzDev/arbol-genealogico](https://github.com/FranprzDev/arbol-genealogico). PR #1 mergeado a `main`: `datos.json` + visor offline `arbol.html`, sembrado solo con el nodo raíz, a la espera de datos familiares. Todavía no está desplegado online.
- Regla de evidencia: nunca inventar parientes, fechas ni vínculos. Cada hecho tiene que estar respaldado por una fuente verificada o por un dato explícito de la familia. En este repo público no van nombres, fechas ni datos de familiares.

## 18. Contribuciones open source
118 PRs mergeados en repos de terceros en los últimos 12 meses (al 25/12/2026). No va en el CV. GitHub Sponsors activo en mi perfil.

| Repo | PRs mergeados |
|---|---|
| `Fundacion-Lideres-de-Ansenuza/FLA-Web` | 68 |
| `agentrail-co/software-factory` | 13 |
| `statelyai/xstate` | 7 |
| `nialvape/utn-mcp` | 7 |
| `Wox-launcher/Wox` | 5 |
| `shakenfist/shakenfist` | 4 |
| `Marshal-GG/seeitfail` | 3 |
| `langchain-ai/docs` | 2 |
| `nlohmann/json` | 2 |
| `CapSoftware/Cap` | 2 |
| `disgoorg/disgo` | 1 |
| `shakenfist/client-python-k3s` | 1 |
| `c-ares/c-ares` | 1 |
| `json-c/json-c` | 1 |
| `google/nsjail` | 1 |

### Google Open Source Security Patch Rewards
Programa: [bughunters.google.com/open-source-security/patch-rewards](https://bughunters.google.com/open-source-security/patch-rewards). Elegibilidad: 1 mes después del merge.

| PR | Merge | Elegible desde |
|---|---|---|
| [c-ares/c-ares#1413](https://github.com/c-ares/c-ares/pull/1413) | 2026-11-29 | 2026-12-29 |
| [google/nsjail#388](https://github.com/google/nsjail/pull/388) | 2026-12-04 | 2027-01-04 |
| [json-c/json-c#1004](https://github.com/json-c/json-c/pull/1004) | 2026-12-12 | 2027-01-12 |
| [nlohmann/json#6261](https://github.com/nlohmann/json/pull/6261) | 2026-12-19 | 2027-01-19 |
| [nlohmann/json#6264](https://github.com/nlohmann/json/pull/6264) | 2026-12-23 | 2027-01-23 |

### Fork PRs listos para upstream
- [FranprzDev/Cap#1](https://github.com/FranprzDev/Cap/pull/1): corrige `CapSoftware/Cap#4882` (descartar tareas prefetched canceladas antes de renderizar). Listo para abrir upstream.
- [FranprzDev/c-ares#1](https://github.com/FranprzDev/c-ares/pull/1): hardening de frames DNS-over-TCP de longitud cero, devolviendo `ARES_EBADRESP`. Listo para abrir upstream.
