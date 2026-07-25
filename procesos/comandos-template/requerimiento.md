---
description: Transforma el pedido de un cliente (ticket de desarrollo — título, descripción breve, a veces una imagen) en un documento técnico as-is/to-be en docs/tickets/<modulo>/, analizando el módulo, su docs/features/<modulo>.md y el pedido.
argument-hint: <texto completo del ticket, tal como llega del cliente — incluir el nombre del módulo si se menciona>
---

Lee antes de escribir nada:

- `AGENTS.md`
- `.ai/context.md`
- `docs/conventions/naming.md` (si existe)
- `docs/features/README.md` (si existe)

El pedido del cliente es:

$ARGUMENTS

## 1. Identificar el módulo

1. Buscar en el texto del pedido el nombre del módulo/formulario/feature y mapearlo a un módulo real de este repo.
2. Si no se puede identificar el módulo con confianza, o hay más de un candidato razonable, preguntar antes de continuar — no asumir.

Cómo ubicar la fuente principal de ese módulo en este repo:

{{ESTRUCTURA_MODULO}}

Si el pedido no aclara el alcance (ej. a qué cliente/entorno aplica) y el proyecto tiene el patrón de duplicación por entorno, preguntar el alcance en vez de asumirlo — salvo que el texto del pedido ya lo diga explícitamente.

## 2. Determinar el BIZ-ID

Extraer el número de ticket del texto (ej. "Ticket N° 73971"). El identificador de este análisis es `BIZ-<numero>` — mismo número, con prefijo `BIZ-` (ver `procesos/intake-tickets.md` del hub para el criterio completo). Si no aparece ningún número, preguntar cuál usar antes de generar el archivo.

Si existe un repo Intake accesible en esta sesión (`Intake/docs/tickets/BIZ-<numero>.md`), confirmar que este repo figura entre sus repos destino — si no figura, avisarlo al final igual, sin bloquear el análisis (el registro en Intake es documentación, no un prerequisito técnico).

Con el módulo ya identificado (paso 1), buscar también en `Intake/docs/catalogo-repos.md` (si ese repo está accesible como carpeta hermana) si hay una fila cuya señal coincida con este módulo, y tomar su "Responsable(s) sugerido(s)" para la sección 5. Esta segunda búsqueda es más precisa que la que pudo haber hecho `/intake` (que solo tenía el texto crudo, sin el módulo todavía confirmado). Si Intake no está accesible, o no hay fila que coincida, dejar el campo como "No disponible" — no bloquea el análisis.

## 3. Reunir contexto antes de analizar

- La fuente principal del módulo (código real, según {{ARCHIVOS_FUENTE}}) — comportamiento actual real.
- `docs/features/<modulo>.md` — si existe, usarlo como resumen funcional ya consolidado (no releer todo el código si ese documento ya explica el flujo relevante). Si no existe, seguir igual con el análisis directo del código y mencionar al final que no hay `docs/features/<modulo>.md` (sugerir generarlo con `/describir <modulo>`).
- `docs/tickets/<modulo>/` (si existe) — tickets previos del mismo módulo, para no repetir análisis ya hecho y para mantener continuidad de numeración/criterios.
- Si el pedido menciona una imagen adjunta y está disponible en la conversación (pegada o referenciada), describir en el documento qué muestra la imagen en relación a la regla de negocio pedida. Si se menciona una imagen pero no está disponible para leer, dejarlo explícito como limitación en vez de inventar su contenido.

**No inventar.** Si el flujo depende de un servicio/{{TIPO_COMPONENTE_BACKEND}} que no está en este repositorio, marcarlo como "fuera de este repositorio — comportamiento no verificable acá" (mismo criterio que `/describir` y `/spec`).

## 4. Slug

Generar un slug breve en minúsculas separado por guiones a partir del título del pedido (ej. `estado-parcela-cancelado`).

