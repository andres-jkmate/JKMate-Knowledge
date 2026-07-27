# Evaluación Integral de Proyecto

Plantilla genérica para auditar cualquier proyecto de JKMate (o externo) en busca de mejoras posibles. No es específica de una tecnología ni de un producto — sirve tanto para un servicio .NET, un frontend Angular, un driver de base de datos o cualquier otro repositorio.

**Cómo se invoca:** `Lee procesos/evaluacion-proyecto.md y evaluá el proyecto en <ruta>` (o pasando el repo como directorio de trabajo). El resultado esperado es un informe con hallazgos concretos — nunca una lista de generalidades — organizado por dimensión, y termina siempre en un archivo `.md` guardado en el proyecto evaluado.

---

## 0. Antes de empezar

1. **Reconocimiento antes que lectura línea por línea.** Primero `README.md`, documentación de `docs/`, `AGENTS.md`/`CLAUDE.md` si existen, el archivo de proyecto (`.csproj`, `package.json`, etc.) y la estructura de carpetas. Recién después bajar a leer código concreto.
2. **Calibrar alcance con el usuario si hay ambigüedad**, en vez de asumir. Preguntar por ejemplo:
   - ¿Foco en el núcleo del sistema o en todo el código (incluyendo herramientas auxiliares, instaladores, scripts)?
   - ¿Cuáles de las 11 dimensiones de la sección 2 interesan esta vez? (no siempre hace falta cubrirlas todas)
   - Si hay una carpeta de historial de specs/pedidos grande (`specs/`, etc.), ¿revisar todo o una muestra representativa?
   - ¿Se busca una evaluación rápida (hallazgos principales, poco tiempo) o una auditoría exhaustiva? Esto determina cuántos agentes lanzar en el punto 4 y qué tan profundo bajar en cada dimensión.
3. **Determinar qué dimensiones aplican** antes de arrancar — cada una en la sección 2 indica su condición de aplicabilidad. No fuerces una dimensión que no tiene sentido para ese proyecto (ej. "Rendimiento y escalabilidad" en un script de un solo uso).
4. **Paralelizar cuando el proyecto es grande.** Si el código no entra cómodo en una sola pasada de lectura, lanzar un agente (`Explore` o `general-purpose`) por dimensión o por grupo de dimensiones afines, cada uno con una consigna concreta (qué archivos leer, qué preguntas responder, formato de salida esperado) — no delegar con instrucciones vagas. Evitar que dos agentes lean exactamente los mismos archivos con la misma consigna.
5. **Evidencia concreta, siempre.** Todo hallazgo cita archivo y, cuando aplica, línea o método. Un hallazgo sin cita concreta no se reporta — es una impresión, no una evaluación.
6. **Verificar contra la realidad, no solo contra lo que dice la documentación.** Cuando el README/roadmap/AGENTS.md afirme algo ("está completado", "no se soporta X"), cruzarlo con el código real — la documentación desactualizada es en sí misma un hallazgo.
7. **Balance obligatorio.** Cada dimensión reporta qué está bien, no solo qué falta — si solo se buscan problemas, el informe pierde valor para decidir qué NO tocar.

---

## 1. Formato de salida (aplica a cada dimensión)

Por cada dimensión evaluada, tres subsecciones:

- **Bien** — qué decisión o práctica ya funciona y conviene no tocar. Explicar brevemente por qué es una buena decisión, no solo listarla.
- **Se puede mejorar** — deuda o fricción real pero no bloqueante; vale la pena resolver cuando haya oportunidad.
- **Elección equivocada** — decisión que, con la evidencia disponible hoy, no cumple su propósito o cuesta más de lo que aporta. Reservar esta categoría para hallazgos con evidencia sólida, no para preferencias de estilo.

Si una dimensión no aplica al proyecto, decirlo explícitamente («No aplica: este proyecto no expone tooling para agentes de IA») en vez de omitirla en silencio.

Cerrar el informe completo con una sección **Prioridades** de 3 a 5 ítems, ordenados por impacto/costo, no una repetición de todo lo ya listado.

Guardar el informe como archivo `.md` versionado en el proyecto evaluado (confirmar con el usuario el nombre/ubicación si no fue indicado).

---

## 2. Dimensiones

### 2.1 Estrategia y Propósito

**Aplica siempre.**

- ¿Por qué existe el proyecto — qué problema resuelve y para quién? ¿Sigue siendo el problema correcto a resolver?
- ¿Las decisiones de arquitectura de más alto nivel (ej. "unidad virtual en vez de API", "monolito en vez de microservicios", "librería X en vez de Y") están documentadas con su razonamiento, y ese razonamiento se sostiene con lo que hoy existe en el código?
- Cruzar roadmap/backlog documentado contra el código real: ¿lo marcado "pendiente" realmente no existe? ¿Lo marcado "completo" realmente funciona?
- ¿Las limitaciones conocidas están documentadas como riesgo aceptado, o son sorpresas que aparecen recién al usar el sistema?

