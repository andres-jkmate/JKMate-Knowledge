# Inicializar un repositorio con SDD

Guía para incorporar cualquier repositorio (nuevo o existente) al flujo de Spec Driven Development.

Ver [flujo-specs.md](flujo-specs.md) para entender la metodología completa.

---

## Paso 0: Clonar como hermano de JKMate-Knowledge

Antes de cualquier otra cosa, asegurate de que este repositorio y `JKMate-Knowledge` estén clonados en la misma carpeta padre (hermanos), y abrí VS Code con un workspace multi-root que incluya ambos. Esto es lo que le permite tanto a `render-commands.ps1` como a Claude Code (con `@JKMate-Knowledge/...`) referenciar el hub sin copiarlo dentro de este repo.

Ver [`workspace-guide.md`](workspace-guide.md) para la convención de carpetas y un `.code-workspace` de ejemplo.

---

## Opción A: Con IA, analizando código (recomendado para repos existentes)

1. Abrí Claude Code en la raíz del repositorio.
2. Pegá el contenido de [prompt-init.md](prompt-init.md), reemplazando `{{nombre-repositorio}}`.
3. El agente analiza el código, crea toda la estructura y documentación, y genera `.sdd/vars.md` con los valores relevados.
4. Si `JKMate-Knowledge` está disponible como hermano, el agente corre `render-commands.ps1 -Proyecto .` para generar `.claude/commands/`.
5. Revisá cada archivo generado y corregí lo que sea incorrecto o incompleto.

---

## Opción B: Con IA, interactiva (recomendado para repos nuevos y vacíos)

Para un repositorio recién creado no hay código que analizar, así que el agente releva la información preguntándole al usuario en lugar de inferirla.

1. Abrí Claude Code en la raíz del repositorio (puede estar vacío).
2. Pegá el contenido de [prompt-init-nuevo.md](prompt-init-nuevo.md), reemplazando `{{nombre-repositorio}}`.
3. El agente te va a entrevistar en bloques (identidad del proyecto, stack, datos y persistencia, estructura, restricciones y testing) siguiendo [init-nuevo.md](init-nuevo.md).
4. Respondé cada bloque; si no sabés algo todavía, decilo — queda marcado como "Pendiente de definir" en vez de inventarse.
5. El agente crea la estructura, la documentación y `.sdd/vars.md` con base en tus respuestas, corre el render si corresponde, y te muestra un resumen final, incluyendo lo que quedó pendiente.
6. Completá lo pendiente a medida que el proyecto avance.

---

## Opción C: Manual (recomendado para repos muy simples o sin acceso a un agente de IA)

### Paso 1: Crear la estructura de carpetas

```
docs/
  architecture/
  decisions/
  features/
  conventions/
specs/
  template/
.ai/
  prompts/
.sdd/
```

En PowerShell:

```powershell
$dirs = @(
  "docs\architecture", "docs\decisions", "docs\features", "docs\conventions",
  "specs\template", ".ai\prompts", ".sdd"
)
foreach ($d in $dirs) { New-Item -ItemType Directory -Force $d }
```

### Paso 2: Crear AGENTS.md

Archivo en la raíz del repo. Es la guía principal para cualquier agente de IA que trabaje en el proyecto.

Secciones obligatorias:

- **Objetivo del sistema** — qué hace la aplicación en una oración
- **Stack tecnológico** — lenguajes, frameworks, versiones exactas
- **Estructura del proyecto** — directorios principales y archivos clave
- **Patrones observados** — cómo está organizado el código, qué patrones usa
- **Convenciones de nombres** — tablas, clases, archivos, variables
- **Manejo de datos** — BD, archivos de configuración, persistencia
- **Librerías principales** — nombre y versión de las dependencias críticas
- **Restricciones para futuros agentes** — qué NO hacer (ejemplos: "no usar ORM", "no tocar el trigger X", "no modificar el esquema sin spec aprobada")
- **Estrategia de testing** — cómo se valida el comportamiento (tests automáticos, manuales, etc.)

