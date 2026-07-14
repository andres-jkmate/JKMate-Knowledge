# Objetivo

Inicializar un repositorio **nuevo y vacío** como proyecto basado en Spec Driven Development.

A diferencia de [init.md](init.md) (pensado para repos existentes, donde todo se infiere del código), acá no hay código para analizar. Toda la información sale de una **entrevista interactiva** con el usuario.

No inventar información. Si el usuario no tiene una respuesta todavía, marcar la sección como `Pendiente de definir` en lugar de completarla con un supuesto.

---

# Fase 0: Entrevista al usuario

Antes de crear cualquier archivo, preguntar al usuario. Hacerlo en bloques (no las 20 preguntas juntas) y esperar respuesta antes de avanzar al siguiente bloque. Aceptar "no sé" / "definir después" como respuesta válida.

### Bloque 1 — Identidad del proyecto

- Nombre del proyecto.
- Objetivo del sistema en una oración: ¿qué problema resuelve o para quién es?
- Dominio de negocio en el que vive (ej: gestión de talleres, facturación, logística).

### Bloque 2 — Tipo y stack

- Tipo de proyecto: API/backend, worker/servicio, aplicación Delphi, frontend, librería, otro.
- Lenguaje y framework, con versiones si ya están decididas.
- ¿Sigue alguna convención ya documentada en JKMate-Knowledge (Firebird, .NET Core, JK3, Delphi)? Si sigue una, referenciarla en vez de repetirla.

### Bloque 3 — Datos y persistencia

- ¿Va a tener base de datos? ¿Cuál (Firebird, SQL Server, ninguna por ahora)?
- Si ya se sabe: dialecto/charset, ORM o cliente de acceso a datos.
- ¿Hay autenticación? ¿De qué tipo (JWT, Windows Auth, API Key, ninguna todavía)?

### Bloque 4 — Estructura y alcance inicial

- ¿El usuario ya tiene una estructura de carpetas en mente, o usamos la estructura estándar sugerida según el tipo de proyecto (ver [repo-init.md](repo-init.md), sección "Adaptaciones por tipo de proyecto")?
- ¿Existen ya uno o más módulos/features que se sepa que van a existir? (Opcional — si no hay nada definido todavía, se documenta la carpeta `docs/features/` vacía y se completa a medida que se escriben specs).

### Bloque 5 — Restricciones y testing

- Restricciones que ya se conocen para agentes de IA que trabajen en el proyecto (ej: "no usar ORM", "no tocar tal servicio externo sin aprobación").
- Estrategia de testing planeada (unitarios, integración, manual, ninguna definida todavía).

Con las respuestas de estos 5 bloques se ejecutan las fases siguientes.

---

# Fase 1: Generar AGENTS.md

Completar con lo relevado en la entrevista:

- Objetivo del sistema.
- Stack tecnológico.
- Estructura del proyecto (la acordada en el Bloque 4).
- Patrones a seguir (si se referenció una convención existente de JKMate-Knowledge, citarla).
- Convenciones de nombres.
- Manejo de datos.
- Librerías principales.
- Restricciones para futuros agentes.
- Estrategia de testing.

Cualquier sección sin respuesta del usuario: `Pendiente de definir`.

---

# Fase 2: Documentar arquitectura objetivo

Crear:

docs/architecture/

Como el proyecto está vacío, esto documenta la arquitectura **planeada**, no una existente. Aclarar esto en el encabezado de cada archivo.

Generar:

- overview.md que describa:
  Objetivo de la aplicación.
  Estructura general prevista.
  Flujo de datos previsto.
  Componentes principales previstos.
  Dependencias externas conocidas.
  Servicios a utilizar.
  Autenticación (si aplica).
  Persistencia (si aplica).
  Comunicación entre capas.

Crear los archivos adicionales que apliquen según el Bloque 2/3 de la entrevista:

- frontend.md (si hay interfaz de usuario)
- backend.md (si hay lógica de negocio en API/worker/service)
- database.md (si hay base de datos)
- dependencies.md (si ya hay integraciones externas conocidas)

Usar diagramas Mermaid cuando ayuden a la comprensión, aunque describan un flujo todavía no implementado.

---

# Fase 3: ADRs

Crear:

docs/decisions/

A diferencia de init.md (donde las decisiones se infieren del código existente), acá las decisiones son las que el usuario tomó durante la entrevista: elección de stack, de base de datos, de arquitectura, etc.

Generar un ADR por cada decisión relevante, con formato:

```
# Contexto
# Decisión
# Consecuencias
```

Marcar el estado real de la decisión:

