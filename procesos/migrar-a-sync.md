# Migrar un repo con SDD manual al mecanismo de sync

Para repos que **ya tienen** `.claude/commands/{spec,work,roadmap,describir,requerimiento}.md` escritos/editados a mano (no generados) y quieren pasar a `.sdd/vars.md` + `render-commands.ps1`. Si el repo todavía no tiene nada de SDD, no es esta guía — usá [`repo-init.md`](repo-init.md).

Caso real: JK3 tiene `describir.md` y `requerimiento.md` escritos a mano (ver [`intake-tickets.md`](intake-tickets.md)) — es el primer repo al que aplica esta migración para esos dos comandos en particular.

1. **Comparar** cada `.claude/commands/{spec,work,describir,requerimiento}.md` actual contra su base en [`comandos-template/`](comandos-template/) del hub. Todo lo que el archivo actual tiene y la plantilla no (texto suelto en el lugar de cada `{{PLACEHOLDER}}`) es el valor real de esa variable en este proyecto.
2. **Crear `.sdd/vars.md`** (copiar [`vars-template.md`](vars-template.md)) con esos valores: `RESTRICCIONES_PROYECTO`, `TESTING_FRAMEWORK`, `ESTRUCTURA_MODULO`, `ARCHIVOS_FUENTE`, `TIPO_COMPONENTE_BACKEND` (nunca vacíos del todo), `RESTRICCIONES_SOLO_LECTURA`/`PLAN_POR_FASES`/`ARGUMENT_HINT_FASE` (pueden quedar vacíos si no aplican).
3. **Ojo con el contenido sin placeholder**: si el archivo actual tiene una instrucción que no corresponde a ninguna variable (algo que alguien agregó a mano con el tiempo), no tiene dónde ir en `vars.md`. Decidir: ¿es específico de este proyecto? → se pierde al migrar, documentarlo aparte si importa. ¿Sirve para cualquier proyecto? → proponerlo como cambio a `comandos-template/` en el hub (beneficia a todos).
4. **Renderizar**: `..\JKMate-Knowledge\procesos\render-commands.ps1 -Proyecto .`
5. **Revisar el diff** de los tres archivos generados: sin `{{...}}` sin resolver, el frontmatter (`description`/`argument-hint`) sigue en la primera línea, y no se perdió nada del paso 3 sin que fuera una decisión consciente.
6. Commitear.

**Nunca** edites a mano el resultado de `.claude/commands/` — se pisa en el próximo render.
