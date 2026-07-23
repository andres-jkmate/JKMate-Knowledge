# Estructura de repositorios JKMate

Este documento resume cómo organizamos los repositorios de JKMate alrededor de un hub común (`JKMate-Knowledge`), usando como ejemplo los 10 proyectos que ya conoce el equipo.

---

## 1. Mapa de los 10 repos alrededor del hub

```mermaid
flowchart TD
    HUB["JKMate-Knowledge<br/>Hub de gobierno"]
    NEG["Núcleo de negocio<br/>6 repos"]
    TOOL["Migraciones y tooling<br/>3 repos"]
    INTAKE["Intake de tickets<br/>1 repo"]

    HUB --> NEG
    HUB --> TOOL
    HUB --> INTAKE
```

### Cómo se reparten los 10 repos

| Familia | Repos | Por qué |
|---|---|---|
| **Núcleo de negocio** (6) | App Delphi · Programación de SP Firebird · Servidor webapi .NET Core · Servidor frontend .NET Core · Sistema ERP low-code · Futura app ERP Angular/NX | Todos modelan el mismo negocio (ERP) desde una capa distinta — comparten `business-rules` del hub |
| **Migraciones y tooling** (3) | Migración Delphi → SP Firebird · Sistema de schema migration para Firebird · Cliente Flutter de schema migration | Son herramientas de desarrollo/infraestructura, no el ERP en sí — consumen metodología y convenciones del hub, pero no `business-rules` |
| **Intake** (1) | Documentación de tickets → requerimientos | Puerta de entrada: acá nace el `BIZ-ID` que después referencian las specs de los repos afectados |

El único caso límite es "Migración Delphi → SP Firebird": se ubica en tooling porque su trabajo es *migrar*, no *ser* el sistema — a diferencia de "Programación de SP Firebird", que sí es el negocio corriendo en Firebird. Es una decisión de encuadre, no una regla técnica estricta.

---

## 2. Anatomía común de un repo satélite

Sea el proyecto Delphi, el Angular futuro o el ERP low-code, la carpeta se ve igual por afuera. Lo único que cambia entre los 10 repos es el contenido real dentro de `docs/` (distinto por stack) y `.sdd/vars.md` (dos o tres líneas por proyecto). Todo lo demás —estructura, comandos, plantilla de spec— viene del mismo lugar: el hub.

```mermaid
flowchart TD
    HUB["JKMate-Knowledge<br/>Plantillas + convenciones"]

    subgraph SAT["Repo satélite — misma anatomía en los 10 proyectos"]
        AGENTS["AGENTS.md<br/>Contexto para agentes de IA"]
        DOCS["docs/ y specs/<br/>Arquitectura, ADRs, specs del proyecto"]
        VARS[".sdd/vars.md<br/>Lo único específico del repo"]
        CMD[".claude/commands/<br/>Generado, nunca editado a mano"]
    end

    HUB --> SAT
```

### Qué hace cada pieza

- **`AGENTS.md` + `.ai/context.md`** — contexto permanente para cualquier agente de IA que trabaje en el repo: objetivo del sistema, stack, restricciones, estado actual (resumido, con link a `docs/CHANGELOG.md`).
- **`docs/` y `specs/`** — arquitectura, decisiones (ADRs), features documentadas, y las specs del proyecto siguiendo la plantilla única del hub (`spec-template.md`).
- **`.sdd/vars.md`** — lo único realmente específico de este repo: restricciones puntuales, framework de testing (si hay), y si aplica un plan por fases. Todo lo demás se hereda del hub.
- **`.claude/commands/`** — generado automáticamente combinando `comandos-template/` del hub con `.sdd/vars.md` del proyecto, vía `render-commands.ps1`. Nunca se edita a mano: se pisa en el próximo render.

Mejorar algo común a los 10 repos (por ejemplo, agregar una sección nueva al formato de spec) significa editar **un solo archivo** en el hub y volver a renderizar — no tocar 10 copias.