Si el proyecto no tiene información disponible para alguna sección, indicarlo explícitamente. No inventar.

### Paso 3: Crear docs/architecture/overview.md

Describir el sistema tal como existe hoy:

- Objetivo de la aplicación
- Estructura general y flujo de datos principal
- Componentes y capas
- Dependencias externas
- Autenticación (si aplica)
- Persistencia (BD, archivos, caché)

Crear los archivos adicionales que apliquen al proyecto:

| Archivo | Cuándo crearlo |
|---------|---------------|
| `backend.md` | Si hay lógica de negocio en código (API, worker, service) |
| `frontend.md` | Si hay interfaz de usuario |
| `database.md` | Si hay esquema de BD complejo o múltiples BDs |
| `dependencies.md` | Si hay muchas dependencias externas o integraciones |

Usar diagramas Mermaid cuando ayuden a la comprensión.

### Paso 4: Documentar convenciones

Crear `docs/conventions/naming.md` con las convenciones de nombres reales del proyecto:

- Nombres de tablas, columnas, stored procedures
- Nombres de clases, métodos, variables
- Nombres de archivos y carpetas
- Prefijos y sufijos usados

Si el proyecto sigue convenciones ya documentadas en JKMate-Knowledge (Firebird, .NET Core, JK3), referenciarlas en lugar de repetirlas.

### Paso 5: Copiar la plantilla de specs

Copiar tal cual [`JKMate-Knowledge/procesos/spec-template.md`](spec-template.md) a `specs/template/spec-template.md` de este repositorio. No redefinir la estructura acá — es la misma plantilla base para todos los proyectos. Si este proyecto necesita algo distinto (por ejemplo, una sección extra), la forma correcta es proponerlo como cambio a `spec-template.md` en el hub, no reescribir la copia local por separado.

### Paso 6: Crear .ai/context.md

Máximo 100 líneas. Es el resumen rápido para orientar a cualquier IA.

Incluir:

- Dominio del negocio (en qué contexto vive esta aplicación)
- Objetivo del sistema
- Stack tecnológico resumido
- Arquitectura en 2-3 oraciones
- Restricciones críticas (las cosas que un agente no debe hacer)
- Librerías o componentes clave que requieren atención especial

### Paso 7: Crear o actualizar README.md

Si el README no existe o es insuficiente, incluir:

- Descripción del proyecto
- Requisitos (SO, runtime, BD, etc.)
- Instalación paso a paso
- Variables de entorno o archivos de configuración
- Cómo ejecutar en desarrollo
- Cómo ejecutar en producción / desplegar
- Estructura de carpetas principales
- Testing (qué existe, cómo correrlo)

### Paso 8: Crear docs/INDEX.md y docs/CHANGELOG.md

`docs/INDEX.md` — tabla de navegación con una fila por documento ya creado en los pasos 3 y 4 (`architecture/`, `decisions/` con su estado, `conventions/`) y por cada módulo de `docs/features/`, más una sección de `specs/` (vacía si todavía no hay ninguna).

`docs/CHANGELOG.md` — historial cronológico de alto nivel. Alcanza con una entrada inicial ("Alta de estructura SDD", fecha de hoy) si el repo no tenía documentación previa. Este archivo va a ir absorbiendo, de acá en adelante, el detalle narrativo de cada spec cerrada (ver [comandos-template/work.md](comandos-template/work.md)) — así el "Estado actual" de `AGENTS.md` y `.ai/context.md` puede quedar corto en vez de crecer con un párrafo por spec.

### Paso 9: Generar .sdd/vars.md y renderizar comandos (si el proyecto usa Claude Code)

No copiar ni editar a mano ningún archivo de [comandos-template/](comandos-template/) (`spec.md`, `work.md`, `roadmap.md`, `describir.md`, `requerimiento.md`). En su lugar:

