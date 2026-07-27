<!-- Plantilla de copia manual: NO pasa por render-commands.ps1 (ver procesos/intake-tickets.md,
     sección "Por qué intake.md no vive en comandos-template/"). Copiar tal cual a
     .claude/commands/intake.md del repo Intake. Si algo acá necesitara ajustarse para un caso
     particular, es una señal de que el ajuste debería discutirse acá (en el hub), no parchearse
     solo en la copia del repo Intake. -->

---
description: Recibe el texto de un ticket de cliente, decide qué repo(s) de JKMate lo analizan, y registra la decisión en docs/tickets/.
argument-hint: <texto completo del ticket, tal como llega del sistema externo>
---

Lee antes de escribir nada:

- `AGENTS.md`
- `docs/catalogo-repos.md`
- `docs/tickets/INDEX.md` (si existe)

El ticket es:

$ARGUMENTS

## 1. Determinar el BIZ-ID

Extraer el número de ticket del texto (ej. "Ticket N° 73971" → `BIZ-73971`). Si no aparece ningún número, preguntar cuál usar antes de continuar — no inventarlo.

Revisar si `docs/tickets/BIZ-<numero>.md` ya existe. Si existe, preguntar si este pedido es una actualización del mismo ticket o es en realidad un ticket distinto que reutiliza el número por error.

## 2. Decidir repo(s) destino y responsable(s) sugerido(s)

Contrastar el texto del ticket contra las señales de `docs/catalogo-repos.md`:

1. Si el texto contiene una señal de módulo específica (una fila del catálogo con repo **y** responsable ya cargados), usarla directamente — no hace falta preguntar nada.
2. Si el texto contiene una señal específica pero esa fila no tiene responsable cargado (columna vacía o "Completar con nombre real"), preguntar solo el responsable antes de continuar.
3. **Si el texto no coincide con ninguna señal específica** (cae en el default), este es exactamente el caso en el que el catálogo todavía no cubre este tipo de ticket — preguntarle al operador, antes de asumir:
   - "¿A qué repo corresponde este ticket?" (mostrar el default como sugerencia, ej. "por defecto sería JK3 — ¿corresponde, o es otro repo?"). El repo destino sí necesita una respuesta concreta, porque el ticket tiene que derivarse a alguno — no vale dejarlo sin definir.
   - "¿Quién sería el responsable sugerido, si lo sabés?" — acá **sí** es válido responder "no sé" / "no identificado": no bloquea, queda "a determinar durante el análisis en el repo destino".
4. Un ticket puede tener más de un repo destino si el pedido cruza claramente ambos mundos (ej. un dato que vive en JK3 dispara una notificación en otro repo) — repetir los puntos 1-3 por cada repo candidato.
5. **Si hay ambigüedad entre repos candidatos** — el texto podría aplicar a más de uno sin que quede claro cuál — preguntar cuál corresponde antes de decidir. No asumir para no derivar el análisis al repo equivocado.

## 3. Registrar la decisión

Crear `docs/tickets/BIZ-<numero>.md`:

```markdown
# BIZ-<numero> — "<título breve del ticket>"

| Campo | Valor |
|---|---|
| BIZ-ID | BIZ-<numero> |
| Fecha de ingreso | <fecha> |
| Repo(s) destino | <repo 1>, <repo 2>... |
| Señal usada | <fila de docs/catalogo-repos.md que motivó la decisión, o "default: low-code" si no hubo señal específica> |

## Texto original del ticket

> <pegar el texto tal cual llegó>

## Instrucciones de derivación

<Por cada repo destino: "En <repo>, analizar este ticket usando BIZ-<numero> como identificador (en JK3, correr /requerimiento con este mismo texto; en el resto, analizarlo directamente contra el código).">

## Estado por repo

| Repo | Responsable(s) sugerido(s) | Estado | Documento generado |
|---|---|---|---|
| <repo> | <Dev X, Dev Y, o "A determinar durante el análisis"> | Pendiente | — |
```

Agregar una fila en `docs/tickets/INDEX.md` (crearlo si no existe, con columnas `BIZ-ID | Título | Repo(s) | Estado | Fecha`).

## 4. Proponer actualizar el catálogo (si el paso 2 preguntó algo)

Si en el paso 2 hubo que preguntarle al operador el repo y/o el responsable (porque el catálogo no tenía señal, o la tenía pero sin responsable), proponer — mostrando el texto exacto de la fila, **sin aplicarlo sin confirmar** — agregar o completar una fila en `docs/catalogo-repos.md`:

1. Señal: una palabra o frase corta que describa el tipo de ticket (ej. "reporte", "informe" para un pedido de reportes) — proponer una a partir del título/módulo del ticket y dejar que el operador la ajuste si prefiere otra.
2. Repo destino y responsable: los que confirmó el operador en el paso 2. Si el operador respondió "no sé" para el responsable, la fila se agrega igual (con el repo) y la columna de responsable queda vacía o "Completar con nombre real" — no inventar un nombre para completarla.

Si el operador no confirma agregar la fila, no tocar `docs/catalogo-repos.md` — el ticket ya quedó registrado igual en el paso 3, esto es solo una mejora incremental del catálogo, no un requisito para terminar.

## Restricciones

- No correr `/requerimiento` (JK3) ni ningún otro comando o análisis en otro repo — este comando no cruza repositorios. Solo decide y deja instrucciones explícitas para que una persona las ejecute donde corresponda.
- No inventar una señal de `docs/catalogo-repos.md` que no esté ahí — ni de repo ni de responsable. Si el catálogo no cubre el caso, preguntar y sugerir agregar la señal nueva al catálogo (no aplicar el cambio al catálogo sin confirmar).
- El responsable sugerido es una ayuda para asignar más rápido, no una asignación firme: no tratarlo como obligación de que esa persona (y solo esa persona) resuelva el ticket.
- Este repo no contiene código de producto: no proponer cambios de código acá, ni analizar as-is/to-be — eso vive en el repo destino.

## Al terminar

1. Mostrar el BIZ-ID asignado y el/los repo(s) destino decididos, con la señal que motivó la decisión.
2. Mostrar el/los responsable(s) sugerido(s) por repo, si se identificó alguno — o aclarar que quedó sin identificar.
3. Mostrar las instrucciones de derivación tal cual quedaron en el documento, para que el usuario las copie al abrir cada repo destino.
4. Si se propuso una fila nueva para `docs/catalogo-repos.md` (paso 4) y el operador la confirmó, mostrar que quedó agregada; si no la confirmó, aclarar que el catálogo sigue igual y el ticket quedó registrado de todos modos.
