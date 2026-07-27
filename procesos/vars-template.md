# .sdd/vars.md — plantilla

Copiar este archivo a `.sdd/vars.md` en la raíz de cada proyecto satélite y completar los valores. `render-commands.ps1` lo lee para generar `.claude/commands/{spec,work,roadmap}.md` a partir de `comandos-template/`.

Formato: un encabezado `## CLAVE` por placeholder, seguido del valor (puede ser multilínea). Una clave sin contenido debajo se trata como valor vacío.

**Reglas:**

- `RESTRICCIONES_PROYECTO` y `TESTING_FRAMEWORK` nunca se dejan vacíos del todo. Si no hay nada real que decir (ej. un repo de tooling que no recibe tickets de cliente), escribirlo explícitamente (ver ejemplo de `TESTING_FRAMEWORK` abajo) — así los comandos no asumen algo que no existe.
- `PLAN_POR_FASES` y `ARGUMENT_HINT_FASE` sí pueden quedar vacíos: el render borra el placeholder junto con el texto que lo rodea.
- No agregar claves que no correspondan a un `{{PLACEHOLDER}}` real de `comandos-template/` — el script las ignora, pero ensucia el archivo.

---

## RESTRICCIONES_PROYECTO

- <restricción 1, con justificación breve si aplica>
- <restricción 2>

## TESTING_FRAMEWORK

Sin framework de testing automatizado. No proponer xUnit/NUnit/Jest salvo indicación explícita.

## PLAN_POR_FASES



## ARGUMENT_HINT_FASE