1. Crear `.sdd/vars.md` en la raíz de este repositorio a partir de [`vars-template.md`](vars-template.md), completando `RESTRICCIONES_PROYECTO`, `TESTING_FRAMEWORK`, `ESTRUCTURA_MODULO`, `ARCHIVOS_FUENTE` y `TIPO_COMPONENTE_BACKEND` con información real del proyecto (nunca dejarlos vacíos del todo — si no aplica algo, decirlo explícitamente), `RESTRICCIONES_SOLO_LECTURA` si el repo tiene artefactos generados que no se editan a mano, y `PLAN_POR_FASES`/`ARGUMENT_HINT_FASE` solo si el proyecto tiene un plan de trabajo por fases.
2. Correr, desde la raíz de este repositorio:

   ```powershell
   ..\JKMate-Knowledge\procesos\render-commands.ps1 -Proyecto .
   ```

3. Confirmar que `.claude/commands/spec.md`, `work.md`, `roadmap.md`, `describir.md` y `requerimiento.md` quedaron sin placeholders `{{...}}` sin resolver.

Si el proyecto ya tiene un plan por fases, sugerir correr `/roadmap` para volcarlo a `docs/roadmap.md` una vez renderizados los comandos.

Ver [`intake-tickets.md`](intake-tickets.md) para cómo `describir`/`requerimiento` se integran al tratamiento de tickets de cliente, y qué repo destino les corresponde a los tickets que toquen este proyecto.

### Paso 10: Commit inicial

```bash
git add docs/ specs/ .ai/ .sdd/ AGENTS.md README.md .claude/
git commit -m "docs: inicializar estructura SDD"
```

---

## Adaptaciones por tipo de proyecto

### Backend .NET Core (API, microservicio)

En `AGENTS.md` documentar:
- Versión de .NET y SDK
- Estructura de capas (Controllers, Services, Repositories, etc.)
- Convención de rutas y endpoints
- Autenticación (JWT, Windows Auth, API Key, etc.)
- Cliente de BD (Dapper, EF Core, ADO.NET, FirebirdClient, etc.)
- Logging: proveedor (Serilog, NLog) y destino (Seq, archivo, consola)
- Configuración: `appsettings.json`, User Secrets, variables de entorno

En `docs/architecture/backend.md`:
- Diagrama de capas con Mermaid
- Convención de respuesta de la API (estructura del JSON de respuesta, códigos HTTP)
- Manejo de errores y excepciones

### Worker .NET Core / .NET Framework

En `AGENTS.md` documentar:
- Tipo de host (BackgroundService, Windows Service, Worker Service, servicio legacy)
- Trigger de ejecución (timer, evento, polling, cola de mensajes)
- Qué hace el worker en cada ciclo
- Manejo de errores y política de reintentos
- Archivos de configuración (`appsettings.json` o `app.config`)
- Dependencias externas (SMTP, API de terceros, colas, BD destino)
- Efectos secundarios permanentes (qué modifica, qué envía)

Restricciones típicas para agentes:
- No cambiar el intervalo de ejecución sin spec
- No modificar la lógica de reintentos sin entender el contrato con el sistema externo

### Aplicación Delphi

En `AGENTS.md` documentar:
- Versión de Delphi y target (VCL, FMX, consola, DLL)
- Estructura de units (forms, data modules, lógica de negocio, acceso a datos)
- Componentes de acceso a datos (IBX, FireDAC, dbExpress, ADO)
- Componentes de terceros relevantes (DevExpress, FastReport, etc.)
- Cómo se despliega (exe standalone, instalador, BPL compartidos)
- Relación con la BD: conexión directa, vía stored procedures, ambas

En `docs/conventions/naming.md`:
- Convención de nombres de units, forms, data modules
- Prefijos de variables (variables de formulario, variables de instancia, etc.)

### Proyectos con Firebird

