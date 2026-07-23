# Resumen de sesión — SDD y estructura de repos JKMate

Contexto para retomar este trabajo con Claude Code, directamente en los repositorios reales. Pegar este archivo completo como primer mensaje, con Claude Code abierto en la raíz de `JKMate-Knowledge` (o en un workspace multi-root que incluya el hub).

## Objetivo general

Adoptar Specification-Driven Development (SDD) de forma consistente en ~10 repositorios de distintos lenguajes/propósitos, sin duplicar metodología, plantillas ni convenciones en cada uno. `JKMate-Knowledge` es el hub de gobierno (sin código, solo conocimiento); cada proyecto es un repo satélite independiente.

## Qué existía antes de esta sesión

- **`JKMate-Knowledge`**: `empresa/`, `firebird/convenciones.md`, `netcore/convenciones.md`, `ide-jk3/convenciones.md`, `procesos/` (con `flujo-specs.md`, `init.md`, `init-nuevo.md`, `prompt-init.md`, `prompt-init-nuevo.md`, `repo-init.md`, `comandos-template/{spec,work,roadmap}.md`), `proyectos/` (vacía), `README.md`.
- **`FirebirdMigraciones`** (repo satélite más avanzado, usado como referencia): `.ai/context.md`, `.claude/` (settings + commands), `docs/` (architecture, conventions, decisions con 12 ADRs, diagramas, features), `specs/001` a `015` + `template/`, `sql/`, `AGENTS.md`, `.mcp.json`, workspace `.code-workspace`.
- El problema detectado: la estructura de una spec estaba definida en 5 archivos distintos, y los placeholders (`{{RESTRICCIONES_PROYECTO}}`, etc.) de `spec.md`/`work.md` se resolvían una sola vez y quedaban horneados, sin forma de propagar mejoras futuras a los repos ya inicializados.

## Decisiones tomadas en esta sesión

### 1. Fuente única de la estructura de spec
`procesos/spec-template.md` (nuevo, en el hub) es la única definición de las secciones de una spec. `init.md`, `init-nuevo.md`, `repo-init.md` y `flujo-specs.md` ya no la repiten, solo la referencian. Cada proyecto sigue teniendo su copia literal en `specs/template/spec-template.md` (no se sincroniza sola — hay que volver a copiarla a mano si cambia).

### 2. Mecanismo de sincronización: `.sdd/vars.md` + `render-commands.ps1`
- `procesos/comandos-template/{spec,work,roadmap}.md` es la base canónica versionada, con placeholders intactos.
- Cada proyecto tiene un `.sdd/vars.md` (chico, propio) con los valores reales: `RESTRICCIONES_PROYECTO`, `TESTING_FRAMEWORK` (nunca vacíos del todo — si no aplica, decirlo explícitamente), `PLAN_POR_FASES` y `ARGUMENT_HINT_FASE` (estos sí pueden quedar vacíos, se borran junto con el texto que los rodea).
- `procesos/render-commands.ps1` combina ambos y genera `.claude/commands/*.md` en el proyecto. Soporta `-Proyecto <ruta>` o `-Todos` (busca hermanos del hub con `.sdd/vars.md`).
- **Regla de oro**: nunca editar a mano nada dentro de `.claude/commands/` de un proyecto — se pisa en el próximo render. Mejorar algo común = editar la base en el hub + re-renderizar.

### 3. Multi-root workspace en vez de git submodule
`JKMate-Knowledge` y cada proyecto se clonan como carpetas hermanas bajo el mismo padre. Cada proyecto tiene su `<Proyecto>.code-workspace` que incluye ambas carpetas raíz — así Claude Code y la extensión de VS Code pueden referenciar `@JKMate-Knowledge/...` sin necesitar submódulos. Ver `procesos/workspace-guide.md`. Se sugirió también un workspace "ómnibus" (`JKMate-Todos.code-workspace`) para trabajo transversal sobre varios proyectos a la vez.

### 4. Familias de los 10 repos de ejemplo

| Familia | Repos | Comparten del hub |
|---|---|---|
| Núcleo de negocio (6) | App Delphi · Programación de SP Firebird · Servidor webapi .NET Core · Servidor frontend .NET Core · Sistema ERP low-code · Futura app ERP Angular/NX | Metodología + convenciones + `business-rules` |
| Migraciones y tooling (3) | Migración Delphi → SP Firebird · Sistema de schema migration Firebird · Cliente Flutter de schema migration | Metodología + convenciones (no `business-rules`) |
| Intake (1) | Documentación de tickets → requerimientos | Punto de origen de los `BIZ-ID` que cruzan specs de varios repos |

