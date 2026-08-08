---
description: Crea o actualiza docs/roadmap.md con nuevas fases de planificación, sin tocar las fases ya resueltas.
argument-hint: <descripción de los pasos o fases a agregar/planificar>
---

Lee antes de escribir nada:

- `AGENTS.md`
- `.ai/context.md`
- `docs/roadmap.md` (si existe)
- `docs/INDEX.md` (para saber qué specs ya existen y en qué estado)
- `docs/decisions/*` (ADRs — no contradecir una decisión ya tomada)

El usuario pidió esto:

$ARGUMENTS

## Si `docs/roadmap.md` no existe

Creá el archivo con un encabezado breve (objetivo del roadmap, 2-3 líneas: qué se está planificando y por qué), la tabla `## Resumen` (ver abajo) y la primera o primeras fases, siguiendo el formato de abajo.

## Si `docs/roadmap.md` ya existe

Agregá las fases nuevas **al final** del archivo, numeradas de forma correlativa (`Fase N` siguiente al número entero más alto ya usado). Nunca:

- Insertes una fase nueva en medio del documento.
- Renumeres una fase existente.
- Reescribas o borres el contenido (título, ítems, dependencias) de una fase cuya spec asociada ya esté en estado `Completado` — si el pedido del usuario está relacionado con una fase ya resuelta, es una fase **nueva** que depende de esa, no una edición de la vieja.
- Reordenes filas de la tabla `## Resumen` o cambies a mano el emoji de una fila existente — ese estado lo calculan `/spec` y `/work`, no este comando (ver "Quién actualiza cada emoji" abajo).

Fases sin spec todavía (`Spec: _Pendiente de crear_`), o con spec en `Borrador`/`En revisión`/`Aprobado`, sí se pueden ajustar en redacción (título, ítems, dependencias) si el pedido lo amerita explícitamente — no están "cerradas" hasta que su spec esté `Completado`. Si cambiás el título de una fase, actualizá también la columna Título de su fila en `## Resumen`.

## Tabla resumen (`## Resumen`)

Justo debajo del encabezado del archivo, antes de la primera fase, va una tabla que permite ver el estado de todas las fases de un vistazo:

```markdown
## Resumen

| Fase | Título | Estado |
|------|--------|--------|
| Fase 1 | <título corto> | 🔴 |
```

### Leyenda de estados

| Emoji | Estado | Cuándo aplica |
|-------|--------|----------------|
| 🔴 | Sin iniciar | No existe spec para esta fase todavía (`Spec: _Pendiente de crear_`) |
| ⚫ | Bloqueada | El campo `Depende de` de la fase referencia otra fase que todavía no está `Completado`, y esta fase no arrancó |
| 🟡 | En progreso | Ya existe spec y `tasks.md`; las fases Análisis/Implementación de `tasks.md` no están 100% `✅` |
| 🔵 | Pendiente de validar | Implementación 100% `✅`; falta correr los tests `T-##` (fase Validación de `tasks.md`) |
| 🟠 | Documentación pendiente | Validación 100% `✅`; falta la fase Documentación de `tasks.md` |
| 🟢 | Terminado | La spec está en estado `Completado` |

### Quién actualiza cada emoji

Este comando (`/roadmap`) solo agrega la fila cuando crea una fase nueva, con el emoji inicial:

- ⚫ si el campo `Depende de` de la fase nueva referencia otra fase que todavía no esté `Completado`
- 🔴 en cualquier otro caso

El resto de las transiciones no las toca este comando: `/spec` pasa 🔴→🟡 al crear la spec de una fase; `/work` avanza 🟡→🔵→🟠→🟢 según el progreso de `tasks.md`, y desbloquea ⚫→🔴 las fases dependientes cuando la fase de la que dependían llega a 🟢.

## Formato de cada fase

```markdown
## Fase N — <título corto>

**Depende de:** Ninguna | Fase X, Fase Y
**Spec:** _Pendiente de crear_ | [specs/00NN-slug/](../specs/00NN-slug/spec.md) (<Estado real de la spec>)

<Descripción breve, 1-3 líneas: qué se busca con esta fase y por qué.>

1. <ítem verificable>
2. <ítem verificable>
```

El campo **Spec** lo completan y mantienen al día los comandos `/spec` (al crearla, la referencia acá) y `/work` (al terminar, actualiza el estado que se muestra entre paréntesis) — este comando no inventa ni asume el estado de una spec, solo la referencia si ya existe.

### Ítems verificables

Cada ítem numerado tiene que poder determinarse como cumplido o no. "Verificable" no significa necesariamente código o documento: puede ser una decisión tomada, una idea validada, o cualquier resultado intangible que solo un humano puede confirmar como logrado — con tal de que quede claro *qué* hay que confirmar. Evitá ítems vagos ("mejorar X", "investigar Y"); preferí formulaciones concretas:

- "Decisión tomada sobre X, con justificación registrada en un ADR."
- "Confirmado con el usuario que Y cubre el caso real."
- "Prototipo de Z corriendo con datos simulados."

## Dividir una fase en sub-fases

Si una fase todavía no tiene spec `Completado` y el pedido del usuario (o el desarrollo de la conversación) deja claro que necesita más de una spec para resolverse, dividila:

1. Dejá la fase original como encabezado, con una nota de una línea debajo: por qué se dividió y la fecha.
2. Creá subsecciones `### Fase N.1`, `### Fase N.2`, etc., cada una con su propio `Depende de` / `Spec` / ítems, siguiendo el mismo formato que una fase normal.
3. Redistribuí los ítems originales de la fase N entre las sub-fases — no los dupliques ni los dejes repetidos en la fase padre.
4. Cualquier otra fase que ya dependía de `Fase N` pasa a depender de la sub-fase correspondiente (o de todas, si el pedido lo requiere) — actualizá esas referencias.
5. En `## Resumen`, reemplazá la fila de `Fase N` por una fila por cada sub-fase (`Fase N.1`, `Fase N.2`...), con el mismo emoji que tenía la fase padre salvo que el nuevo `Depende de` de alguna sub-fase amerite recalcularlo (ver leyenda arriba).

## Si el pedido es ambiguo

Si no queda claro si el pedido es (a) agregar fases nuevas, (b) dividir una fase existente, o (c) ajustar la redacción de una fase todavía no cerrada, preguntá antes de escribir nada.

## Al terminar

Si `docs/INDEX.md` todavía no tiene una entrada que apunte a `docs/roadmap.md`, agregala.

Mostrá qué fase(s) se agregaron o dividieron, y recordá que cada fase nueva se implementa creando su spec con `/spec` cuando arranque el trabajo sobre ella.
