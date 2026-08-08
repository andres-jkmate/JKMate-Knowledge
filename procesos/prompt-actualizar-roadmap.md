Lee completamente `comandos-template/roadmap.md` (sección "Tabla resumen (`## Resumen`)" y su leyenda de estados) de JKMate-Knowledge, y `docs/roadmap.md` de este repositorio.

Tu tarea es agregar la tabla `## Resumen` a `docs/roadmap.md` de este repositorio, si todavía no la tiene. Este archivo puede ser anterior a que el comando `/roadmap` incorporara esa tabla, y necesita ponerse al día.

No modifiques el contenido de las fases ya escritas (título, ítems, `Depende de`, `Spec`): esta tarea solo agrega la tabla, no reescribe ni reordena nada existente.

1. Si `docs/roadmap.md` ya tiene una sección `## Resumen`, no hagas nada y avisame.
2. Si no la tiene, insertala justo debajo del encabezado del archivo, antes de la primera fase (`## Fase 1`).
3. Agregá una fila por cada fase (y por cada sub-fase, si existen `### Fase N.1`, `### Fase N.2`, etc.) ya presente en el archivo, con su título y el emoji de estado que corresponda según la leyenda de `comandos-template/roadmap.md`:
   - Si el campo `Spec` de la fase es `_Pendiente de crear_`: 🔴, salvo que su `Depende de` referencie otra fase que todavía no esté 🟢, en cuyo caso ⚫.
   - Si la spec ya existe, abrila (y su `tasks.md` asociado si lo tiene) para determinar el emoji real según el progreso descrito en la leyenda (🟡/🔵/🟠/🟢) — no asumas 🔴 por defecto si la spec ya está creada, verificá el estado real.
4. Mantené el mismo orden de las fases tal como aparecen en el archivo.

Al terminar, mostrame la tabla `## Resumen` generada.
