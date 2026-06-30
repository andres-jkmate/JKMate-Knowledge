# IDE JK3 — Convenciones JKMate

El IDE JK3 es una herramienta RAD online que genera formularios HTML+JS y los conecta con el backend (.NET Core) y la base de datos (Firebird). Gestiona cinco entidades: **Webservices, Browsers, Reportes, Formularios y Eventos**.

---

## 1. Naming de entidades

| Entidad | Convención | Ejemplo |
|---------|-----------|---------|
| Webservice | `WS-NOMBRE_PROCEDURE` | `WS-PROC_INS_CLIENTE` |
| Browser | `BRW-NOMBRE_PROCEDURE` | `BRW-PROC_BUSCAR_CLIENTE` |
| Reporte | `RPT-NombreReporte` | `RPT-EstadoCuentaCliente` |
| Formulario ABM | `abm/nombre_tabla` (minúsculas) | `abm/clientes` |
| Formulario Estándar | `abm/NombreDescriptivo` (PascalCase) | `abm/ControlDeCaja` |

**Reglas comunes:**
- El nombre debe reflejar el SP o tabla asociada.
- Sin espacios, tildes ni signos de puntuación.
- Cada entidad debe guardarse bajo su categoría funcional (ej: "Clientes", "Ventas").
- Todo Webservice, Browser o Reporte usado por un formulario debe declararse en sus **dependencias**.

---

## 2. Webservices

### Reglas
- Solo invocan **Stored Procedures** (prohibido SQL directo).
- Los parámetros deben tener **exactamente el mismo nombre** que en el SP, en **MAYÚSCULAS**.
- Prohibido enviar objetos extra o parámetros no definidos en el SP.
- Para valores nulos: enviar `undefined` u omitir el campo.

### Tipos de parámetro

| Firebird | Webservice |
|----------|------------|
| `INTEGER` | `Integer` |
| `DOUBLE PRECISION` | `Float` |
| `NUMERIC(X,Y)` | `Numeric` |
| `SMALLINT` | `Smallint` |
| `VARCHAR(X)` | `VarChar` |
| `BLOB SUB_TYPE 1` | `Text` |
| `DATE` / `TIMESTAMP` | `DateTime` / `Timestamp` |
| `BIGINT` | `Decimal` |

### Invocación

```js
// Forma simple (async/await)
let datos = await WebserviceJKMT.Ejecutar("WS-PROC_GET_CLIENTE", { COD_CLIENTE: 1 });

// Forma completa (callbacks)
WebserviceJKMT.Ejecutar(
    "WS-PROC_INS_CLIENTE",
    { NOMBRE: nombre, EMAIL: email },
    function(resultados) { /* éxito */ },
    function(error) { BSAlert("Error: " + error); }
);
```

### Validación antes de llamar

```js
// MAL — envía el objeto jQuery, no el valor
WebserviceJKMT.Ejecutar("WS-X", { PARAM: $("#campo") });

// BIEN — extrae y valida primero
let valor = $("#campo").val();
if (!valor) { BSAlert("Campo obligatorio"); return; }
WebserviceJKMT.Ejecutar("WS-X", { PARAM: valor });
```

### Validación de la respuesta

```js
function onSuccess(res) {
    if (!res || !Array.isArray(res) || res.length === 0) {
        BSAlert("Sin resultados.");
        return;
    }
    // procesar res[0], res[0].CAMPO, etc.
}
```

---

## 3. Browsers

```js
BrowsersJKMT.Iniciar(
    "BRW-PROC_BUSCAR_CLIENTE",
    { FILTRO: txtNombre.value },
    function(fila) {
        if (fila) llenarCampos(fila);
    },
    function(error) { BSAlert(error); }
);
```

---

## 4. Reportes

```js
ReporteJKMT.Stimulsoft(
    "RPT-EstadoCuentaCliente",
    { COD_CLIENTE: codCliente, FECHA_DESDE: desde, FECHA_HASTA: hasta },
    "Estado de Cuenta de Cliente",
    true   // true = modal
);
```

---

## 5. Formularios ABM — Ciclo de vida de eventos

Los eventos `onBefore*` deben retornar `true` (continuar) o `false` (cancelar).

| Evento | Descripción |
|--------|-------------|
| `onLoad` | Inicialización del formulario |
| `onUnload` | Limpieza al salir |
| `SCRIPT` | Variables globales y funciones compartidas |
| `onLoadRecord` | Al cargar un registro existente |
| `onBeforeNewRecord` / `onAfterNewRecord` | Antes/después de modo "nuevo" |
| `onBeforeModifyRecord` / `onAfterModifyRecord` | Antes/después de modo "editar" |
| `onBeforeInsertRecord` / `onAfterInsertRecord` | Antes/después de guardar (alta) |
| `onBeforeUpdateRecord` / `onAfterUpdateRecord` | Antes/después de guardar (modificación) |
| `onBeforeDeleteRecord` / `onAfterDeleteRecord` | Antes/después de eliminar |
| `onBrowse` / `onCancelBrowse` | Apertura/cancelación del buscador |
| `onPrint` | Botón imprimir |
| `onExit` / `onHome` / `onCancel` | Salir / Inicio / Cancelar |