- "Decidida" si el usuario la confirmó en la entrevista.
- "Pendiente" si todavía no se definió y se documenta como algo a resolver antes de la primera spec.

---

# Fase 4: Módulos funcionales (si aplica)

Crear:

docs/features/

Si en el Bloque 4 el usuario mencionó módulos/features ya conocidos, generar un archivo por módulo:

<modulo>.md

Incluir, con lo que ya se sepa (el resto queda `Pendiente de definir`):

```
# Propósito
# Casos de uso
# Pantallas (si existen)
# Componentes (si existen)
# Endpoints (si existen)
# Reglas de negocio
# Dependencias (si existen)
```

Si no hay módulos definidos todavía, dejar la carpeta creada con un `docs/features/README.md` que explique que se irá completando a medida que se aprueben specs (ver [flujo-specs.md](flujo-specs.md)).

---

# Fase 5: README

Generar README.md profesional con lo relevado:

- Descripción
- Instalación (si ya se conoce el setup; si no, dejar placeholder con TODO)
- Variables de entorno (si ya se conocen)
- Scripts (si ya existen)
- Estructura
- Ejecución
- Testing

No inventar pasos de instalación ni scripts que el usuario no confirmó.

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

Crear specs/template/spec-template.md con las siguientes secciones en orden (mismo formato que usan el resto de los repos, ver [repo-init.md](repo-init.md)):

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

Tabla de navegación con una fila por documento ya generado en las Fases 2 a 4. En un repo recién creado va a estar casi vacía (poco o nada en `docs/decisions/` y `docs/features/` todavía) — igual crearla, con una sección de `specs/` vacía, para que ya exista el lugar donde el comando `/spec` (instalado en la Fase 8) va a agregar una fila por cada spec nueva.

Crear:

docs/CHANGELOG.md

Historial cronológico de alto nivel, todavía vacío o con una única entrada inicial ("Alta del repositorio con estructura SDD", fecha de hoy). Este archivo es el que va a absorber, de acá en adelante, el detalle narrativo de cada spec cerrada — así `AGENTS.md` ("Estado de implementación actual") y `.ai/context.md` ("Estado actual") pueden quedar cortos (2-4 líneas: estado global + link a este changelog) en vez de ir acumulando un párrafo por fase.

---

# Fase 8: Instalar comandos de Claude Code

Si en la entrevista se determinó que el proyecto va a usar Claude Code (o el usuario lo confirma en este punto), copiar los comandos genéricos de [comandos-template/](comandos-template/) (`spec.md`, `work.md` y `roadmap.md`) a `.claude/commands/` de este repositorio.

`spec.md` y `work.md` tienen placeholders que hay que resolver con lo relevado en la entrevista (Fase 0). `roadmap.md` no tiene placeholders — se copia tal cual, sin adaptar.

- `{{RESTRICCIONES_PROYECTO}}` → reemplazar por las restricciones del Bloque 5. Si todavía no hay ninguna definida, dejar una lista mínima con lo que sí se sabe (ej. "Dapper obligatorio, no EF" si se referenció una convención) y aclarar que se irá completando.
- `{{TESTING_FRAMEWORK}}` → según la estrategia de testing del Bloque 5; si el usuario respondió "ninguna definida todavía", agregar una aclaración para no proponer un framework hasta que se decida.
- `{{PLAN_POR_FASES}}` y `{{ARGUMENT_HINT_FASE}}` → si el proyecto va a tener un plan de trabajo por fases (poco común en un repo recién creado, pero puede pasar si ya existe un roadmap), agregar el párrafo que distingue "número de fase" de "funcionalidad nueva" y sumar `, o número de fase de <archivo-del-plan>` al `argument-hint`. Si no aplica, eliminar ambos placeholders.

Si el proyecto no va a usar Claude Code, omitir esta fase y aclararlo en el resumen final (Fase 9). Si en la entrevista el usuario mencionó un plan por fases, sugerir correr `/roadmap` para volcarlo a `docs/roadmap.md` una vez instalados los comandos.

---

# Fase 9: Confirmación final

Antes de dar por terminado el proceso:

1. Mostrar al usuario un resumen de las respuestas usadas y de todo lo marcado como `Pendiente de definir`.
2. Preguntar si quiere completar ahora algo de lo pendiente o dejarlo para más adelante.
3. Listar los archivos y carpetas creados.

---

# Restricciones

No crear código de producción ni scaffolding de código (esto es solo documentación y estructura).

No inventar información que el usuario no proveyó ni infirió del código, porque no hay código.

Todo lo que no se haya definido en la entrevista debe quedar marcado explícitamente como `Pendiente de definir`.

No avanzar a la siguiente fase sin haber completado la entrevista (Fase 0).
