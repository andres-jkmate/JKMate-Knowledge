# Plantilla de spec

Esta es la **única fuente de verdad** de la estructura de una spec. `init.md`, `init-nuevo.md`, `repo-init.md` y el comando `/spec` la referencian — ninguno la vuelve a copiar completa. Si necesitás cambiar la estructura de las specs de todos los proyectos, este es el único archivo que hay que tocar.

Cada proyecto tiene su propia copia literal en `specs/template/spec-template.md`, creada al inicializar el repo (Fase/Paso "Crear estructura" de `init.md` / `init-nuevo.md` / `repo-init.md`). Esa copia no se actualiza sola: si este archivo cambia y querés propagarlo a un proyecto existente, hay que volver a copiarlo a mano — `render-commands.ps1` solo sincroniza `.claude/commands/`, no `specs/template/`.

```markdown
**Estado:** Borrador | En revisión | Aprobado | Completado
**Fecha:** YYYY-MM-DD
**Autor:** Nombre

## Contexto

## Objetivo

## Alcance

| Incluido | Excluido |
|----------|----------|

## Requerimientos funcionales

| ID    | Descripción |
|-------|-------------|
| RF-01 | ...         |

## Restricciones

| ID   | Descripción |
|------|-------------|
| R-01 | ...         |

## Casos de error

| ID    | Descripción | Respuesta esperada |
|-------|-------------|---------------------|
| CE-01 | ...         | ...                 |

## Flujo de usuario

## Esquema de datos

*(solo si hay cambios en BD — omitir la sección completa si no aplica)*

## Componentes involucrados

| Componente | Tipo | Cambio requerido |
|------------|------|-------------------|

## Tests esperados

| ID   | Descripción |
|------|-------------|
| T-01 | ...         |

## Preguntas abiertas

- [ ] ...

## Historia de cambios

| Fecha | Cambio |
|-------|--------|
```

## Notas de uso

- **Esquema de datos**: se omite por completo (título incluido) si el cambio no toca la base de datos — no dejar la sección vacía.
- **Preguntas abiertas**: mientras quede alguna sin resolver, la spec no puede pasar a `Aprobado`.
- **Historia de cambios**: registra ajustes a la redacción de la spec ya aprobada. El detalle narrativo de la implementación va en `docs/CHANGELOG.md` del proyecto, no acá — ver [`comandos-template/work.md`](comandos-template/work.md).
