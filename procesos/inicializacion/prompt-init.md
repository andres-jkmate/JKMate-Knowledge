Lee completamente init.md.

Tu tarea es transformar este repositorio {{nombre-repositorio}} en un proyecto compatible con Spec Driven Development.

Analiza el código actual y ejecuta todas las fases descritas.

No modificar código funcional.

Crear únicamente:

- documentación
- estructura de carpetas
- archivos markdown
- plantillas (copiando spec-template.md del hub, sin redefinirlo)
- .sdd/vars.md con los valores relevados del código

Si alguna información no puede inferirse, indícalo explícitamente en lugar de inventarla.

Esto incluye la Fase 7 (crear `docs/INDEX.md` y `docs/CHANGELOG.md`) y la Fase 8: generar `.sdd/vars.md` con los valores reales relevados del código y, si `JKMate-Knowledge` está disponible como carpeta hermana de este repo, correr `render-commands.ps1 -Proyecto .` para generar `.claude/commands/`. No copiar ni editar a mano ningún archivo dentro de `.claude/commands/`.

Al finalizar, muestra un resumen de los archivos creados.
