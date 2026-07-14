# Flujo de especificaciones JKMate

## Regla fundamental

> **Ninguna tarea de desarrollo comienza sin una spec aprobada.**

La spec es la fuente de verdad. Si no está escrita, no existe.

## ¿Quién escribe las specs?

Los **asesores técnicos** son responsables de crear las specs.
Los **devs senior** las revisan y aprueban via PR.

## El flujo paso a paso

```
1. NECESIDAD
   Asesor técnico o atención al cliente detecta una necesidad
      ↓
2. SPEC
   Asesor crea un archivo .md en la carpeta correspondiente
   usando la plantilla disponible en migracion-delphi/specs/_plantilla.md
      ↓
3. PR DE SPEC
   Se abre un Pull Request con la spec
   Título: "spec: [descripción breve]"
      ↓
4. REVIEW
   Al menos 1 dev senior del área revisa y aprueba
   El debate técnico ocurre en los comentarios del PR
      ↓
5. MERGE
   La spec queda en main = está aprobada para desarrollar
      ↓
6. DESARROLLO
   El dev referencia la spec en su PR de código:
   "Spec: [ruta/al/archivo.md]"
      ↓
7. DONE
   PR de código mergeado. La spec se actualiza si el resultado difirió.
   ```

## Estructura de carpetas por tipo de spec

| Tipo de cambio | Dónde crear la spec |
|----------------|---------------------|
| Migración Delphi → SP | `migracion-delphi/specs/` |
| Nuevo SP o modificación de BD | `firebird/` |
| Convenciones de lenguaje | `lenguajes/` |
| Proceso de trabajo | `procesos/` |

## Plantilla de commit para PRs de código

Todo PR de código debe incluir en su descripción:

```
Spec: <ruta relativa en JKMate-Knowledge>
Ejemplo: Spec: migracion-delphi/specs/modulo-ventas.md
```

## Lo que NO es una spec

- Un mensaje de WhatsApp o email describiendo qué hay que hacer
- Un comentario verbal en una reunión
- Un Issue de GitHub sin archivo .md en este repo

Si no está en este repositorio, no es una spec.

---

## Ciclo de vida de una spec

| Estado | Significado |
|--------|-------------|
| `Borrador` | En redacción o incompleta |
| `En revisión` | PR abierto, recibiendo feedback |
| `Aprobado` | Mergeada a main, lista para implementar |
| `Completado` | Implementación y documentación terminadas |

El estado se declara en las primeras líneas de `spec.md`:

```
**Estado:** Borrador
**Fecha:** YYYY-MM-DD
**Autor:** Nombre
```

## Estructura interna de una spec

| Sección | Notas |
|---------|-------|
| Estado / Fecha / Autor | Cabecera de trazabilidad (siempre primero) |
| Contexto | Por qué existe, qué problema resuelve |
| Objetivo | Una oración: qué cambia para el usuario |
| Alcance | Tabla Incluido / Excluido |
| Requerimientos funcionales | IDs `RF-01`, `RF-02`... |
| Restricciones | IDs `R-01`, `R-02`... |
| Casos de error | IDs `CE-01`, `CE-02`... con respuesta esperada |
| Flujo de usuario | Happy path + alternativas |
| Esquema de datos | Solo si hay cambios en BD |
| Componentes involucrados | Tabla: componente, tipo, cambio requerido |
| Tests esperados | IDs `T-01`, `T-02`... (criterios de aceptación manual) |
| Preguntas abiertas | Checkboxes `- [ ]` para lo que falta decidir |
| Historia de cambios | Tabla fecha / cambio |

## El archivo tasks.md

Cada spec tiene un `tasks.md` paralelo con las tareas de implementación, organizadas en fases secuenciales:

| Fase | Contenido típico |
|------|-----------------|
| Análisis | Relevamiento, investigación, verificación de precondiciones |
| Implementación | Código, SQL, configuración, migraciones |
| Validación | Ejecutar los tests `T-##` definidos en la spec |
| Documentación | Actualizar `docs/`, ADRs, `AGENTS.md`/`.ai/context.md` si corresponde; actualizar `docs/INDEX.md`, la fase correspondiente de `docs/roadmap.md` (si aplica) y, si la spec cierra algo relevante, agregar una entrada en `docs/CHANGELOG.md` (ver [comandos-template/spec.md](comandos-template/spec.md) y [comandos-template/work.md](comandos-template/work.md)) |

Cada tarea se identifica como `TASK-01`, `TASK-02`, etc.
Las fases son secuenciales: no se implementa sin haber terminado el análisis.

Estados de tarea:
- `☐` pendiente
- `✅` completado

## Dónde van las specs

| Contenido | Repositorio |
|-----------|-------------|
| Feature de un proyecto específico | En el repo del proyecto, dentro de `specs/` |
| Convención general de lenguaje o proceso | En `JKMate-Knowledge` |
| Arquitectura de un sistema | En el repo del sistema, dentro de `docs/` |

La plantilla de spec de cada proyecto vive en `specs/template/spec-template.md` de ese mismo repo.

