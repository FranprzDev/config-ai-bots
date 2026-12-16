---
name: engram
description: "Mapa de grafo por repo antes de la primera tool call: `engram pack` devuelve las 3-6 ubicaciones más probables (archivo:líneas) para la tarea, y `engram find/impact/why` responden por un símbolo puntual sin grepear. Usarlo como primer paso en cualquier repo donde se vaya a buscar o tocar código."
---

# Engram: primer paso en cualquier repo

Engram es de ManojRakshu (MIT). Esta carpeta lo instala con los adapters de Go y Rust y el wrapper.

## Qué bajar

Los cuatro archivos de `skills/engram/`, todos a la misma carpeta:

- `install.sh`
- `SKILL.md`
- `bin/engram` (`install.sh` hace `cp` de este archivo: sin él el comando queda vacío)
- `patches/0001-go-rust-adapters.patch`

## Instalar

1. Instalar una vez: `sh install.sh` (o `sh <ruta>/install.sh`) desde la raíz del repo que querés indexar. Baja Engram a `~/.engram/app`, aplica el parche si falta, deja `engram` en `~/.local/bin` e indexa el repo.
2. Antes de grepear: `engram pack --compact "<la tarea, en palabras del usuario>"`. Son ~200-400 tokens: archivo:líneas, quién llama a quién y los tests que tocan esa zona.
3. Símbolo puntual: `engram find <nombre>` (definición + callers + callees), `engram impact <path>` (blast radius + tests), `engram why <path>` (historia, quién lo conoce, sesiones previas).
4. Después de leer o editar, avisale al grafo (memoria entre sesiones): `echo '{"session_id":"S","hook_event_name":"PostToolUse","tool_name":"Read","tool_input":{"file_path":"..."},"cwd":"'"$PWD"'"}' | ENGRAM_AGENT=<agente> engram hook`. Igual con `Edit`; `UserPromptSubmit` devuelve el mapa por stdout y `Stop` cierra la sesión.
5. Si el repo cambió mucho: `engram index` (incremental por hash) o `engram index --fresh`.

## Límites, medidos en dic 2026 (Cap 4.630 archivos, utn-mcp 87)

- Gana cuando el síntoma apunta a una feature concreta: en Cap, en las tareas donde acertó el archivo, 23.306 → 3.120 tokens de entrada (−87%) y 14 → 4 tool calls (−71%).
- **No conviene en repos chicos** (<200 archivos): grepear es más barato que pagar el mapa; en utn-mcp el total fue +12% tokens y +84% tool calls.
- Cuando no acierta el archivo cuesta ~1% más de tokens y ~70% más de calls: si el mapa no menciona nada de lo que esperás, seguí con `rg`.
- Lenguajes indexados: TS/TSX/JS, Python, Go y Rust. Cualquier otro queda afuera del grafo (no aparece, no rompe).
- La memoria por agente necesita el paso 4; sin eso el grafo es solo de código.