### 2.2 Diseño y Arquitectura

**Aplica siempre.**

- Patrones usados (capas, dispatcher/router, inyección de dependencias, etc.) — ¿están bien aplicados y de forma consistente, o hay excepciones que rompen la abstracción (ej. un núcleo genérico que necesita conocer tipos concretos)?
- Acoplamiento y responsabilidades: ¿hay "god classes/módulos" que mezclan ruteo, acceso a datos, formateo y validación?
- Manejo de estado compartido (cachés, singletons, locks): ¿es consistente entre módulos similares, o cada uno reinventa su propia solución?
- Duplicación estructural: ¿la misma lógica (ej. guardado atómico, reintentos, parseo) está copiada en varios lugares en vez de compartida? (Esta dimensión mira cómo está hecho el sistema *hoy*; si la duplicación es síntoma de deuda acumulada con el tiempo, ver también 2.7.)
- Manejo de errores y logging: ¿es consistente en todo el proyecto, o conviven varios mecanismos a la vez (ej. logger propio + `Console.WriteLine`/`print` sueltos)?

### 2.3 Calidad de Código

**Aplica siempre.**

- Duplicación, métodos/archivos excesivamente largos, naming inconsistente.
- Manejo de excepciones: ¿se capturan errores genéricos que se silencian (`catch` vacío o que solo loguea y sigue)?
- Código muerto o deshabilitado que debería eliminarse en vez de quedar comentado/sin usar.
- Nulls y edge cases: ¿se manejan explícitamente o se asume que el dato "siempre" viene bien formado?
- Convenciones del lenguaje/stack: ¿se respetan las convenciones ya documentadas para ese stack en este mismo hub (`netcore/convenciones.md`, `firebird/convenciones.md`, etc.) cuando aplique?

### 2.4 Eficiencia en el Uso de Agentes de IA

**Aplica si** el proyecto tiene alguno de: `AGENTS.md`/`CLAUDE.md`, `.claude/commands/`, servidor MCP propio, `.cursorrules`, carpeta `skills/`, o cualquier otro mecanismo pensado para que un agente de IA opere sobre el repo.

- **Instrucciones para agentes** (`AGENTS.md`, `CLAUDE.md`, `.cursorrules`, etc.): ¿hay una única fuente de verdad con punteros cortos desde el resto, o contenido duplicado que puede desincronizarse? ¿El tamaño es el correcto — ni le faltan reglas críticas ni desperdicia contexto en cada sesión con documentación de referencia que podría estar aparte?
- **Herramientas expuestas al agente** (tools MCP, comandos de `.claude/commands/`, scripts): ¿la granularidad es razonable (ni una tool monolítica que hace demasiado, ni una fragmentación que obliga a encadenar 5 llamadas para una tarea común)? ¿Las descripciones están escritas pensando en que las lea un LLM (ejemplos, límites explícitos, qué hacer ante ambigüedad)?
- **Reglas de seguridad/negocio declaradas para el agente** (ej. "nunca ejecutes DDL directo", "no toques esta carpeta"): ¿están garantizadas por código (validación real, permisos), o dependen únicamente de que el agente respete un texto descriptivo? Toda regla que solo vive en una descripción de tool o en un `.md` es, en la práctica, opcional.
- **Errores devueltos al agente**: ¿son estructurados y accionables, o texto libre que obliga a adivinar la causa?
- Si el proyecto es satélite de JKMate-Knowledge: ¿`.claude/commands/` coincide con lo que generaría `render-commands.ps1` a partir de `procesos/comandos-template/` + `.sdd/vars.md` (sin ediciones manuales que generen deriva), y `specs/template/spec-template.md` está sincronizado con el del hub?

### 2.5 Seguridad

**Aplica siempre**, con más peso si el proyecto expone endpoints, acepta input externo, o corre con privilegios elevados.

- Manejo de secretos/credenciales: ¿están en código fuente o configuración versionada, o correctamente externalizados?
- Validación de input en los bordes del sistema (API, archivos, parámetros de usuario) — especialmente antes de construir queries SQL o comandos de shell.
- Superficie expuesta: ¿qué puede hacer un usuario/agente malintencionado con las herramientas/endpoints disponibles, y qué se lo impide realmente (código) vs qué se lo desaconseja (documentación/convención)?
- Manejo de permisos y elevación (servicios que requieren admin, cuentas con más privilegio del necesario).

### 2.6 Testing y Cobertura

