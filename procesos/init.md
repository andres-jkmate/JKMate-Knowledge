# Objetivo

Convertir este repositorio existente a un proyecto basado en Spec Driven Development.
No modificar código funcional.
Crear únicamente documentación, estructura de carpetas y plantillas.

---

# Fase 1: Generar AGENTS.md

Analizar todo el repositorio y generar AGENTS.md.

Debe contener:

- Objetivo del sistema.
- Stack tecnológico.
- Estructura del proyecto.
- Patrones observados.
- Convenciones de nombres.
- Manejo de datos.
- Librerías principales.
- Restricciones para futuros agentes.
- Estrategia de testing.

No inventar información.

---

# Fase 2: Documentar arquitectura

Crear:

docs/architecture/

Generar:

- overview.md que descibra:
  Objetivo de la aplicación.
  Estructura general.
  Flujo de datos.
  Componentes principales.
  Dependencias externas.
  Servicios utilizados.
  Autenticación.
  Persistencia.
  Comunicación entre capas

- frontend.md
- backend.md
- database.md
- dependencies.md

Describir únicamente lo que existe.

Usar diagramas Mermaid cuando sea útil.

---

# Fase 3: ADRs

Crear:

docs/decisions/

Detectar decisiones arquitectónicas importantes.

Generar ADRs con formato:

# Contexto
# Decisión
# Consecuencias

Marcar como "Inferida" cualquier decisión no evidente.

---

# Fase 4: Detectar módulos funcionales

Crear:

docs/features/

Detectar automáticamente los módulos funcionales.

Para cada módulo generar un archivo:

<modulo>.md

Incluir:

# Propósito
# Casos de uso
# Pantallas (si existen)
# Componentes (si existen)
# Endpoints (si existen)
# Reglas de negocio
# Dependencias (si existen)

Documentar el comportamiento observable.

# Fase 5: README

Generar README.md profesional.

Debe incluir:

- Descripción
- Instalación
- Variables de entorno
- Scripts
- Estructura
- Ejecución
- Testing

No inventar información.

---

# Fase 6: Contexto permanente

Crear:

.ai/context.md

Debe resumir:

- Dominio del negocio
- Objetivo
- Stack
- Principios
- Restricciones
- Librerías críticas

Máximo 100 líneas.

---

# Crear estructura

docs/
    architecture/
    decisions/
    features/
    conventions/
    INDEX.md       (Fase 7)
    CHANGELOG.md   (Fase 7)

specs/
    template/

.ai/
    prompts/

Crear carpetas faltantes.

Crear specs/template/spec-template.md con las siguientes secciones en orden:

```
**Estado:** Borrador | En revisión | Aprobado | Completado
**Fecha:** YYYY-MM-DD
**Autor:** Nombre

## Contexto
## Objetivo
## Alcance
| Incluido | Excluido |
## Requerimientos funcionales
| ID    | Descripción |
| RF-01 | ...         |
## Restricciones
| ID   | Descripción |
| R-01 | ...         |
## Casos de error
| ID    | Descripción | Respuesta esperada |
| CE-01 | ...         | ...                |
## Flujo de usuario
## Esquema de datos
*(solo si hay cambios en BD)*
## Componentes involucrados
| Componente | Tipo | Cambio requerido |
## Tests esperados
| ID   | Descripción |
| T-01 | ...         |
## Preguntas abiertas
- [ ] ...
## Historia de cambios
| Fecha | Cambio |
```

---

# Fase 7: Índice y changelog

Crear:

docs/INDEX.md

Tabla de navegación con una fila por documento ya generado en las Fases 2 a 4 (`docs/architecture/`, `docs/decisions/` con su estado, `docs/features/`, `docs/conventions/`) más una sección de `specs/` (vacía todavía, se completa a medida que se creen specs con el comando `/spec` — ver [comandos-template/spec.md](comandos-template/spec.md)). Objetivo: que un agente pueda decidir qué documento abrir sin tener que leer todos los archivos de `docs/` y `specs/` primero.

Crear:

docs/CHANGELOG.md

Historial cronológico de alto nivel. Para un repo existente, una única entrada inicial ("Alta de estructura SDD", fecha de hoy) alcanza — no reconstruir el historial previo del proyecto si no está documentado en ningún lado. Este archivo es el que absorbe, de acá en adelante, el detalle narrativo de cada spec cerrada — así `AGENTS.md` ("Estado de implementación actual") y `.ai/context.md` ("Estado actual") pueden quedar cortos (2-4 líneas: estado global + link a este changelog) en vez de ir acumulando un párrafo por fase, que es lo que los infla con el tiempo.

Si alguna de las dos secciones de estado ya tiene contenido detallado de fases previas (poco probable en Fase 1 de un `init.md` recién corrido, pero puede pasar si se re-ejecuta este proceso sobre un repo que ya tenía documentación), migrar ese detalle a `docs/CHANGELOG.md` y dejar solo el resumen corto en `AGENTS.md`/`.ai/context.md`.

---

# Fase 8: Instalar comandos de Claude Code

Copiar los comandos genéricos de [comandos-template/](comandos-template/) (`spec.md`, `work.md` y `roadmap.md`) a `.claude/commands/` de este repositorio.

`spec.md` y `work.md` tienen placeholders que hay que resolver con información real de este proyecto, relevada en las fases anteriores. `roadmap.md` no tiene placeholders — se copia tal cual, sin adaptar.

- `{{RESTRICCIONES_PROYECTO}}` → reemplazar por la lista real de restricciones documentada en `AGENTS.md` (Fase 1), en el mismo formato que usan `spec.md`/`work.md` de otros proyectos (lista con justificación breve si aplica).
- `{{TESTING_FRAMEWORK}}` → si el proyecto no tiene testing automatizado (ver "Estrategia de testing" en `AGENTS.md`), agregar una aclaración para no proponer un framework que no se usa (ej. "No hay framework de testing automatizado en este proyecto, no proponer xUnit/NUnit/Jest salvo indicación explícita"); si sí lo tiene, dejar vacío o mencionar el framework real.
- `{{PLAN_POR_FASES}}` y `{{ARGUMENT_HINT_FASE}}` → si el proyecto tiene un plan de trabajo por fases (ej. `docs/migration-plan.md` o un roadmap similar detectado en el código/documentación), agregar un párrafo que explique cómo distinguir "número de fase del plan" de "funcionalidad nueva fuera del plan", y sumar `, o número de fase de <archivo-del-plan>` al `argument-hint`. Si no existe un plan por fases, eliminar ambos placeholders y su mención (dejar el comando enfocado solo en funcionalidades nuevas).

Si el repositorio no usa Claude Code (no hay evidencia de `.claude/` ni se puede confirmar con el usuario), omitir esta fase y aclararlo en el resumen final. Si el repositorio ya tiene un plan por fases detectado (o el usuario confirma que lo va a tener), sugerir correr `/roadmap` para volcarlo a `docs/roadmap.md` una vez instalados los comandos.

---

# Restricciones

No modificar código de producción.

No hacer refactors.

No agregar funcionalidades.

No eliminar archivos.

Documentar solamente lo que pueda inferirse del código existente.

Si algo no puede determinarse, indicarlo explícitamente.