## Archivos generados en esta sesión

Ya descargados desde el chat, pendientes de copiar a la ubicación real del repo `JKMate-Knowledge` (rutas relativas a la raíz del repo):

```
README.md                                    (reemplaza el actual — mismo contenido, markdown corregido)
procesos/spec-template.md                    (nuevo)
procesos/flujo-specs.md                      (reemplaza el actual — sin la tabla duplicada)
procesos/init.md                             (reemplaza el actual)
procesos/init-nuevo.md                       (reemplaza el actual)
procesos/prompt-init.md                      (reemplaza el actual)
procesos/prompt-init-nuevo.md                (reemplaza el actual)
procesos/repo-init.md                        (reemplaza el actual)
procesos/vars-template.md                    (nuevo)
procesos/render-commands.ps1                 (nuevo — sin probar en un entorno real con PowerShell todavía)
procesos/workspace-guide.md                  (nuevo)
procesos/comandos-template/spec.md           (sin cambios de contenido)
procesos/comandos-template/work.md           (sin cambios de contenido)
procesos/comandos-template/roadmap.md        (sin cambios de contenido)
```

También se generó `estructura-repositorios-jkmate.md` (diagramas Mermaid del portfolio y de la anatomía de un repo satélite) — pensado para mostrar al equipo, ubicarlo donde tenga sentido (raíz del hub o `docs/`).

## Pendientes detectados, no resueltos todavía

En orden sugerido:

1. **Probar `render-commands.ps1` de verdad** en un entorno con PowerShell — no se pudo ejecutar en esta conversación. Empezar con un `.sdd/vars.md` de prueba antes de correr `-Todos`.
2. **Bug de numeración en `FirebirdMigraciones/specs/`**: hay dos carpetas `001-*` y no existe `003-*`. Decidir: renombrar, o dejarlo y que la próxima spec use `016-*` en vez de recalcular el "próximo número" automáticamente.
3. **Verificar** que `.claude/db-connections.local.json` de `FirebirdMigraciones` esté realmente excluido por `.gitignore` (`git status` para confirmar).
4. **Aclarar `docs/roadmap.md` vs `docs/roadmap-legacy.md`** en `FirebirdMigraciones` — si "legacy" es el plan pre-SDD, documentarlo como tal en `docs/INDEX.md` para que no se confunda un agente futuro.
5. **Documentar `.hammer/`** en `AGENTS.md` de `FirebirdMigraciones` si es una herramienta propia del proyecto (contexto no relevado todavía).
6. **Separar `empresa/README.md`** en información de empresa (como está) + `empresa/dominio-negocio.md` (glosario de entidades, invariantes de negocio, reglas de cálculo, máquinas de estado, contratos de integración) — pendiente hacer la entrevista para relevar el contenido real (entidades, invariantes, ciclo de vida de pedidos, etc.).
7. **Migrar los 4 proyectos actuales** (los que ya usan el esquema de placeholders manual) a `.sdd/vars.md`, extrayendo los valores ya resueltos de sus `.claude/commands/*.md` actuales.
8. **Crear `proyectos/README.md`** en el hub: índice/portfolio de los repos, a qué familia pertenece cada uno y en qué estado está.
9. **Configurar los `.code-workspace`** de cada proyecto (agregar `JKMate-Knowledge` como carpeta hermana) y el workspace ómnibus.
10. **Tagear `v1.0.0`** en `JKMate-Knowledge` una vez que los archivos de esta sesión estén copiados y commiteados, para que los `.sdd/vars.md` de los proyectos puedan referenciar una versión concreta del hub.

## Cómo continuar en Claude Code

1. Abrí Claude Code en la raíz real de `JKMate-Knowledge` (o en el workspace ómnibus si ya tenés varios proyectos clonados como hermanos).
2. Copiá los archivos generados (listados arriba) a sus rutas reales, reemplazando o creando según corresponda.
3. Pedile a Claude Code que arranque por el pendiente que prefieras de la lista — probablemente tenga sentido en este orden: (1) probar el render en un repo de prueba, (7) migrar `FirebirdMigraciones` a `vars.md`, y después el resto según prioridad del equipo.
