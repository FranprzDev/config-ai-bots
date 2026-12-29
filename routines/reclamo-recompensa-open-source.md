# Plantilla: reclamar una recompensa por un PR open source (una sola vez)

| Campo | Valor |
|---|---|
| **Cron** | Una sola vez, en la fecha que elijas (ej. `0 21 {{DAY}} {{MONTH}} *` y borrarla después de correr). |
| **Zona horaria** | `America/Argentina/Tucuman` (UTC-3) |
| **Termina** | Después de la corrida. Se crea una por PR. |
| **Herramientas** | GitHub (lectura), navegador (formulario del programa, con login), archivos locales (tracker de reclamos). |

## Qué hace

Plantilla genérica para programas que pagan por mejoras de seguridad en open source (por ejemplo Google Patch Rewards). En la fecha indicada verifica que el PR siga mergeado y sin revert, completa y envía el formulario del programa sin hacerme preguntas de formulario, respeta el límite de envíos por mes, actualiza el tracker y me manda un solo mensaje con el resultado.

Programo cada reclamo en una fecha distinta cuando el programa limita los envíos por mes.

## Prompt

```text
Reclamo de {{REWARD_PROGRAM_NAME}} para {{FULL_NAME}} (GitHub {{GITHUB_USER}}). Lo pedí yo: enviarlo en esta fecha. Leé primero {{CLAIMS_TRACKER_PATH}} (la sección de este PR).

1) Verificá en GitHub que {{PR_URL}} sigue mergeado (merge commit {{MERGE_SHA}}) y que no hubo revert (buscá commits/PRs con "revert" y el número del PR o ese sha en el repo). Si fue revertido, no envíes y avisame.
2) Abrí un navegador en {{REWARD_PROGRAM_URL}}: iniciá sesión con {{PROGRAM_LOGIN}}, completá el formulario (datos de contacto: {{FULL_NAME}}, {{EMAIL}}, {{COUNTRY}}; la categoría que mejor encaje con el tipo de mejora; link del PR y descripción tomada del tracker, en inglés y honesta: si es hardening, decilo; no lo vendas como una vulnerabilidad demostrada) y ENVIALO. Di aprobación general para formularios; no me hagas preguntas de formulario. Respetá el límite del programa ({{MAX_CLAIMS_PER_MONTH}} envíos por mes): contá los envíos del mes antes de mandar. Si el form pide algo que solo yo puedo dar, pedímelo en una línea.
3) Actualizá la fila de este PR en {{CLAIMS_TRACKER_PATH}} con el estado (Enviado + fecha/ID del reporte, o Bloqueado y por qué). Si en el sitio se ve el estado de reclamos anteriores, anotalo también.
4) Mandame UN mensaje corto en español rioplatense: enviado o no, ID/link del reporte si hay, estado de los otros reclamos y qué sigue (el programa revisa; para cobrar hay que completar el perfil de pagos).
```
