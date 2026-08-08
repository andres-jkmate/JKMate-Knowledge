# JKMate-Knowledge

Fuente de verdad para todos los productos y equipos de JKMate. Este repositorio no contiene código fuente — contiene el conocimiento: metodología, convenciones técnicas y reglas de negocio compartidas entre proyectos.

> **Regla de oro:** si no está en este repositorio, no es oficial.

## Estructura

| Carpeta | Contenido |
|---|---|
| [`empresa/`](empresa/README.md) | Descripción de JKMate, productos, stack tecnológico, estructura del equipo |
| [`firebird/`](firebird/convenciones.md) | Convenciones Firebird 3.5: naming de SPs y tablas, tipos de datos, documentación obligatoria |
| [`netcore/`](netcore/convenciones.md) | Convenciones .NET Core: naming, async, logging (Serilog), inyección de dependencias, `BackgroundService` |
| [`ide-jk3/`](ide-jk3/convenciones.md) | Convenciones del IDE/plataforma JK3 |
| [`procesos/`](procesos/flujo-specs.md) | Metodología SDD completa: flujo de specs, plantilla canónica, comandos de Claude Code, script de sincronización, [roadmap de mejoras al propio proceso](procesos/roadmap.md) |

## Cómo inicializar o actualizar un proyecto

Guía completa en [`procesos/inicializacion/repo-init.md`](procesos/inicializacion/repo-init.md). En resumen:

- **Repo nuevo y vacío** → [`procesos/inicializacion/init-nuevo.md`](procesos/inicializacion/init-nuevo.md) (entrevista interactiva al usuario)
- **Repo existente con código** → [`procesos/inicializacion/init.md`](procesos/inicializacion/init.md) (análisis automático del código)
- **Repo con SDD manual (`.claude/commands/` editado a mano, sin `.sdd/vars.md`)** → [`procesos/inicializacion/migrar-a-sync.md`](procesos/inicializacion/migrar-a-sync.md) (checklist breve)

Ambos caminos terminan generando un `.sdd/vars.md` en el proyecto y corriendo [`procesos/render-commands.ps1`](procesos/render-commands.ps1), que combina la base común (`procesos/comandos-template/`) con las particularidades de ese proyecto para producir `.claude/commands/`.

## Cómo actualizar algo común a todos los proyectos

1. Editá el archivo correspondiente en `procesos/comandos-template/` o `procesos/spec-template.md` — **una sola vez**, acá en el hub.
2. Corré `procesos/render-commands.ps1 -Todos` (requiere que el hub y los proyectos estén clonados como carpetas hermanas — ver [`procesos/workspace-guide.md`](procesos/workspace-guide.md)).
3. Revisá el diff generado en cada proyecto satélite y commiteá ahí.

**Nunca edites a mano un archivo dentro de `.claude/commands/` de un proyecto** — es contenido generado y se pisa en el próximo render. Si un proyecto necesita algo distinto, el lugar para eso es su propio `.sdd/vars.md`, no el archivo generado.

## Cómo trabajar con VS Code

Política de la empresa: VS Code para (casi) todo. Usamos **multi-root workspaces** para que un mismo VS Code — y Claude Code / su extensión — vean el hub y el proyecto a la vez, sin necesitar submódulos de git. Ver [`procesos/workspace-guide.md`](procesos/workspace-guide.md) para la convención de carpetas y el archivo `.code-workspace` de ejemplo.

## Cómo contribuir

1. Cloná este repo como hermano de tus proyectos (ver `workspace-guide.md`).
2. Creá una rama: `git checkout -b docs/nombre-del-cambio`.
3. Escribí o modificá el `.md` correspondiente.
4. Abrí un Pull Request con título `spec:` o `docs:` según corresponda.
5. Esperá al menos 1 aprobación antes de mergear.
6. Si tocaste `procesos/comandos-template/` o `procesos/spec-template.md`, corré `render-commands.ps1 -Todos` y mencioná en el PR qué proyectos se ven afectados.

Flujo completo de specs en [`procesos/flujo-specs.md`](procesos/flujo-specs.md).

## Estado actual

| Carpeta | Estado |
|---|---|
| `empresa/` | ✅ Inicial completo |
| `firebird/` | ✅ Convenciones base |
| `netcore/` | ✅ Convenciones base |
| `ide-jk3/` | ✅ Convenciones base |
| `procesos/` | ✅ Flujo de specs + render-commands |
| `lenguajes/` | 🕐 Pendiente |
| `firebird/stored-procedures.md` | 🕐 Pendiente |
