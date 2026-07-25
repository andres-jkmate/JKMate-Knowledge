<!-- Plantilla de copia manual: copiar tal cual a docs/catalogo-repos.md del repo Intake
     (mismo criterio que specs/template/spec-template.md) y completar con los casos reales
     a medida que aparecen. No pasa por render-commands.ps1 -- ver procesos/intake-tickets.md. -->

# Catálogo de repos — señales de triage

Usado por `/intake` ([`intake-comando-template.md`](../intake-comando-template.md)) para decidir a qué repo(s) deriva un ticket **y** quién es el responsable sugerido, en el mismo paso. Cada fila es una señal textual que, si aparece en el ticket, apunta a un repo (y, cuando la señal es lo bastante específica como para identificar un módulo/circuito, también a su experto).

**Regla de default:** si el ticket no tiene ninguna señal de la tabla, el destino es el ERP low-code (JK3) — la mayoría de los tickets de JKMate son sobre ese sistema. Sin señal específica no hay responsable sugerido: eso queda para que `/requerimiento` lo determine una vez identificado el módulo exacto dentro del repo destino.

| Señal en el ticket | Repo destino | Responsable(s) sugerido(s) | Notas |
|---|---|---|---|
| (sin señal específica) | JK3 | — | Default — la mayoría de los tickets son low-code; responsable a determinar en `/requerimiento` |
| <ej. "reporte", "informe"> | JK3 | <ej. Dev 1> | |
| <ej. "contable", "contabilidad", "mayor"> | JK3 | <ej. Dev 2> | |
| <ej. "CRM", "cliente potencial"> | JK3 | <ej. Dev 1, Dev 3> | Más de un experto: listar a todos, sin forzar un único dueño |
| <ej. "notificación", "push", "recordatorio", "WhatsApp"> | <ej. servicioNotificaciones> | <ej. Dev 4> | |
| <ej. "cobranza mobile", "pago desde el celular"> | <repo de cobranza — completar cuando exista> | | |

## Mantenimiento

- Agregar una fila nueva cada vez que `/intake` tenga que preguntar por falta de señal clara (de repo o de responsable) y el usuario confirme la respuesta — así el próximo ticket similar no vuelve a preguntar.
- El "Responsable(s) sugerido(s)" es una sugerencia para agilizar la asignación, no una regla obligatoria: quien haga el triage decide si lo respeta según disponibilidad real (vacaciones, carga de trabajo, etc.).
- Si la persona experta en un módulo cambia (rotación, alguien deja el equipo), actualizar la fila correspondiente — no queda ningún otro lugar donde se repita este dato.
- No borrar señales viejas aunque parezcan poco usadas: una señal que no se usó en un tiempo no es evidencia de que no vuelva a aparecer.
- Si dos señales de esta tabla podrían aplicar al mismo ticket sin que sea obvio cuál gana, es mejor dejar la ambigüedad para que `/intake` pregunte, en vez de forzar un orden de prioridad artificial acá.
