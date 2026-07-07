---
description: Implementa las tareas de tasks.md de una spec existente en specs/, en orden y respetando las fases.
argument-hint: <nombre-spec (carpeta dentro de specs/, ej. 01-nombre-feature)>
---

Lee:

- `AGENTS.md`
- `.ai/context.md`
- `docs/decisions/*` (para no contradecir decisiones ya tomadas)
- `docs/conventions/naming.md` y `docs/conventions/patterns.md` (si existen)
- `specs/$ARGUMENTS/spec.md`
- `specs/$ARGUMENTS/tasks.md`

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
3. Actualizá `.ai/context.md` ("Estado actual") y `AGENTS.md` ("Estado de implementación actual") si la tarea de documentación no lo hizo ya.
4. Sugiere próximos pasos.
