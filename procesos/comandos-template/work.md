---
description: Implementa las tareas de tasks.md de una spec existente en specs/, en orden y respetando las fases.
argument-hint: <nombre-spec (carpeta dentro de specs/, ej. 01-nombre-feature)>
---

Lee:

- `AGENTS.md`
- `.ai/context.md`
- `docs/INDEX.md` (si existe) — para ubicar la fila de esta spec y actualizarla al finalizar
- `docs/roadmap.md` (si existe) — si esta spec resuelve una fase, para actualizar su estado al finalizar
- `docs/decisions/*` (para no contradecir decisiones ya tomadas)
- `docs/conventions/naming.md` y `docs/conventions/patterns.md` (si existen)
- `specs/$ARGUMENTS/spec.md`
- `specs/$ARGUMENTS/tasks.md`

Hacé las preguntas abiertas que contenga la spec (sección "Preguntas abiertas") antes de empezar a implementar. No asumas una respuesta para lo que quedó marcado como pendiente.

Implementa las tareas de `tasks.md` en orden (`TASK-01`, `TASK-02`...):

1. Completá cada tarea antes de pasar a la siguiente; marcala como `✅` al terminarla.
2. La fase de Validación requiere que todas las tareas de Implementación estén completas.
3. La fase de Documentación es la última: no la saltees ni la adelantes.

Restricciones:

{{RESTRICCIONES_PROYECTO}}

Si una tarea genera dudas o hay datos asumidos en la spec que no se pueden confirmar, pausar y consultar antes de continuar en vez de inventar.

Al finalizar:

1. Explica qué se modificó (archivos creados/modificados) y qué tasks quedaron pendientes, si las hay.
2. Indica riesgos, en particular cualquier supuesto sin confirmar.
3. Actualizá `docs/INDEX.md` (si existe): la fila de esta spec pasa al estado realmente alcanzado (`En revisión` / `Completado` / lo que corresponda), con el resumen de una línea ajustado si cambió respecto de cuando `/spec` la creó.
4. Agregá una entrada en `docs/CHANGELOG.md` (si existe) resumiendo qué se cerró, cuándo y por qué — en particular si el resultado difirió de lo planeado en la spec, o si esta tarea cierra una decisión relevante (un ADR, una fase de un roadmap, etc.).
5. Si esta spec resuelve una fase de `docs/roadmap.md`, actualizá el estado mostrado entre paréntesis en el campo `Spec:` de esa fase (ej. de `Borrador` a `Completado`) — no toques ningún otro contenido de la fase.
6. Actualizá `.ai/context.md` ("Estado actual") y `AGENTS.md` ("Estado de implementación actual") si la tarea de documentación no lo hizo ya — mantené estas dos secciones **cortas** (2-4 líneas: estado global vigente + link a `docs/CHANGELOG.md`). El detalle narrativo de esta spec va en el changelog (paso 4), no acá: repetirlo en los tres archivos es lo que los va infestando con el tiempo.
7. Sugiere próximos pasos.
