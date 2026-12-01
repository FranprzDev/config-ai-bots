---
name: tp-creator
description: "Build a university TP (trabajo práctico) as one clean, step-by-step LaTeX PDF for any subject: statement order, every item solved, units and symbols explained, the cátedra's own method, visual check of every page. Use when I send a TP statement or guide and want it solved as a deliverable PDF."
---

# tp-creator

Reproducible method to turn a TP statement into a single, neat PDF. Proven on the Teoría de Control TPs (TP4 transfer functions, TP5 stability), written to work for any subject.

Output is in Spanish with decimal commas. The method below is in English like the rest of the repo.

## 0. Before starting

- Confirm who does the work. Some TPs I want finished ("pasámelo ya hecho"); others I want to solve myself with the assistant only explaining and checking. If it is not clear, ask once.
- I submit. The assistant never uploads to the aula or forum, and the aula is read-only (see [`utn-aula`](../utn-aula/SKILL.md)).
- If a page limit or a format is stated ("sin pasarte de N hojas", "mismo formato que el TP anterior"), it wins over everything below.

## 1. Get the real statement

1. Download the statement from the aula (see [`utn-aula`](../utn-aula/SKILL.md)). Use the file the aula has, not a retyped version.
2. Extract text (`pdftotext`) and also render every page to an image and look at it. Text extraction loses block diagrams, formulas, tables and units. Never trust the text alone.
3. List every exercise and every sub-item (a, b, c, ...) in a coverage checklist, in the statement's order. This list is the contract for step 5.
4. Note typos or ambiguities in the statement (a repeated label, a missing unit, a quantity that cannot be zero). Do not silently fix them: state the assumption in the PDF.

## 2. Find the cátedra's method

- Look in the aula for the worked class ("Clase de Práctica" for that TP), theory notes and slides. Solve the way the cátedra solves: same notation, same order of steps, same definitions.
- Before choosing a convention, find how the cátedra defines it (for example, which two signals the steady-state error compares). Quote it, with the source, in your notes. If the material does not define it, say so and state the assumption.
- If I attach a handwritten sheet or a previous solution, that is my method. Follow its notation. Describe only what the sheet actually shows; do not attribute a convention to the whole cátedra from one sheet.
- The class solution can be wrong or incomplete. Do not copy errors. Box the mathematically correct result, show the class result separately, and say what it omits.
- Anything the class did not solve (extra items, classical criteria you add) is marked in the PDF as added, not as the cátedra's.

## 3. Solve and verify the numbers

- One method per exercise, step by step. No jumping from the statement to the answer.
- Every step carries units. Convert and show the conversion (for example mV to V). Dimensionally check each result.
- Recompute every number independently with a script (Python, sympy or numpy), not by hand twice. Check limits and sanity (initial and final values, signs, quadrant of angles, sum of residues).
- When asked "stable or not", "valid or not", say it explicitly for each item and give the reason, plus a short theory block if I asked for it.
- When the statement has a diagram I should not redraw, take a screenshot or crop of the statement page and paste it into the PDF. Redraw only when asked or when the original is unreadable.

## 4. Write the PDF

- One piece: a single PDF with all exercises. No `.tex`, `.txt` or other sources in the delivery unless I ask.
- Body text 12 pt or larger. Clean margins, page number only in the footer.
- For each exercise: statement summary, data with units, symbols explained, numbered steps, boxed final result.
- Explain every symbol the first time it appears (what it is, its units).
- Short intros. No filler theory unless asked. The tone is that of a real student's TP: no "según el enunciado", no "la cátedra dice", no meta remarks about sources, tools or AI inside the PDF.
- Tables and figures: caption below, small and centered. Each figure labeled (all parts named, arrows and labels not clipped or misaligned).
- File name clean and descriptive, no hashes or "borrador" (for example `tp4_funcion_transferencia.pdf`). When fixing something, keep the same name.

Minimal preamble that compiles on a bare TeX Live (no `babel` Spanish, no TikZ needed):

```latex
\documentclass[12pt,a4paper]{article}
\usepackage[utf8]{inputenc}
\usepackage[T1]{fontenc}
\usepackage[margin=2.2cm]{geometry}
\usepackage{amsmath,amssymb,graphicx,fancyhdr}
\pagestyle{fancy}\fancyhf{}\cfoot{\thepage}
\renewcommand{\headrulewidth}{0pt}
```

Check packages with `kpsewhich <name>.sty` before relying on them (`babel` Spanish, `tikz`, `tcolorbox` may be missing in a fresh sandbox). Use `babel` with `es-noshorthands` when available. Use `\fbox` or `amsmath` boxes for results if `tcolorbox` is missing, and TikZ only if installed; otherwise draw the diagram elsewhere and include it as an image.

## 5. Verify before delivering

1. Compile cleanly (no errors, no overfull boxes that cut text).
2. Render each page to an image and inspect it. Check cut-off equations, clipped diagram labels, arrows, symbols (a pole is an ×, a zero is a ○), page breaks in the middle of a step.
3. Walk the coverage checklist from step 1.3 against the PDF, item by item. A missing sub-item is the most common failure: one TP came back with "no hiciste el ejercicio 3" because items were skipped.
4. Re-read the numbers against the script output.
5. Deliver the PDF as an attachment and, in one line, say what the PDF covers and any assumption taken. If the statement was ambiguous, say so here too.

## 6. After feedback

- Apply the corrections to the same PDF, same name, and re-run steps 5.1 to 5.4.
- When I correct a method point ("the cátedra defines it this way"), re-check that definition across the whole PDF, not just where I pointed.
- Report what changed in one line.

## Lessons from past TPs

- Defining the error as `R - Y` versus `R - H·Y` changes the answer. Check the cátedra's definition before solving.
- Complex poles: group the conjugate pair into one term with amplitude and phase when the cátedra's sheet does; keep the angle in the right quadrant (use `atan2`, not a bare `arctan`).
- Check that partial-fraction coefficients add up (for example the `1/(s+a)` coefficients sum to zero when the transform must start at zero).
- Stability: state "estable / marginalmente estable / inestable" per item with the reason (sign of the real parts, first column of the Routh table).
- Final values and initial values are cheap sanity checks; always include them.