Siempre documentar en `AGENTS.md`:
- Versión de Firebird y Dialect (1 o 3)
- Charset de la BD
- Si la lógica de negocio vive en SPs o en el código de la aplicación
- Convención de nombres: tablas, stored procedures, generadores, triggers, excepciones, dominios
- Restricciones DDL específicas (Firebird no tiene DDL transaccional completo)
- Si existe un trigger DDL de auditoría, describirlo como restricción crítica

### Repo Intake (punto de entrada de tickets)

Caso especial: no contiene código de producto, solo triage y trazabilidad de tickets. Ver [`intake-tickets.md`](intake-tickets.md) para el diseño completo antes de crear este repo.

Diferencias respecto de un repo satélite normal:

- `AGENTS.md` debe dejar explícito que este repo no propone ni implementa cambios de código — solo decide a qué repo(s) deriva cada ticket.
- Además de la estructura estándar, crear `docs/tickets/INDEX.md` (tabla maestra de tickets, inicialmente vacía) y `docs/catalogo-repos.md`, copiado tal cual desde [`catalogo-repos-template.md`](catalogo-repos-template.md).
- El único comando de este repo es `/intake`, copiado tal cual desde [`intake-comando-template.md`](intake-comando-template.md) a `.claude/commands/intake.md` — **no** pasa por `render-commands.ps1` (no tiene placeholders que resolver; ver la explicación en `intake-tickets.md`).
- En `.sdd/vars.md`: `RESTRICCIONES_PROYECTO` = algo como "este repo no contiene código de producto, no proponer cambios de código"; `TESTING_FRAMEWORK` = "no aplica"; `ESTRUCTURA_MODULO`/`ARCHIVOS_FUENTE`/`TIPO_COMPONENTE_BACKEND` = "no aplica — este repo no tiene módulos de producto" (igual se completan `spec.md`/`work.md`/`roadmap.md` si este repo llegara a necesitar specs propias, ej. para evolucionar el propio flujo de intake).

---

## Checklist de validación

Antes de crear la primera spec, verificar:

- [ ] Este repo y `JKMate-Knowledge` están clonados como hermanos y hay un `.code-workspace` que abre ambos
- [ ] `AGENTS.md` existe en la raíz con todas las secciones
- [ ] `docs/architecture/overview.md` describe la arquitectura real del proyecto (o la planeada, si es un repo nuevo vacío)
- [ ] `docs/conventions/naming.md` documenta las convenciones vigentes
- [ ] `specs/template/spec-template.md` existe y es copia literal de `spec-template.md` del hub
- [ ] `.ai/context.md` existe y tiene menos de 100 líneas
- [ ] `README.md` existe, es correcto y está actualizado
- [ ] `docs/INDEX.md` existe y referencia todo lo creado en `docs/` (y las specs de `specs/`, si ya hay alguna)
- [ ] `docs/CHANGELOG.md` existe, con al menos la entrada inicial de alta de la estructura SDD
- [ ] `.sdd/vars.md` existe, con `RESTRICCIONES_PROYECTO`, `TESTING_FRAMEWORK`, `ESTRUCTURA_MODULO`, `ARCHIVOS_FUENTE` y `TIPO_COMPONENTE_BACKEND` sin dejar vacíos del todo
- [ ] Si el proyecto usa Claude Code: `.claude/commands/spec.md`, `work.md`, `roadmap.md`, `describir.md` y `requerimiento.md` existen, generados por `render-commands.ps1`, sin placeholders `{{...}}` sin resolver
- [ ] Si el repo empezó vacío (Opción B), no quedan secciones críticas sin resolver marcadas como "Pendiente de definir"
- [ ] Todo commiteado en `main`

Cuando el checklist esté completo, el repositorio está listo para SDD.
Para crear la primera spec, usá el comando `/spec` de Claude Code, ver [comandos-template/spec.md](comandos-template/spec.md).
