---
description: Genera spec.md y tasks.md para una funcionalidad nueva o una actualización, siguiendo la convención de specs/ del proyecto.
argument-hint: <descripción de la funcionalidad{{ARGUMENT_HINT_FASE}}>
---

Lee antes de escribir nada:

- `AGENTS.md`
- `.ai/context.md`
- `docs/INDEX.md` (si existe) — mapa rápido de qué hay en `docs/` y `specs/`; usalo para no releer todo antes de decidir qué abrir en detalle
- `docs/roadmap.md` (si existe) — ¿esta funcionalidad resuelve una fase ya planificada? Si es así, referenciala en el Contexto de la spec
- `docs/architecture/*` — solo los archivos que `docs/INDEX.md` señale como relevantes al dominio de esta funcionalidad; si no hay `INDEX.md`, abrí todos
- `docs/decisions/*` (ADRs — no contradecir una decisión ya tomada; si la funcionalidad toca una decisión pendiente, listarla en "Restricciones" o como pregunta abierta en vez de asumirla)
- `docs/conventions/naming.md` y `docs/conventions/patterns.md` (si existen)
- `docs/features/*` — igual criterio de filtro que `docs/architecture/*`: solo lo relevante según `docs/INDEX.md`, para no duplicar ni contradecir funcionalidad ya documentada
- `specs/template/spec-template.md` — **fuente primaria y suficiente** de la estructura y el nivel de detalle esperado; no requiere abrir specs previas para inferir el formato
- como máximo **2** specs ya creadas en `specs/` (las más recientes), solo si necesitás ver un ejemplo de redacción real sobre un caso concreto — no es obligatorio, y nunca escanees todas

{{PLAN_POR_FASES}}

El usuario pidió esto:

$ARGUMENTS

**Determiná el tipo de pedido:**

1. Descripción de funcionalidad nueva o actualización → deducí un **título breve** (pocas palabras, minúsculas, separado por guiones, ej. `retry-envio-email`). Si la descripción es ambigua o el título podría ser muy distinto según la interpretación, preguntá antes de continuar.
2. Si no queda claro qué se está pidiendo, preguntá antes de continuar.

Revisá `specs/` para el próximo número disponible. Genera:

```
specs/<numero>-<feature>/
├── spec.md
└── tasks.md
```

## spec.md

Usá como referencia estructural `specs/template/spec-template.md` — es la única fuente de verdad de la estructura; no la reconstruyas a partir de specs anteriores. Secciones esperadas, en orden:

1. Cabecera: `**Estado:** Borrador`, `**Fecha:**`, `**Autor:**`
2. **Contexto** — por qué existe, qué problema resuelve
3. **Objetivo** — una oración desde la perspectiva del usuario o del sistema
4. **Alcance** — tabla Incluido / Excluido
5. **Requerimientos funcionales** (`RF-01`, `RF-02`...) — uno por comportamiento verificable
6. **Restricciones** (`R-01`, `R-02`...) — con columna de justificación
7. **Casos de error** (`CE-01`, `CE-02`...) — tabla caso / respuesta esperada
8. **Flujo de usuario** — happy path y alternativas relevantes
9. **Esquema de datos** — solo si hay cambios en BD; si no aplica, omitir la sección completa (título incluido), no dejarla vacía
10. **Componentes involucrados** — tabla componente / tipo / cambio requerido
11. **Tests esperados** (`T-01`, `T-02`...) — criterios de aceptación verificables {{TESTING_FRAMEWORK}}
12. **Preguntas abiertas** — checkboxes `- [ ]` para lo que falta decidir (mientras quede alguna sin resolver, la spec no puede pasar a `Aprobado`)
13. **Historia de cambios** — tabla fecha / cambio

Restricciones específicas del proyecto a respetar al redactar:

{{RESTRICCIONES_PROYECTO}}

## tasks.md

Organizá tareas atómicas numeradas `TASK-01`, `TASK-02`... agrupadas en fases secuenciales:

- **Análisis** — relevamiento, investigación, verificar precondiciones
- **Implementación** — código, SQL, configuración, migraciones
- **Validación** — ejecutar los tests `T-##` definidos en la spec
- **Documentación** — actualizar `docs/`, ADRs, `AGENTS.md` y `.ai/context.md` si corresponde (solo el resumen corto de estado — el detalle narrativo de por qué se hizo algo va en `docs/CHANGELOG.md`, no acá); agregar una fila para esta spec en `docs/INDEX.md` (si existe), con estado `Borrador` y un resumen de una línea; si esta spec resuelve una fase de `docs/roadmap.md`, actualizar el campo `Spec:` de esa fase con el link a `specs/<numero>-<feature>/spec.md`, y si el emoji de esa fase en la tabla `## Resumen` es 🔴, cambiarlo a 🟡 (ya hay spec, el trabajo arrancó); si es ⚫ (bloqueada), dejarlo así — crear la spec no resuelve la dependencia pendiente

Cada tarea con estado inicial `☐` y, si aplica, archivo/namespace de destino y verificación puntual (qué debe cumplirse para darla por terminada).

No escribas código.

Si encontrás ambigüedades, preguntá antes de continuar.

**Antes de correr este comando:** si venís de otra tarea en la misma sesión, abrí una sesión nueva (o `/clear`) en vez de encadenar — este comando arranca contexto de una funcionalidad nueva y no necesita el historial de lo anterior.
