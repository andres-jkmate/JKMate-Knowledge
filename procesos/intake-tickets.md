# Flujo de tickets → requerimientos

Complementa [`flujo-specs.md`](flujo-specs.md): describe qué pasa **antes** de que exista una spec, cuando lo que llega es un ticket de cliente (título + descripción breve, a veces una imagen) en vez de un pedido ya formulado en términos técnicos.

## Por qué existe este flujo aparte

La mayoría de los tickets de JKMate son sobre el ERP low-code (JK3). Pero un ticket puede tocar una app satélite (ej. sistema de notificaciones, cobranza por mobile) o más de un repo a la vez. Sin un punto de entrada único, cada persona decide "a ojo" en qué repo analizar el pedido, y no queda registro de esa decisión ni de qué repos toca un ticket que cruza varios.

El repo **Intake** (ver `proyectos/README.md`, categoría "Intake") es ese punto de entrada. No reemplaza el análisis técnico — solo decide destino y deja trazabilidad.

## El identificador BIZ-ID

`BIZ-<numero>` = el mismo número de ticket que ya trae el sistema externo (mail, WhatsApp Business, Zendesk, Jira, lo que sea), con el prefijo `BIZ-`. No hay numeración paralela: si el ticket es "N° 73971", el BIZ-ID es `BIZ-73971`.

Esto significa que `BIZ-ID` **no depende de que el repo Intake exista o esté al día** — cualquier repo puede derivar su propio `BIZ-<numero>` con solo mirar el texto del ticket. El repo Intake es el lugar donde se **registra** la decisión de triage, no el único lugar donde el ID se puede calcular.

## Flujo end-to-end

```mermaid
flowchart TD
    A["Ticket llega del sistema externo<br/>(copy-paste manual del texto)"] --> B["/intake en el repo Intake"]
    B --> C{"¿Qué repo(s) toca?<br/>(docs/catalogo-repos.md)"}
    C -->|"low-code (default)"| D["JK3"]
    C -->|"señal de app satélite"| E["repo satélite<br/>(ej. servicioNotificaciones)"]
    C -->|"toca varios"| D & E
    D --> F["/describir + /requerimiento<br/>(comandos propios de JK3, no del hub)"]
    E --> H["Intake/docs/tickets/INDEX.md<br/>actualizado con estado + ruta"]
    F --> H
    H --> I["/spec en el/los repo(s) afectado(s),<br/>usando el documento de requerimiento como Contexto (si existe)"]
```

Notar que `/intake` **no ejecuta nada en otro repo** — Claude Code no cruza repos por sí solo. Lo que hace es decidir y dejar instrucciones explícitas ("abrí el repo X, corré `/requerimiento` con este mismo texto, usá `BIZ-73971`" si el destino es JK3; para otros repos, "analizá este ticket directamente"). La persona que hace el triage es quien abre cada repo destino y sigue el paso que corresponda ahí.

## Paso a paso

1. **Recibir el ticket.** Copiar el texto tal cual llega del sistema externo (título, descripción, número de ticket; mencionar si hay imagen adjunta).
2. **Correr `/intake`** en el repo Intake con ese texto como argumento. Ver [`intake-comando-template.md`](intake-comando-template.md).
3. **Triage.** El comando decide repo(s) destino contra `docs/catalogo-repos.md` del propio repo Intake (ver plantilla en [`catalogo-repos-template.md`](catalogo-repos-template.md)). Si no hay señal clara, o el ticket parece tocar más de un repo, pregunta antes de asumir.
4. **Registro.** Se crea `Intake/docs/tickets/BIZ-<numero>.md` (ficha de triage: texto original, repo(s) decidido(s), justificación) y se agrega una fila en `Intake/docs/tickets/INDEX.md`.
5. **Análisis por repo.** Si el repo destino es **JK3**, correr `/requerimiento` (comando propio de ese repo, ver más abajo) con el mismo texto de ticket — genera `docs/tickets/<modulo>/<numero>-<slug>.md`, encabezado con el BIZ-ID. Para el resto de los repos destino, todavía no hay un comando equivalente (la mayoría de sus pedidos son internos, no tickets de cliente): analizar el ticket directamente contra el código y pasar al paso 6.
6. **Spec.** En JK3, cuando las preguntas abiertas del requerimiento estén resueltas, `/spec` usa ese documento como Contexto/Requerimientos funcionales de partida (esto ya lo sugiere `/requerimiento` al terminar, sin aplicarlo solo). En el resto de los repos, `/spec` parte directamente del texto del ticket y del análisis hecho en el paso 5.
7. **Cierre del registro.** Al terminar el análisis en cada repo destino, actualizar manualmente (por ahora) la fila correspondiente en `Intake/docs/tickets/INDEX.md` con el estado y la ruta del documento generado. Automatizar esto es una mejora futura, no parte de este diseño inicial.