Revisar `docs/tickets/<modulo>/` para confirmar que este `BIZ-ID` no fue analizado antes; si ya existe un archivo para ese número, preguntar si corresponde actualizarlo o es un pedido distinto.

## 5. Generar `docs/tickets/<modulo>/<numero>-<slug>.md`

Estructura:

```markdown
# BIZ-<numero> — <cliente/entorno> — "<título breve>"

| Campo | Valor |
|---|---|
| BIZ-ID | BIZ-<numero> |
| Cliente / Entorno | <cliente/entorno o "todos", según corresponda> |
| Módulo | `<ruta>` (módulo "<nombre visible>") |
| Responsable sugerido | <Dev X, Dev Y — o "No disponible", según catalogo-repos.md de Intake> |
| Tipo | <tipo de cambio: funcional en grilla, nueva validación, etc.> |
| Archivos involucrados (actuales) | <lista de archivos tocados por el análisis> |

## 1. Pedido del cliente (texto original)

> <pegar el texto tal cual llegó, sin reinterpretarlo>

<Si hay imagen: describir qué muestra y cómo se relaciona con el pedido>

## 2. Comportamiento actual (as-is)

<Qué hace hoy el módulo respecto de lo pedido, con archivo:línea de referencia. Señalar ambigüedades del pedido como interpretaciones a confirmar, no como hechos.>

## 3. Comportamiento requerido (to-be)

<Regla de negocio derivada del pedido, en términos verificables. Listar explícitamente los campos/casos que el pedido NO menciona pero que probablemente estén relacionados, como pendientes de confirmar en la sección 6, no asumidos.>

## 4. Análisis técnico — puntos de intervención

<Por componente ({{TIPO_COMPONENTE_BACKEND}}, servicio, front-end): qué cambiaría y dónde, con pseudo-código o diff mínimo si aplica. Marcar explícitamente cualquier servicio/{{TIPO_COMPONENTE_BACKEND}} fuera de este repositorio.>

## 5. Resumen de cambios propuestos

| # | Componente | Cambio | Estado |
|---|---|---|---|

## 6. Preguntas abiertas (a confirmar con el cliente/analista antes de implementar)

<Numeradas. Todo supuesto que el análisis tuvo que asumir para poder describir el to-be va acá, no se cuela como hecho en las secciones anteriores.>

## 7. Criterios de aceptación

- [ ] <uno por comportamiento verificable>

## 8. Plan de pruebas sugerido

| Caso | Datos | Resultado esperado |
|---|---|---|
```

## Restricciones

{{RESTRICCIONES_SOLO_LECTURA}}
- No inventar el comportamiento de servicios/{{TIPO_COMPONENTE_BACKEND}} o módulos fuera de este repositorio.
- Preferir dejar algo como "pregunta abierta" (sección 6) antes que asumirlo silenciosamente en el as-is/to-be.

## Al terminar

1. Mostrar el path del documento generado, el BIZ-ID asignado, el responsable sugerido (si se encontró), y un resumen de 3-4 líneas del pedido interpretado.
2. Listar las preguntas abiertas (sección 6) para que el usuario las revise antes de avanzar.
3. Si `docs/features/<modulo>.md` no existía, recordar que puede generarse con `/describir <modulo>`.
4. Si `docs/INDEX.md` existe y todavía no tiene una sección "Tickets", sugerir (no aplicar sin confirmar) agregar una fila con el path del documento generado.
5. Si este repo no figuraba entre los repos destino registrados para este `BIZ-ID` en `Intake/docs/tickets/` (cuando ese repo esté disponible), avisarlo — puede ser una omisión del triage o una derivación decidida después.
6. Sugerir, sin aplicar automáticamente, correr `/spec` usando este documento (en particular las secciones 3, 4 y 7) como Contexto/Requerimientos funcionales de partida — aclarar que las preguntas abiertas de la sección 6 deberían resolverse antes de convertir esto en una spec formal.
