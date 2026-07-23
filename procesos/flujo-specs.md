# Flujo de especificaciones JKMate

## Regla fundamental

> **Ninguna tarea de desarrollo comienza sin una spec aprobada.**

La spec es la fuente de verdad. Si no está escrita, no existe.

## ¿Quién escribe las specs?

Los **asesores técnicos** son responsables de crear las specs.
Los **devs senior** las revisan y aprueban vía PR.

## El flujo paso a paso

```
1. NECESIDAD
   Asesor técnico o atención al cliente detecta una necesidad
      ↓
2. SPEC
   Se crea specs/<numero>-<feature>/spec.md con el comando /spec
   (usa como base specs/template/spec-template.md del proyecto)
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
   El dev implementa con el comando /work, referenciando la spec
      ↓
7. DONE
   PR de código mergeado. La spec se actualiza si el resultado difirió.
```

## Dónde vive cada spec

| Contenido | Repositorio |
|-----------|-------------|
| Feature de un proyecto específico | En el repo del proyecto, dentro de `specs/` |
| Convención general de lenguaje o proceso | En `JKMate-Knowledge` |
| Arquitectura de un sistema | En el repo del sistema, dentro de `docs/` |

## Lo que NO es una spec

- Un mensaje de WhatsApp o email describiendo qué hay que hacer
- Un comentario verbal en una reunión
- Un Issue de GitHub sin archivo `.md` en `specs/`

Si no está en un repositorio como archivo `.md`, no es una spec.

---

## Ciclo de vida de una spec

| Estado | Significado |
|--------|-------------|
| `Borrador` | En redacción o incompleta |
| `En revisión` | PR abierto, recibiendo feedback |
| `Aprobado` | Mergeada a main, lista para implementar |
| `Completado` | Implementación y documentación terminadas |

## Estructura interna de una spec

La estructura completa (secciones, IDs, formato de tablas) vive en un solo lugar: **[`spec-template.md`](spec-template.md)**. No se repite acá para que no se desincronice — si necesitás saber qué sección va después de cuál, o agregar una nueva, es el único archivo a mirar y a editar.

## El archivo `tasks.md`

Cada spec tiene un `tasks.md` paralelo con las tareas de implementación, organizadas en fases secuenciales:

| Fase | Contenido típico |
|------|-----------------|
| Análisis | Relevamiento, investigación, verificación de precondiciones |
| Implementación | Código, SQL, configuración, migraciones |
| Validación | Ejecutar los tests `T-##` definidos en la spec |
| Documentación | Actualizar `docs/`, ADRs, `AGENTS.md`/`.ai/context.md` si corresponde; actualizar `docs/INDEX.md`, la fase correspondiente de `docs/roadmap.md` (si aplica) y, si la spec cierra algo relevante, agregar una entrada en `docs/CHANGELOG.md` (ver [`comandos-template/spec.md`](comandos-template/spec.md) y [`comandos-template/work.md`](comandos-template/work.md)) |

Cada tarea se identifica como `TASK-01`, `TASK-02`, etc. Las fases son secuenciales: no se implementa sin haber terminado el análisis.

Estados de tarea:
- `☐` pendiente
- `✅` completado