## Tickets que tocan más de un repo

Un mismo `BIZ-ID` puede aparecer en el `INDEX.md` de Intake con más de un repo destino. Cada repo hace su propio análisis de forma independiente (no hay diff ni comparación entre ellos — mismo criterio que ya usa `/describir` para no comparar entornos). Como son repos git separados, no hay hipervínculos reales entre ellos: `INDEX.md` referencia la ruta de cada análisis como texto plano (ej. `servicioNotificaciones/docs/tickets/plantillas/80123-notif-cancelacion.md`), no como link navegable.

Ejemplo: un ticket pide "agregar notificación push cuando se cancela una propuesta" (el dato de cancelación vive en JK3; la notificación la dispara `servicioNotificaciones`):

- Intake crea `BIZ-80123.md`, repos destino: `JK3`, `servicioNotificaciones`.
- En JK3, `/requerimiento` analiza la condición de cancelación → `docs/tickets/consultaDeParcelas/80123-notif-cancelacion.md`.
- En `servicioNotificaciones` (sin comando dedicado todavía) se analiza directamente cómo se dispara la notificación → `docs/tickets/<modulo>/80123-notif-cancelacion.md`.
- Ambos quedan listados bajo la misma fila `BIZ-80123` en `Intake/docs/tickets/INDEX.md`.

## Responsable sugerido por módulo

Dentro de un mismo repo (típicamente JK3) suele haber especialistas por módulo/circuito: alguien que conoce reportes, alguien que conoce contabilidad, alguien que conoce CRM, a veces más de uno por módulo. Para que el triage no dependa de que quien lo hace tenga esa memoria de memoria, `docs/catalogo-repos.md` (Intake) tiene una columna "Responsable(s) sugerido(s)" en la misma fila que ya identifica el repo destino — muchas señales que apuntan a un módulo (ej. "reporte", "CRM") ya son lo bastante específicas como para resolver ambas cosas en un solo paso, sin necesitar una tabla separada ni que `/intake` lea archivos de otro repo.

Dos momentos donde se resuelve, con distinta precisión:

1. **`/intake`** (ver [`intake-comando-template.md`](intake-comando-template.md)): resuelve con lo que tiene — el texto crudo del ticket, antes de saber con certeza el módulo exacto. Si la señal usada para decidir el repo es específica de módulo, ya trae responsable; si fue la fila default (sin señal), queda "a determinar en `/requerimiento`".
2. **`/requerimiento`** (JK3): para entonces el módulo está confirmado (paso 1 de ese comando), así que vuelve a consultar `Intake/docs/catalogo-repos.md` (si Intake está disponible como carpeta hermana en la sesión) con el módulo ya certero — una segunda pasada más precisa que la de `/intake`. En repos sin este comando, esa segunda pasada no existe: el responsable sugerido queda en el que decidió `/intake`.

En ningún caso es una asignación obligatoria: es una sugerencia para agilizar quién lo mira primero, no una regla de que solo esa persona puede resolverlo (disponibilidad real, vacaciones, carga de trabajo, etc. la puede reemplazar). Si `Intake` no está accesible en la sesión que corre `/requerimiento` (porque no está clonado como hermano, o la sesión no lo tiene en el workspace), el campo queda como "No disponible" y no bloquea el análisis.

