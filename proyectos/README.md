# Portfolio de proyectos

Índice de los repositorios satélite que adoptan la metodología y convenciones de este hub. Un repositorio "existe" cuando ya tiene código/repo git creado (clonado localmente o no); "planificado" significa que la categoría está identificada pero todavía no hay repositorio.

> Actualizar esta tabla a mano cuando se cree un repo nuevo, se confirme el nombre real de uno planificado, o cambie su estado de adopción SDD. No se genera automáticamente.

## Núcleo de negocio

Comparten del hub: metodología + convenciones + `business-rules`.

| Repo | Estado | Adopción SDD |
|---|---|---|
| App Delphi | 🕐 Planificado, sin repo aún | — |
| Programación de SP Firebird | [`procedure-factory`](https://github.com/andres-jkmate/procedure-factory) | 🕐 Repo existe, aún no clonado localmente — sin relevar |
| Servidor webapi .NET Core | 🕐 Planificado / repo real pendiente de confirmar | — |
| Servidor frontend .NET Core | [`Solucion_JK3_BS5`](https://github.com/jonnathangJKMT/Solucion_JK3_BS5) | 🕐 Repo existe, aún no clonado localmente — sin relevar |
| Sistema ERP low-code | `Jk3` (clonado localmente) | 🟡 `AGENTS.md` + `.claude/commands/` baqueados a mano — falta migrar a `.sdd/vars.md` (ver `migrar-a-sync.md`) |
| Futura app ERP Angular/NX | `Jk4Angular` | 🟡 `AGENTS.md` + `.claude/commands/` (baqueados a mano) — falta migrar a `.sdd/vars.md` |

## Migraciones y tooling

Comparten del hub: metodología + convenciones (sin `business-rules`).

| Repo | Estado | Adopción SDD |
|---|---|---|
| Migración Delphi → SP Firebird | 🕐 Planificado, sin repo aún | — |
| Sistema de schema migration Firebird | `FirebirdMigraciones` | ✅ Migrado a `.sdd/vars.md` + `render-commands.ps1` (2026-07-23) |
| Cliente Flutter de schema migration | `ClienteFlutterMigraciones` | 🟡 SDD documentado (`init.md` corrido 2026-07-15) — falta migrar a `.sdd/vars.md` |

## Intake

Punto de origen de los `BIZ-ID` que cruzan specs de varios repos.

| Repo | Estado | Adopción SDD |
|---|---|---|
| Documentación de tickets → requerimientos | `Intake` (creado 2026-07-24) | ✅ Estructura SDD completa + `.sdd/vars.md` + `docs/catalogo-repos.md` |

## Leyenda de adopción SDD

- ✅ **Migrado**: tiene `.sdd/vars.md` propio; `.claude/commands/*.md` se generan con `render-commands.ps1` — nunca se editan a mano.
- 🟡 **Parcial**: tiene estructura SDD (`AGENTS.md`, `.claude/commands/` baqueados a mano, `docs/`, `specs/`) pero todavía no migró al mecanismo de sync del hub.
- 🕐 **Planificado**: repo real conocido pero sin relevar, o categoría identificada sin repo creado todavía.
- — : no aplica (repo inexistente).
