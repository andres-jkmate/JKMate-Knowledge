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

# Restricciones

No modificar código de producción.

No hacer refactors.

No agregar funcionalidades.

No eliminar archivos.

Documentar solamente lo que pueda inferirse del código existente.

Si algo no puede determinarse, indicarlo explícitamente.