Lee:

- AGENTS.md
- .ai/context.md
- docs/architecture/*
- docs/decisions/*
- conventions/naming.md


Necesito {{implementar una nueva | actualizar la}} funcionalidad:

{{titulo de la funcionalidad}}

Contexto:

{{Descipción de la funcionalidad punto por punto}}

Genera:

specs/<numero>-<feature>

con:

- spec.md
- tasks.md

La spec (spec.md) debe incluir estas secciones en orden:

1. Cabecera: `**Estado:** Borrador`, `**Fecha:**`, `**Autor:**`
2. Contexto — por qué existe, qué problema resuelve
3. Objetivo — una oración desde la perspectiva del usuario
4. Alcance — tabla Incluido / Excluido
5. Requerimientos funcionales — tabla con IDs `RF-01`, `RF-02`...
6. Restricciones — tabla con IDs `R-01`, `R-02`...
7. Casos de error — tabla con IDs `CE-01`, `CE-02`... y respuesta esperada
8. Flujo de usuario — happy path y alternativas
9. Esquema de datos — solo si hay cambios en BD
10. Componentes involucrados — tabla: componente, tipo, cambio requerido
11. Tests esperados — tabla con IDs `T-01`, `T-02`... (criterios de aceptación manual)
12. Preguntas abiertas — checkboxes `- [ ]` para lo que falta decidir
13. Historia de cambios — tabla fecha / cambio

El archivo tasks.md debe organizar la implementación en fases secuenciales:

- **Análisis** — relevamiento, investigación, verificar precondiciones
- **Implementación** — código, SQL, configuración, migraciones
- **Validación** — ejecutar los tests `T-##` definidos en la spec
- **Documentación** — actualizar `docs/`, ADRs, `AGENTS.md` si corresponde

Cada tarea lleva ID `TASK-01`, `TASK-02`... y estado inicial `☐`.
Las tasks de la última fase deben actualizar la documentación afectada.

No escribas código.

Si encuentras ambigüedades, realiza preguntas antes de continuar.