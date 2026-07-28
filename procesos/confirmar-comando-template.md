<!-- Plantilla de copia manual: NO pasa por render-commands.ps1 (mismo motivo que
     intake-comando-template.md, ver procesos/intake-tickets.md, sección "Por qué intake.md no
     vive en comandos-template/"). Copiar tal cual a .claude/commands/confirmar.md del repo
     Intake. Si algo acá necesitara ajustarse para un caso particular, es una señal de que el
     ajuste debería discutirse acá (en el hub), no parchearse solo en la copia del repo Intake. -->

---
description: Genera un archivo de confirmación para el cliente, cruzando el pedido de un ticket ya registrado por /intake contra la descripción del formulario correspondiente en Jk3/docs/features.
argument-hint: <BIZ-ID> (ej. BIZ-73971)
---

Lee antes de escribir nada:

- `AGENTS.md`
- `docs/tickets/BIZ-<numero>.md` del BIZ-ID recibido

El BIZ-ID es:

$ARGUMENTS

## 1. Leer el ticket ya registrado

Buscar `docs/tickets/BIZ-<numero>.md`. Si no existe, avisar que este comando requiere que `/intake` ya haya corrido para ese ticket y no continuar — no inventar un texto de ticket que no está registrado.

Extraer de esa ficha: título breve, texto original del ticket, y repo(s) destino.

## 2. Ubicar la descripción del formulario correspondiente

Esto solo aplica hoy a repos destino = **JK3**, el único que tiene `docs/features/` (ver `Jk3/docs/features/README.md`). Si el ticket tiene otro(s) repo(s) destino sin una carpeta de features equivalente, aclarar en el resultado que para esos repos no se genera confirmación por ahora (no bloquea el resto del comando).

Para JK3:

1. Listar `Jk3/docs/features/*.md` (excluyendo `README.md`).
2. Si `Jk3` no está disponible como carpeta hermana en la sesión, tratarlo igual que "no se encontró documentación" (paso 4, confirmación parcial) — no bloquear ni pedir que se clone.
3. Comparar el texto del ticket contra el título/módulo de cada archivo encontrado:
   - Si hay exactamente un archivo que matchea claramente → usarlo.
   - Si no hay ningún archivo que matchee → seguir con confirmación parcial (paso 4), sin necesidad de preguntar.
   - Si hay dos o más candidatos plausibles → preguntar al operador cuál corresponde, mostrando la lista de módulos disponibles.

## 3. Leer el feature doc encontrado

Si se identificó un archivo en el paso 2, leerlo completo. Usar **solo** lo que ese documento describe como comportamiento actual — no completar con supuestos ni con conocimiento general del sistema.

## 4. Generar el archivo de confirmación

Crear `docs/tickets/BIZ-<numero>-confirmacion.md`:

```markdown
# Confirmación al cliente — BIZ-<numero>

**Ticket:** BIZ-<numero> — "<título breve>" · **Generado:** <fecha>
**Repo(s):** <repo> (<módulo>) — o "Sin documentación de formulario disponible" si no hubo match en el paso 2

## Lo que entendimos que pediste

<Reformulación en lenguaje simple y no técnico del pedido, basada únicamente en el texto original del ticket.>

## Cómo funciona hoy en <módulo>

<Resumen fiel de lo que dice el feature doc, en las partes relevantes al pedido. Omitir esta
sección por completo si no se encontró un feature doc — no inventar contenido para rellenarla.>

## Lo que no pudimos confirmar

<Partes del pedido que no están cubiertas por la documentación actual del formulario (posible
cambio de comportamiento), o — si no hubo feature doc — una nota explícita: "No se encontró
documentación del formulario en Jk3/docs/features/, así que esta confirmación se basa
únicamente en el texto del ticket, sin contrastar contra el comportamiento actual del sistema.">

## ¿Es esto lo que necesitás?

Por favor confirmá si esta descripción refleja correctamente tu pedido antes de que sigamos con el análisis técnico.
```

Si el ticket tiene más de un repo destino y solo alguno(s) tienen feature doc disponible, generar un solo archivo de confirmación cubriendo todos los repos aplicables (una sub-sección "Cómo funciona hoy" por repo con match), y aclarar en "Lo que no pudimos confirmar" cuáles repos quedaron sin contrastar.

## 5. Referenciar la confirmación desde la ficha del ticket

Agregar en `docs/tickets/BIZ-<numero>.md`, después de la tabla "Estado por repo", una línea:

```markdown
**Confirmación al cliente:** [BIZ-<numero>-confirmacion.md](BIZ-<numero>-confirmacion.md) (generada <fecha>)
```

## Restricciones

- No inventar comportamiento de un formulario que no esté descripto en su feature doc.
- No hacer análisis as-is/to-be ni proponer cambios de código — eso sigue siendo exclusivo de `/requerimiento` en el repo destino. Este comando solo reformula y contrasta, no analiza.
- Solo lectura en Jk3 (o cualquier otro repo destino): nunca ejecutar comandos ni escribir archivos ahí.
- Si falta el feature doc, la limitación tiene que quedar explícita y visible en el archivo generado — nunca implícita ni omitida en silencio.
- No preguntar por el texto del ticket ni por el repo destino: esa información ya quedó registrada por `/intake` en el paso 1.

## Al terminar

1. Mostrar la ruta del archivo de confirmación generado.
2. Aclarar si se pudo contrastar contra un feature doc real (indicando cuál) o si la confirmación quedó parcial (y por qué: sin feature doc encontrado, o repo destino sin carpeta de features).
3. Confirmar que se agregó el link correspondiente en `docs/tickets/BIZ-<numero>.md`.