## `/confirmar`: validar el entendimiento del pedido antes de analizarlo a fondo

`/intake` decide destino, pero no valida si el operador entendió bien lo que pide el cliente. Como la mayoría de los tickets son sobre JK3, y JK3 viene documentando sus formularios en `Jk3/docs/features/*.md` (ver `flujo-specs.md`), Intake puede aprovechar esa documentación para armar una confirmación en lenguaje simple **antes** de invertir tiempo en `/requerimiento` — el operador se la manda al cliente y, si el cliente corrige algo, se ahorra un ciclo completo de análisis mal dirigido.

`/confirmar <BIZ-ID>` (ver [`confirmar-comando-template.md`](confirmar-comando-template.md)) toma un ticket ya registrado por `/intake` (lee `docs/tickets/BIZ-<numero>.md`, no vuelve a pedir el texto) y, si el destino es JK3, busca en `Jk3/docs/features/` el módulo que corresponde para contrastar el pedido contra el comportamiento actual documentado. El resultado es `docs/tickets/BIZ-<numero>-confirmacion.md`, linkeado desde la ficha del ticket.

Es un comando **separado** de `/intake` (no un paso final de este) porque es opcional y depende de que exista documentación de features para el módulo — hoy `Jk3/docs/features/` recién tiene un módulo cargado (`consultaDeParcelas.md`), así que en la mayoría de los casos `/confirmar` va a generar una confirmación parcial (solo con el texto del ticket, dejando explícito que no se pudo contrastar contra el formulario real) en vez de bloquear. Solo aplica a JK3 por ahora: el resto de los repos destino no tiene una carpeta de features equivalente.

Esta es la primera vez que Intake **lee** contenido de otro repo. Sigue siendo una excepción acotada a la regla de "Intake no cruza repos": `/confirmar` nunca ejecuta comandos ni escribe en Jk3, solo lee `docs/features/*.md` como fuente de verdad del comportamiento actual de un formulario. Si Jk3 no está disponible como carpeta hermana en la sesión, genera la confirmación igual, con la limitación explícita.

## `/describir` y `/requerimiento` son comandos propios de JK3

Viven a mano en `Jk3/.claude/commands/`, redactados en términos específicos de su arquitectura low-code (`index.html` / `events/*.js` / `schema/sp-*.sql`) — no en `comandos-template/` del hub. La mayoría de los tickets de cliente de JKMate son sobre JK3 (ver regla de default en [`catalogo-repos-template.md`](catalogo-repos-template.md)); en el resto de los repos los pedidos de cambio son casi siempre internos, no tickets de cliente, así que no se justifica generalizar estos dos comandos para todos.

## Por qué `intake.md` no vive en `comandos-template/`

`render-commands.ps1` aplica **todos** los archivos de `comandos-template/` a **cualquier** proyecto que tenga `.sdd/vars.md` — no tiene noción de "este comando es solo para repos tipo Intake". Si `intake.md` viviera ahí, correr `render-commands.ps1 -Todos` le generaría un comando `/intake` sin sentido a JK3, FirebirdMigraciones, etc.

Por eso `intake.md` es una plantilla de **copia manual** ([`intake-comando-template.md`](intake-comando-template.md)), igual que `spec-template.md` se copia tal cual a `specs/template/` en vez de pasar por el render: se copia una sola vez a `.claude/commands/intake.md` del repo Intake (el único repo que lo necesita) y no se vuelve a tocar salvo que cambie el diseño de este documento.

## Qué falta (fuera del alcance de este diseño inicial)

- Crear el repo `Intake` real (carpetas, `AGENTS.md`, `.sdd/vars.md`, copiar `intake-comando-template.md` a `.claude/commands/intake.md`) — este documento y las plantillas asociadas son el insumo para hacerlo, siguiendo [`repo-init.md`](repo-init.md).
- Automatizar la actualización del estado en `Intake/docs/tickets/INDEX.md` cuando termina el análisis en un repo destino (hoy es manual).
- Integración con el sistema externo de tickets (hoy es copy-paste manual del texto).
