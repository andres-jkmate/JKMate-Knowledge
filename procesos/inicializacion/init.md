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

- overview.md que describa:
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

```
# Contexto
# Decisión
# Consecuencias
```

Marcar como "Inferida" cualquier decisión no evidente.

---

# Fase 4: Detectar módulos funcionales

Crear:

docs/features/

Detectar automáticamente los módulos funcionales.

Para cada módulo generar un archivo:

<modulo>.md

Incluir:

```
# Propósito
# Casos de uso
# Pantallas (si existen)
# Componentes (si existen)
# Endpoints (si existen)
# Reglas de negocio
# Dependencias (si existen)
```

Documentar el comportamiento observable.

---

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

.sdd/

Crear carpetas faltantes.

Copiar tal cual el contenido de [`JKMate-Knowledge/procesos/spec-template.md`](../spec-template.md) a `specs/template/spec-template.md` de este repositorio. No redefinir la estructura de la spec acá: si algo de esa plantilla no se ajusta bien a este proyecto, la forma correcta de resolverlo es editar `spec-template.md` en el hub (afecta a todos los proyectos por igual) o documentar la excepción puntual en `docs/conventions/` — nunca reescribir la copia local por separado, porque eso es exactamente la duplicación que queremos evitar.

---

# Fase 7: Índice y changelog

Crear:

docs/INDEX.md

Tabla de navegación con una fila por documento ya generado en las Fases 2 a 4 (`docs/architecture/`, `docs/decisions/` con su estado, `docs/features/`, `docs/conventions/`) más una sección de `specs/` (vacía todavía, se completa a medida que se creen specs con el comando `/spec` — ver [`comandos-template/spec.md`](../comandos-template/spec.md)). Objetivo: que un agente pueda decidir qué documento abrir sin tener que leer todos los archivos de `docs/` y `specs/` primero.

Crear:

docs/CHANGELOG.md

Historial cronológico de alto nivel. Para un repo existente, una única entrada inicial ("Alta de estructura SDD", fecha de hoy) alcanza — no reconstruir el historial previo del proyecto si no está documentado en ningún lado. Este archivo es el que absorbe, de acá en adelante, el detalle narrativo de cada spec cerrada — así `AGENTS.md` ("Estado de implementación actual") y `.ai/context.md` ("Estado actual") pueden quedar cortos (2-4 líneas: estado global + link a este changelog) en vez de ir acumulando un párrafo por fase.

Si alguna de las dos secciones de estado ya tiene contenido detallado de fases previas, migrar ese detalle a `docs/CHANGELOG.md` y dejar solo el resumen corto en `AGENTS.md`/`.ai/context.md`.

---

# Fase 8: Generar .sdd/vars.md y renderizar comandos

Si el proyecto va a usar Claude Code, no copiar ni editar archivos de `.claude/commands/` a mano. En su lugar:

1. Crear `.sdd/vars.md` en la raíz del repo con los valores relevados en las fases anteriores. Usar como modelo [`vars-template.md`](../vars-template.md) del hub. Formato:

   ```markdown
   ## RESTRICCIONES_PROYECTO
   - <restricción 1, con justificación breve si aplica>
   - <restricción 2>

   ## TESTING_FRAMEWORK
   <framework real usado en el proyecto>

   ## PLAN_POR_FASES
   <vacío si no hay un plan por fases documentado — se elimina el bloque entero al renderizar>

   ## ARGUMENT_HINT_FASE
   <vacío si no aplica>
   ```

   - `RESTRICCIONES_PROYECTO` y `TESTING_FRAMEWORK` **nunca se dejan vacíos del todo**: si no hay nada real que decir (ej. no hay testing automatizado), escribirlo explícitamente — "Sin framework de testing automatizado. No proponer xUnit/NUnit/Jest salvo indicación explícita." — para que el comando `/spec` no asuma algo que no existe.
   - `PLAN_POR_FASES` y `ARGUMENT_HINT_FASE` sí pueden quedar vacíos: el render los borra junto con el texto que los rodea.

2. Si `JKMate-Knowledge` está disponible como carpeta hermana de este repo (ver [`workspace-guide.md`](../workspace-guide.md)), correr desde la raíz del proyecto:

   ```powershell
   ..\JKMate-Knowledge\procesos\render-commands.ps1 -Proyecto .
   ```

3. Verificar que `.claude/commands/spec.md`, `work.md` y `roadmap.md` se generaron sin placeholders `{{...}}` sin resolver — el script avisa por consola si queda alguno.

Si el proyecto no va a usar Claude Code, o `JKMate-Knowledge` todavía no está clonado como hermano, omitir esta fase y aclararlo en el resumen final (Fase 9). El `.sdd/vars.md` se puede crear igual, para correr el render más adelante.

---

# Restricciones

No modificar código de producción.

No hacer refactors.

No agregar funcionalidades.

No eliminar archivos.

Documentar solamente lo que pueda inferirse del código existente.

Si algo no puede determinarse, indicarlo explícitamente.
