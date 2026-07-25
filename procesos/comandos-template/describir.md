---
description: Genera o actualiza docs/features/<modulo>.md con la descripción de un módulo/formulario/feature, consolidando en un solo documento su fuente principal (y, si aplica, otras copias del mismo módulo en otros entornos o clientes).
argument-hint: <nombre del módulo>
---

Lee antes de escribir nada:

- `AGENTS.md`
- `.ai/context.md`
- `docs/conventions/naming.md` (si existe)
- `docs/features/README.md` (si existe)
- `docs/features/$ARGUMENTS.md` (si ya existe — este comando lo actualiza, no lo pisa a ciegas)

## Ubicar el módulo

{{ESTRUCTURA_MODULO}}

Si no se encuentra el módulo, avisar y preguntar el nombre correcto antes de continuar.

## Qué leer de la fuente principal

{{ARCHIVOS_FUENTE}}

- `docs/*.md` del módulo (si existe esa carpeta) — documentos de ticket/análisis puntuales.

## Qué se extrae de cada fuente

1. **Interfaz de usuario** (si el módulo tiene una): leer los campos/controles que ve el usuario como insumo para redactar "Cómo usarlo" en lenguaje llano — no se vuelca como tabla técnica en el documento.
2. **Código de evento/handler/controller**: identificar qué {{TIPO_COMPONENTE_BACKEND}} o servicio invoca cada acción y qué hace con la respuesta (insumo para "Qué hace este módulo" y "Cómo usarlo"). Prestar especial atención a ramas condicionales por cliente/entorno/feature flag — son la base de la sección "Variantes", si el proyecto tiene ese patrón.
3. **Backend ({{TIPO_COMPONENTE_BACKEND}})**: para "Esquema de datos" enumerar solo el **nombre** de cada {{TIPO_COMPONENTE_BACKEND}} y una línea de propósito (qué resuelve). No volcar firma completa, tablas ni reglas de negocio del cuerpo si esa definición vive (o vivirá) en otro repositorio — este documento no la duplica.
4. **Docs del módulo** (`docs/*.md`): no duplicar su contenido — enlazarlos desde la sección correspondiente cuando amplíen o expliquen una regla de negocio ya identificada.

**No inventar.** Si una acción invoca un servicio/{{TIPO_COMPONENTE_BACKEND}} que no está presente en este repositorio, marcarlo explícitamente como "fuera de este repositorio — comportamiento no verificable acá". No asumir qué hace.

## Estructura de `docs/features/$ARGUMENTS.md`

```markdown
# <Nombre del módulo>

**Módulo:** `$ARGUMENTS` · **Última descripción generada:** <fecha>

## Entornos donde existe este módulo

<!-- Omitir esta sección/tabla si el proyecto no duplica módulos por cliente/entorno
     (arquitectura de codebase único). Si sí lo hace, una fila por entorno encontrado: -->

| Entorno | Ruta | Rol |
|---|---|---|
| <entorno fuente> | `<ruta>` | Fuente de esta descripción |
| <otro entorno> | `<ruta>` | Copia en producción — contenido no comparado contra la fuente |

## Qué hace este módulo

<!-- Para personal técnico/funcional (ej. un analista o un contador): en lenguaje de negocio,
     sin jerga de código. Qué se busca, qué resuelve, cuándo se usa. -->

## Cómo usarlo

<!-- Paso a paso de cada flujo: qué completar, qué acción disparar, qué significa cada
     campo/columna del resultado, reglas de negocio que el usuario puede notar. -->

## Variantes

<!-- Tabla: condición (cliente, entorno, feature flag) | dispara en (control/evento/endpoint) |
     particularidad respecto del comportamiento general, en una línea. Solo variantes
     condicionadas explícitamente en el código — no confundir con servicios/{{TIPO_COMPONENTE_BACKEND}}
     genéricos que simplemente no están en este repositorio (eso va en "Notas para agentes de IA").
     Omitir esta sección si el proyecto no tiene este patrón. -->

## Esquema de datos

<!-- Solo enumerar: nombre del {{TIPO_COMPONENTE_BACKEND}} — una línea de propósito. La definición
     completa (parámetros, tablas, reglas de negocio del cuerpo) no se duplica acá si vive
     en otro repositorio. -->

## Notas para agentes de IA

<!-- Qué es generado/solo-lectura y no debe tocarse a mano. Qué servicios/{{TIPO_COMPONENTE_BACKEND}}
     están fuera de este repositorio y no deben asumirse. Links a docs/*.md del módulo. Recordar
     que este documento describe únicamente la fuente principal listada arriba (si aplica la
     sección de Entornos): no asumir que otras copias tienen el mismo contenido. -->

<!-- describir:manual-inicio -->
## Notas manuales

<!-- Cualquier contenido que un humano agregue acá se conserva tal cual en
     cada actualización futura de este archivo. No borrar este bloque. -->
<!-- describir:manual-fin -->

## Historial

| Fecha | Cambio |
|---|---|
| <fecha> | Generación inicial / actualización — qué cambió respecto de la versión anterior |
```

## Si `docs/features/$ARGUMENTS.md` ya existe

- Regenerar todas las secciones a partir del estado actual de la fuente principal.
- Conservar **verbatim** el contenido entre `<!-- describir:manual-inicio -->` y `<!-- describir:manual-fin -->`, sin importar qué diga.
- Si el archivo existente no tiene esos marcadores (versión previa a este comando, o escrito a mano), no descartar su contenido: antes de sobreescribir, mostrar qué se perdería y preguntar si migrarlo a la sección "Notas manuales" o descartarlo.
- Agregar una fila nueva en "Historial" resumiendo qué cambió respecto de la versión anterior (no reescribir filas previas).
- Si el proyecto tiene sección de "Entornos" y la lista cambió (se agregó o se dejó de encontrar alguno), reflejarlo en la tabla y mencionarlo en el historial.

## Restricciones

{{RESTRICCIONES_SOLO_LECTURA}}
- No inventar el comportamiento de servicios/{{TIPO_COMPONENTE_BACKEND}} que no estén presentes en este repositorio.
- No comparar contenido entre entornos/copias del módulo (no hacer diff) si el proyecto tiene ese patrón — la sección "Entornos" (cuando aplica) es solo un listado de dónde existe el módulo.

## Al terminar

1. Mostrar qué secciones se crearon o cambiaron respecto de la versión anterior (si existía).
2. Si el proyecto tiene el patrón de "Entornos", listar los encontrados para este módulo y cuál se usó como fuente.
3. Listar cualquier servicio/{{TIPO_COMPONENTE_BACKEND}} marcado como "fuera de este repositorio".
4. Si `docs/INDEX.md` existe y todavía no referencia `docs/features/`, o si esta es la primera descripción generada con este comando, sugerir (no aplicar sin confirmar) agregar una mención en `docs/features/README.md`.
5. Si la descripción deja en evidencia una regla de negocio ambigua o sin confirmar, sugerir documentarla como pregunta abierta (siguiendo el patrón de `docs/tickets/`) en vez de asumirla.