---

## 6. JavaScript — Convenciones

### Variables
- Declarar siempre con `let` (ámbito bloque) o `var` (ámbito función). **Prohibidas variables implícitas.**
- Nunca declarar variables fuera de funciones, salvo en el bloque `SCRIPT`.
- Formato **camelCase**, mnemónico, un solo idioma (español o inglés, nunca mezclar).

```js
// BIEN
let totalFactura = 0;
let clienteSeleccionado = null;

// MAL
Total_Factura = 0;   // implícita
let var1 = 0;        // no descriptiva
let calcularAmount = 0; // idioma mixto
```

### Funciones
- **camelCase**, nombre que describe la acción.
- Declarar en `SCRIPT`, nunca dentro de eventos.
- Los eventos solo llaman funciones, no contienen lógica extensa.

```js
// SCRIPT
function calcularTotal(items) {
    return items.reduce((sum, i) => sum + i.precio * i.cantidad, 0);
}

// Evento del botón
function btnCalcular_onClick() {
    $("#txtTotal").val(calcularTotal(listaItems));
}
```

### DOM
- Usar exclusivamente **jQuery**. Prohibido `document.getElementById` o `querySelector`.
- No modificar IDs ni clases generadas por el diseñador.
- Capturar referencias al elemento una sola vez y reutilizarlas.

```js
// BIEN
let $tabla = $("#tablaResultados");
datos.forEach(r => $tabla.append(`<tr><td>${r.nombre}</td></tr>`));

// MAL
document.getElementById("tablaResultados");  // prohibido
```

### HTML dinámico — plantillas

```js
// Declarar en SCRIPT con marcadores entre [ ]
const plantillaFila = `
    <div class="fila">
        <span>[NOMBRE]</span>
        <button onclick="editarFila([ID])">Editar</button>
    </div>
`;

// Usar con replace()
function agregarFila(nombre, id) {
    let html = plantillaFila.replace("[NOMBRE]", nombre).replace("[ID]", id);
    $("#contenedor").append(html);
}
```

### Frames — prefijo obligatorio

Todo identificador (variables, funciones, IDs HTML) dentro de un Frame lleva el prefijo `FRAME_[NOMBRE]_`. Abreviar si el nombre completo supera los 50 caracteres.

```js
let FRAME_TALON_montoTotal = 0;

function FRAME_TALON_calcularTotal() { /* ... */ }
```

```html
<input id="FRAME_TALON_COD_CLIENTE" type="text">
```

---

## 7. REQUISITS — Carga inicial optimizada

Declarar macros de `CONFIGURACION_GENERAL` y Webservices sin parámetros como requisitos para que el servidor los resuelva antes de abrir el formulario. Prohibido consultar `CONFIGURACION_GENERAL` con llamadas directas a `WebserviceJKMT.Ejecutar`.

```js
// Declaración en SCRIPT
// REQUISITS:
// - IMPUESTO_IVA: macro de configuración
// - WS-PROC_LISTAR_MONEDAS: combo de monedas (sin parámetros)
REQUISITS = ["IMPUESTO_IVA", "WS-PROC_LISTAR_MONEDAS"];

function onLoad() {
    let iva     = MACROS["IMPUESTO_IVA"];
    let monedas = REQUISITOS["WS-PROC_LISTAR_MONEDAS"];
    inicializar(iva, monedas);
}
```

Solo incluir WS sin parámetros obligatorios y de solo lectura.

---

## 8. Llamadas en bloque (procesamiento masivo)

Prohibido invocar el mismo Webservice en un loop. Enviar todos los registros en una sola llamada con un parámetro `BLOB` (texto `CSV` separado por `;` y `\n`, o JSON).

```js
let contenido = items.map(r =>
    [r.CODIGO, r.DESCRIPCION, r.PRECIO].join(";")
).join("\n");

WebserviceJKMT.Ejecutar(
    "WS-PROC_INSERTAR_ITEMS_MASIVO",
    { DATA_BLOB: contenido },
    function(res) { BSAlert("OK"); },
    function(err) { BSAlert("Error: " + err); }
);
```

El SP correspondiente debe ser solicitado al DBA.

---

## 9. Prohibiciones y conducta

| Prohibido | Alternativa |
|-----------|-------------|
| `eval()`, `Function()` | Condicionales explícitos |
| CDN o librerías externas | Solicitar al área técnica |
| `alert()` | `BSAlert(mensaje)` |
| Borrar código | Comentarlo con fecha y desarrollador |
| Firmas personales en comentarios | Comentarios técnicos neutros |
| Copiar código externo sin revisión | Revisar, adaptar y documentar |

Workarounds deben documentarse:

```js
// Workaround temporal - 2025-11-10 - Stark
// Pendiente fix de validación de saldo en WS-PROC_CUENTAS
if (saldo < 0) saldo = 0;
```

Líneas de código: máximo **120 caracteres**.