**Aplica siempre** — si no hay ningún testing automatizado, ese es en sí mismo el hallazgo principal de esta dimensión, no una omisión de la evaluación.

- ¿Existe un proyecto/carpeta de tests? ¿Qué tipo (unitarios, integración, end-to-end) y qué proporción del código crítico cubren?
- ¿Los bugs ya corregidos (buscar comentarios que documenten fixes, o commits de tipo "fix") tienen un test de regresión asociado, o dependen de que alguien recuerde reproducirlos a mano?
- ¿El testing corre en CI o solo manualmente antes de un release?
- Si no hay framework de testing: decirlo explícitamente en el informe, no asumir que "no aplica".

### 2.7 Deuda Técnica y Mantenibilidad

**Aplica siempre.** (Mira lo que quedó atrás en el tiempo — para cómo está estructurado el sistema *hoy*, ver 2.2.)

- Dependencias desactualizadas o con vulnerabilidades conocidas.
- TODOs/FIXMEs viejos (con fecha o contexto que sugiera abandono) vs. TODOs activos.
- Código o configuración condicionada a "modos de compatibilidad" o rutas legacy que ya no se usan pero siguen manteniéndose.
- Complejidad acumulada: ¿partes del sistema que todos evitan tocar por miedo a romper algo no documentado?
- **Si el proyecto gestiona migraciones de esquema de datos:** ¿son reversibles? ¿hay backup y validación de integridad antes/después de aplicar un cambio de esquema, o se confía en que "no va a fallar"? ¿Existe un historial de migraciones aplicadas por entorno, o depende de la memoria de alguien?

### 2.8 Rendimiento y Escalabilidad

**Aplica si** el proyecto tiene requisitos reales de carga, concurrencia, o volumen de datos — no aplica igual a una herramienta interna de un solo usuario que a un servicio con múltiples clientes simultáneos.

- Manejo de concurrencia (locks, recursos compartidos, condiciones de carrera posibles).
- Operaciones bloqueantes en rutas que deberían ser asíncronas, o el patrón inverso (async-sobre-sync forzado por una interfaz externa).
- Cuellos de botella conocidos y documentados vs. no documentados.
- Comportamiento bajo volumen (¿qué pasa si la tabla/colección crece 10x? ¿si hay 10 instancias/usuarios en paralelo?).

### 2.9 Observabilidad y Operación

**Aplica si** el proyecto corre en producción, tiene usuarios reales, o es un servicio de larga vida (no aplica igual a un script de un solo uso).

- Logs: ¿son estructurados y suficientes para reconstruir qué pasó ante un incidente, o solo sirven mientras alguien está mirando la consola en el momento?
- Métricas/health checks expuestos: ¿existen, y alguien los mira, o hay que entrar a loguear manualmente para saber si el sistema está sano?
- Alertas: ¿configuradas ante condiciones conocidas de falla, o el sistema depende de que un usuario reporte el problema?
- Diagnóstico de incidentes: ¿existe un runbook o guía mínima para un problema típico, o cada incidente se resuelve leyendo código bajo presión?

### 2.10 CI/CD y Release

**Aplica si** el proyecto tiene un pipeline de build/deploy, o un proceso de release aunque sea manual.

- ¿Qué pasos del build/test/deploy están automatizados y cuáles dependen de que alguien los ejecute a mano y no se olvide?
- Gestión de entornos (dev/test/prod): ¿la configuración por entorno está separada y clara, o hay valores hardcodeados que cambian a mano antes de cada release?
- Estrategia de rollback: si un release rompe algo, ¿hay manera de volver atrás rápido, o el único camino es un fix hacia adelante?
- Versionado: ¿sigue una convención (semver u otra) que permita saber qué cambió y si rompe compatibilidad, o los números de versión no dicen nada?

### 2.11 Documentación y Onboarding

**Aplica siempre.**

- ¿Un desarrollador (humano o agente) nuevo puede entender el propósito, la arquitectura y cómo correr el proyecto solo con lo escrito, sin tener que preguntarle a alguien?
- ¿La documentación está centralizada o dispersa en múltiples archivos que pueden desincronizarse entre sí (ver también 2.4 para el caso específico de instrucciones a agentes)?
- ¿Los documentos de proceso (specs, ADRs, bitácoras de pedidos/tickets) se completan de forma consistente, o hay ítems abandonados a medio llenar, sin estado de cierre?
- ¿La documentación de instalación/configuración está verificada recientemente, o asume pasos que ya cambiaron?

---

## 3. Cierre

El informe final debe permitir a alguien que no participó del análisis decidir, en una lectura, qué tocar primero y qué dejar como está. Si el informe no permite eso, falta priorización, no más hallazgos.
