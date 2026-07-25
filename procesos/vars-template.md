# .sdd/vars.md — plantilla

Copiar este archivo a `.sdd/vars.md` en la raíz de cada proyecto satélite y completar los valores. `render-commands.ps1` lo lee para generar `.claude/commands/{spec,work,roadmap,describir,requerimiento}.md` a partir de `comandos-template/`.

Formato: un encabezado `## CLAVE` por placeholder, seguido del valor (puede ser multilínea). Una clave sin contenido debajo se trata como valor vacío.

**Reglas:**

- `RESTRICCIONES_PROYECTO`, `TESTING_FRAMEWORK`, `ESTRUCTURA_MODULO`, `ARCHIVOS_FUENTE` y `TIPO_COMPONENTE_BACKEND` nunca se dejan vacíos del todo. Si no hay nada real que decir (ej. un repo de tooling que no recibe tickets de cliente), escribirlo explícitamente (ver ejemplo de `TESTING_FRAMEWORK` abajo) — así los comandos no asumen algo que no existe.
- `PLAN_POR_FASES`, `ARGUMENT_HINT_FASE` y `RESTRICCIONES_SOLO_LECTURA` sí pueden quedar vacíos: el render borra el placeholder junto con el texto que lo rodea.
- No agregar claves que no correspondan a un `{{PLACEHOLDER}}` real de `comandos-template/` — el script las ignora, pero ensucia el archivo.

---

## RESTRICCIONES_PROYECTO

- <restricción 1, con justificación breve si aplica>
- <restricción 2>

## TESTING_FRAMEWORK

Sin framework de testing automatizado. No proponer xUnit/NUnit/Jest salvo indicación explícita.

## PLAN_POR_FASES



## ARGUMENT_HINT_FASE

## ESTRUCTURA_MODULO

<!-- Usado por describir.md y requerimiento.md. Cómo se ubica un módulo/feature en este repo:
     patrón de carpeta o archivo, y si existe duplicación por cliente/entorno (como en JK3,
     donde un módulo puede repetirse en Desarrollo/ y en la carpeta de cada cliente) o si el
     repo tiene un codebase único sin esa duplicación. Ejemplo (JK3):

     Un mismo módulo puede existir en más de una carpeta de primer nivel (ej. `Desarrollo/<modulo>`
     con la versión en curso de desarrollo, y `<Cliente>/<modulo>` con su copia de producción).

     1. Buscar todas las carpetas de primer nivel que contengan `<carpeta>/<modulo>/index.html`.
     2. Fuente principal: `Desarrollo/<modulo>` si existe entre las encontradas; si no, la primera
        carpeta encontrada, dejándolo explícito en el documento.
     3. El resto se lista como entornos donde también existe el módulo, sin comparar contenido. -->

## ARCHIVOS_FUENTE

<!-- Usado por describir.md y requerimiento.md. Qué archivos leer de la fuente principal de
     un módulo. Ejemplo (JK3):

     - `<fuente>/index.html`
     - `<fuente>/events/*.js` (todos)
     - `<fuente>/schema/*` (todos: `sp-*.sql`, `tabla-*.md` si existen) -->

## TIPO_COMPONENTE_BACKEND

<!-- Usado por describir.md y requerimiento.md, en frases como "enumerar cada {{TIPO_COMPONENTE_BACKEND}}".
     Valor corto (una frase, se usa inline dentro de oraciones). Ejemplos: "stored procedure",
     "endpoint HTTP", "método de servicio". -->

## RESTRICCIONES_SOLO_LECTURA

<!-- Usado por describir.md y requerimiento.md. Qué archivos/partes del código son generados
     y no deben editarse a mano (puede quedar vacío si el repo no tiene ningún artefacto
     generado de este tipo). Ejemplo (JK3):

     - No editar a mano el header/cierre generado de los `events/*.js` (fuera de las marcas
       `Jk3App:inicio-editable` / `Jk3App:fin-editable`).
     - Los archivos `schema/sp-*.sql` y `schema/tabla-*.md` son copias de solo lectura
       generadas por `Jk3App`. -->

