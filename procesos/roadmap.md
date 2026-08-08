# Roadmap de mejoras al proceso SDD

Este documento planifica mejoras al propio proceso de JKMate-Knowledge (la metodología que usan los 10 repos satélite), no a un producto. Cada fase se implementa creando su spec con `/spec` en el repo que corresponda (varias tocan el propio hub) cuando arranca el trabajo sobre ella.

## Resumen

_Leyenda de emojis en [`comandos-template/roadmap.md`](comandos-template/roadmap.md#leyenda-de-estados)._

| Fase | Título | Estado |
|------|--------|--------|
| Fase 1 | Cierre obligatorio del loop spec → documentación viva | 🔴 |
| Fase 2 | Escenarios WHEN/THEN en los Requerimientos funcionales | 🔴 |
| Fase 3 | Lint mínimo de specs antes de `Aprobado` | ⚫ |
| Fase 4 | Sincronización automática de `spec-template.md` a los satélites | 🔴 |
| Fase 5 | Chequeo de deriva hub ↔ satélites | ⚫ |

## Fase 1 — Cierre obligatorio del loop spec → documentación viva

**Depende de:** Ninguna
**Spec:** _Pendiente de crear_

Hoy la fase Documentación de `tasks.md` sugiere actualizar `docs/features/<modulo>.md` "si corresponde" al cerrar una spec, pero es opcional y queda a criterio de quien implementa. El resultado es que `docs/features/` puede quedar desactualizado respecto a specs ya `Completado`, y no hay una única fuente confiable de "qué hace el sistema hoy".

1. `procesos/comandos-template/spec.md` y `work.md` actualizados: la fase Documentación de `tasks.md` exige explícitamente reflejar cada RF-XX de la spec en `docs/features/<modulo>.md` del proyecto, no como sugerencia sino como tarea obligatoria con su propio `TASK-##`.
2. `procesos/flujo-specs.md` actualizado: el estado `Completado` de una spec requiere que `docs/features/` ya refleje sus RF-XX, no solo que el código y los tests estén hechos.
3. Confirmado con al menos un dev senior que la redacción no genera ambigüedad sobre cuándo aplica (ej. specs que no tocan comportamiento observable, como refactors internos).

## Fase 2 — Escenarios WHEN/THEN en los Requerimientos funcionales

**Depende de:** Ninguna
**Spec:** _Pendiente de crear_

Los RF-XX de `spec-template.md` son hoy texto libre en una tabla, sin una forma estándar de expresar el caso concreto que dispara el comportamiento. Los Tests esperados (`T-##`) se redactan aparte, sin trazabilidad directa al requerimiento que verifican.

1. `spec-template.md` actualizado: cada RF-XX admite un sub-bloque opcional de escenario (condición concreta → resultado esperado), en formato consistente en toda la plantilla.
2. `procesos/comandos-template/spec.md` actualizado: instruye a redactar el escenario cuando el requerimiento lo amerite (comportamiento con condición/resultado claros) y a derivar el `T-##` correspondiente directamente de ese escenario.
3. Al menos 2 specs nuevas usan el formato y un dev senior confirma que mejora la trazabilidad requerimiento → test respecto al formato anterior.

## Fase 3 — Lint mínimo de specs antes de `Aprobado`

**Depende de:** Fase 2 (el lint debe validar el formato de escenario si ya se adoptó)
**Spec:** _Pendiente de crear_

No hay ninguna verificación automática de que un `spec.md` tenga todas las secciones obligatorias, IDs correlativos (`RF-01`, `RF-02`...) o que no queden Preguntas abiertas sin resolver. Hoy esto depende enteramente de que el revisor humano lo note en el PR.

1. Script o comando (`/spec-check` o script standalone en `procesos/`) que valida: secciones obligatorias presentes, IDs correlativos sin huecos ni duplicados, y cero checkboxes `- [ ]` sin marcar en Preguntas abiertas.
2. `procesos/flujo-specs.md` actualizado: el paso de Review referencia este chequeo como condición previa a aprobar (no reemplaza la revisión humana, la complementa).
3. El chequeo corrido contra las specs ya existentes en al menos un repo satélite, con los resultados revisados (falsos positivos corregidos o documentados como excepción).

## Fase 4 — Sincronización automática de `spec-template.md` a los satélites

**Depende de:** Ninguna
**Spec:** _Pendiente de crear_

`spec-template.md` señala su propia limitación: cada proyecto tiene una copia literal en `specs/template/spec-template.md` que no se actualiza sola, y `render-commands.ps1` hoy solo sincroniza `.claude/commands/`. Si el hub cambia la plantilla, propagarla a los 10 repos es un paso manual que se puede olvidar.

1. `render-commands.ps1` extendido para copiar también `procesos/spec-template.md` a `specs/template/spec-template.md` de cada proyecto (individual y en modo `-Todos`), con el mismo mecanismo de diff/reporte que ya usa para los comandos.
2. `README.md` del hub actualizado en la sección "Cómo actualizar algo común a todos los proyectos" para reflejar que este paso ya no es manual.
3. Corrido `-Todos` al menos una vez contra los repos satélite reales y confirmado que las copias quedan idénticas al original del hub.

## Fase 5 — Chequeo de deriva hub ↔ satélites

**Depende de:** Fase 4 (necesita que la sincronización de `spec-template.md` ya esté resuelta para tener algo consistente contra qué comparar)
**Spec:** _Pendiente de crear_

Hoy no hay forma de saber, sin abrir cada uno de los 10 repos a mano, si `.claude/commands/` o `specs/template/spec-template.md` de un satélite quedaron desactualizados respecto al hub (por ejemplo, porque alguien editó el generado a mano o porque no se corrió el render después de un cambio).

1. Modo `-CheckDrift` en `render-commands.ps1` (o job de CI equivalente) que compara, por cada repo satélite conocido, el contenido generado esperado contra el real, y reporta divergencias sin modificar nada.
2. Corrido contra los repos satélite existentes al menos una vez, con las divergencias encontradas resueltas o documentadas.
3. Decisión tomada (y registrada acá o en un ADR del hub) sobre si este chequeo corre manualmente, en un cron, o como parte del checklist de PR — según lo que el equipo pueda sostener sin agregar fricción.
