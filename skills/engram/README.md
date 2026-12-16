# engram

Wrapper e instalador de [Engram](https://github.com/ManojRakshu/engram) (MIT, Manoj Rakshu) con dos adapters de lenguaje que Engram no trae: **Go** y **Rust**.

Engram indexa un repo en un grafo (FalkorDB embebido) y devuelve, antes de la primera tool call, un mapa de ~200-400 tokens con las ubicaciones más probables para la tarea. Esta carpeta (`skills/engram/` de [config-ai-bots](https://github.com/FranprzDev/config-ai-bots)) agrega lo necesario para usarlo en repos de Go y Rust, y deja el comando `engram` en el PATH.

## Instalar

Copiá los cuatro archivos de esta carpeta a una carpeta local (`install.sh`, `SKILL.md`, `bin/engram`, `patches/0001-go-rust-adapters.patch`) y corré el instalador desde la raíz del repo que querés indexar:

```sh
sh install.sh
```

Baja Engram a `~/.engram/app`, instala dependencias, aplica `patches/0001-go-rust-adapters.patch`, deja `~/.local/bin/engram` y indexa el repo donde lo corrés. Es idempotente: correrlo de nuevo hace `git pull` y saltea los parches ya aplicados. La base vive en `~/.engram/data` (no en el repo).

Requisitos: git, Node 22+, red la primera vez. La primera ejecución baja FalkorDB embebido (~18 MB, verificado por sha256 por Engram).

## Uso

```sh
engram pack --compact "el recorder del sdk pierde el estado al reiniciar"   # el mapa
engram find useWebRecorder            # definición, callers, callees
engram impact apps/web/lib/foo.ts     # blast radius + tests que lo tocan
engram why apps/web/lib/foo.ts        # historia, quién lo conoce, sesiones
engram index [--fresh]                # reindexar (incremental por hash)
```

Memoria entre sesiones (opcional): los eventos se mandan por stdin al handler de hooks, con `ENGRAM_AGENT` como nombre del agente.

```sh
echo '{"session_id":"s1","hook_event_name":"PostToolUse","tool_name":"Read","tool_input":{"file_path":"src/x.ts"},"cwd":"'"$PWD"'"}' | ENGRAM_AGENT=mi-agente engram hook
```

`UserPromptSubmit` devuelve el mapa por stdout, así que sirve para agentes que no son Claude Code ni clientes MCP.

## Los parches

`patches/0001-go-rust-adapters.patch` toca tres archivos de Engram:

- `src/indexer/languages.ts`: registra los adapters `go` y `rust` (usan `tree-sitter-go.wasm` y `tree-sitter-rust.wasm`, que ya vienen en `tree-sitter-wasms`), más un resolver de imports que matchea por directorio, que es como importa Go.
- `src/indexer/parse.ts`: símbolos de Go (`function_declaration`, `method_declaration` con receiver, `type_spec`), de Rust (`function_item`, `impl_item`, `struct_item`, `enum_item`, `trait_item`), imports (`import_spec`, `use_declaration`) y llamadas por `selector_expression` / `field_expression`.
- `src/indexer/index.ts`: reconoce `tests.rs` y `*_test.rs` como tests.

Además, el parser no indexa código de test de Rust (`#[cfg(test)]`, `#[test]`). Sin eso el mapa empeora de forma medible: las funciones de test de Rust tienen nombres largos en snake_case que coinciden con las palabras de la tarea y se comen el ranking. En Cap, con Rust indexado sin ese ajuste, el pack del bug del recorder devolvía tests de `desktop-gpui` en vez de `useWebRecorder.ts`; con el ajuste, `useWebRecorder.ts` volvió al primer lugar.

## Qué tan bien funciona (medido)

Método: harness propio sin LLM (`measure.py` de la medición original, mismo criterio para los dos lados: se corta cuando leyó el archivo objetivo y el símbolo está adentro). Sin mapa: `rg -n` por los términos de la tarea y ventanas de 120 líneas. Con mapa: un `engram pack --compact` y los rangos que cita. Tokens = chars/4; tool calls = cada rg/pack/read. 5 tareas por repo, síntoma en lenguaje natural.

| repo | archivos | tokens sin mapa | tokens con mapa | calls sin/con | acierta el archivo |
|---|---|---|---|---|---|
| Cap | 4.630 | 422.497 | 407.241 (−4%) | 34 / 38 | 2 de 5 |
| utn-mcp | 87 | 24.348 | 27.256 (+12%) | 19 / 35 | 1 de 5 |

En las tareas donde el mapa acertó el archivo: 23.306 → 3.120 tokens (−87%) y 14 → 4 calls (−71%) en Cap; 6.850 → 628 (−91%) en utn-mcp. Donde no acertó: +1% tokens y +70% calls (pagó el mapa y después el grep). Dos de los "no" fueron casi-aciertos: misma feature, otra capa del stack.

Conclusión: conviene en repos grandes y cuando el síntoma apunta a una feature concreta. En repos chicos no conviene. El número que publica Engram (−25% tokens, −29% tool calls) es con sesiones reales de Claude Code y sus hooks, que acá no están ejercitados.

## Licencia

Engram es MIT. Los parches de esta carpeta se distribuyen bajo la misma licencia; `install.sh` los aplica sobre un checkout propio, no redistribuye Engram.
