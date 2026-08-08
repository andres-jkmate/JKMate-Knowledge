---
description: Implementa las tareas de tasks.md de una spec existente en specs/, en orden y respetando las fases.
argument-hint: <nombre-spec (carpeta dentro de specs/, ej. 01-nombre-feature)>
---

Lee:

- `AGENTS.md`
- `.ai/context.md`
- `docs/INDEX.md` (si existe) — para ubicar la fila de esta spec y actualizarla al finalizar; usalo también para identificar qué ADRs/convenciones son relevantes antes de abrirlas completas
- `docs/roadmap.md` (si existe) — si esta spec resuelve una fase, para actualizar su estado al finalizar
- `docs/decisions/*` — solo los ADRs que `docs/INDEX.md` (o la propia spec, sección Restricciones) señale como relacionados al dominio de esta tarea; si no hay forma de filtrar, abrí todos
- `docs/conventions/naming.md` y `docs/conventions/patterns.md` (si existen)
- `specs/$ARGUMENTS/spec.md`
- `specs/$ARGUMENTS/tasks.md`

Hacé las preguntas abiertas que contenga la spec (sección "Preguntas abiertas") antes de empezar a implementar. No asumas una respuesta para lo que quedó marcado como pendiente.

Implementa las tareas de `tasks.md` en orden (`TASK-01`, `TASK-02`...):

1. Completá cada tarea antes de pasar a la siguiente; marcala como `✅` al terminarla.
2. La fase de Validación requiere que todas las tareas de Implementación estén completas.
3. La fase de Documentación es la última: no la saltees ni la adelantes.
4. Para relevar archivos o código puntual, usá `Read`/`Grep` directo. Reservá subagentes (`Explore`, `general-purpose`) solo para exploración abierta del codebase sin un archivo objetivo claro — no para tareas donde ya sabés qué archivo abrir.
5. Si `tasks.md` tiene muchas tareas o abarca varias fases largas, considerá cerrar la sesión (o `/compact`) entre fases — por ejemplo, al terminar Implementación y antes de arrancar Validación — en vez de correr todo en una sola sesión continua.

Restricciones:

{{RESTRICCIONES_PROYECTO}}

Si una tarea genera dudas o hay datos asumidos en la spec que no se pueden confirmar, pausar y consultar antes de continuar en vez de inventar.

Al finalizar:

1. Explica qué se modificó (archivos creados/modificados) y qué tasks quedaron pendientes, si las hay.
2. Indica riesgos, en particular cualquier supuesto sin confirmar.
3. Actualizá `docs/INDEX.md` (si existe): la fila de esta spec pasa al estado realmente alcanzado (`En revisión` / `Completado` / lo que corresponda), con el resumen de una línea ajustado si cambió respecto de cuando `/spec` la creó.
4. Agregá una entrada en `docs/CHANGELOG.md` (si existe) resumiendo qué se cerró, cuándo y por qué — en particular si el resultado difirió de lo planeado en la spec, o si esta tarea cierra una decisión relevante (un ADR, una fase de un roadmap, etc.).
5. Si esta spec resuelve una fase de `docs/roadmap.md`:
   - Actualizá el estado mostrado entre paréntesis en el campo `Spec:` de esa fase (ej. de `Borrador` a `Completado`) — no toques ningún otro contenido de la fase.
   - Actualizá el emoji de esa fase en la tabla `## Resumen`, según qué tan completo está `tasks.md`:
     - 🟡 si las fases Análisis/Implementación todavía tienen tareas `☐`
     - 🔵 si Implementación está 100% `✅` pero Validación no
     - 🟠 si Validación está 100% `✅` pero Documentación no
     - 🟢 si las cuatro fases están 100% `✅` (spec en `Completado`)
   - Si el emoji queda en 🟢, revisá si alguna otra fase de `docs/roadmap.md` tiene `Depende de` apuntando a esta y está marcada ⚫: si ya no le queda ninguna otra dependencia pendiente, cambiala a 🔴 (desbloqueada, todavía sin spec) — nunca la avances directo a 🟡, esa transición es de `/spec`.
6. Actualizá `.ai/context.md` ("Estado actual") y `AGENTS.md` ("Estado de implementación actual") si la tarea de documentación no lo hizo ya — mantené estas dos secciones **cortas** (2-4 líneas: estado global vigente + link a `docs/CHANGELOG.md`). El detalle narrativo de esta spec va en el changelog (paso 4), no acá: repetirlo en los tres archivos es lo que los va infestando con el tiempo.
7. Sugiere próximos pasos.

**Antes de correr este comando:** si venís de otra tarea en la misma sesión (por ejemplo, de crear la spec con `/spec` en la misma corrida), abrí una sesión nueva (o `/clear`) — este comando implementa una spec puntual y no necesita el historial de cómo se redactó.
