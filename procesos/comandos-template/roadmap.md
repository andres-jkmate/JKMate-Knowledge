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

Creá el archivo con un encabezado breve (objetivo del roadmap, 2-3 líneas: qué se está planificando y por qué) y la primera o primeras fases, siguiendo el formato de abajo.

## Si `docs/roadmap.md` ya existe

Agregá las fases nuevas **al final** del archivo, numeradas de forma correlativa (`Fase N` siguiente al número entero más alto ya usado). Nunca:

- Insertes una fase nueva en medio del documento.
- Renumeres una fase existente.
- Reescribas o borres el contenido (título, ítems, dependencias) de una fase cuya spec asociada ya esté en estado `Completado` — si el pedido del usuario está relacionado con una fase ya resuelta, es una fase **nueva** que depende de esa, no una edición de la vieja.

Fases sin spec todavía (`Spec: _Pendiente de crear_`), o con spec en `Borrador`/`En revisión`/`Aprobado`, sí se pueden ajustar en redacción (título, ítems, dependencias) si el pedido lo amerita explícitamente — no están "cerradas" hasta que su spec esté `Completado`.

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

## Si el pedido es ambiguo

Si no queda claro si el pedido es (a) agregar fases nuevas, (b) dividir una fase existente, o (c) ajustar la redacción de una fase todavía no cerrada, preguntá antes de escribir nada.

## Al terminar

Si `docs/INDEX.md` todavía no tiene una entrada que apunte a `docs/roadmap.md`, agregala.

Mostrá qué fase(s) se agregaron o dividieron, y recordá que cada fase nueva se implementa creando su spec con `/spec` cuando arranque el trabajo sobre ella.
