# Firebird 3.5 — Convenciones JKMate

## Motor y arquitectura

- Firebird **3.5** es el único motor soportado.
- La lógica de negocio vive en SPs, **no** en el backend ni en el frontend.
- El backend expone endpoints REST en relación 1:1 con SPs públicos.

---

## Naming de tablas y generadores

- Nombres en PLURAL: `CLIENTES`
- Clave primaria: `COD_[TABLA]` — ejemplo: `COD_CLIENTE`
- Clave foránea: `COD_[TABLA_REFERENCIADA]` — ejemplo: `COD_DOMICILIO`
- Generadores (sequences): `GEN_[TABLA]` — ejemplo: `GEN_CLIENTES`

---

## Naming de Stored Procedures

| Prefijo | Uso | Ejemplo |
|---------|-----|---------|
| `PROC_GET_` | Consulta simple (1 registro o escalar) | `PROC_GET_CLIENTE` |
| `PROC_LIST_` | Listado o búsqueda compleja | `PROC_LIST_DEUDAS_CLIENTES` |
| `PROC_INS_` | Alta | `PROC_INS_CLIENTE` |
| `PROC_DEL_` | Baja | `PROC_DEL_CLIENTE` |
| `PROC_VAL_` | Validación (no modifica datos) | `PROC_VAL_INGRESO_PAGO` |
| `PRV_` | Privado (solo llamado por otros SPs) | `PRV_INS_CLIENTE` |
| `UTIL_` | Utilitario genérico | `UTIL_IMPORTE_EN_LETRAS` |

- Parámetros de entrada/salida: prefijo `P_` — ejemplo: `P_ID_CLIENTE`

---

## Clasificación: SPs públicos vs. privados

| Tipo | Quién lo llama | Valida parámetros | Devuelve `RESULTADO`/`MENSAJE_ERROR` |
|------|---------------|-------------------|--------------------------------------|
| Público (`PROC_*`, `UTIL_*`) | Backend | Sí | Sí |
| Privado (`PRV_*`) | Otros SPs | No (diseño por contrato) | No |

**Retorno estándar obligatorio en SPs públicos:**

```sql
RETURNS (
  RESULTADO      SMALLINT,      -- 1 = éxito, 0 = error/validación
  MENSAJE_ERROR  VARCHAR(255)   -- descripción del error, vacío si éxito
)
```

---

## Estructura interna de un SP

```sql
-- Público
CREATE PROCEDURE PROC_INS_CLIENTE (
  P_NOMBRE  VARCHAR(100),
  P_EMAIL   VARCHAR(100)
)
RETURNS (
  RESULTADO     SMALLINT,
  MENSAJE_ERROR VARCHAR(255)
)
AS
DECLARE VARIABLE COD_CLIENTE INTEGER;
BEGIN
/*
  Nombre: PROC_INS_CLIENTE
  Descripción: Registra un nuevo cliente.
  Última modificación: AAAA-MM-DD
*/

  -- 1. Inicialización
  RESULTADO = 0;

  -- 2. Validaciones
  IF (:P_NOMBRE IS NULL OR :P_NOMBRE = '') THEN
  BEGIN
    MENSAJE_ERROR = 'Falta ingresar el nombre del cliente';
    SUSPEND; EXIT;
  END

  -- 3. Lógica principal (delegar a privado)
  SELECT P.COD_CLIENTE
  FROM PRV_INS_CLIENTE(:P_NOMBRE, :P_EMAIL) P
  INTO :COD_CLIENTE;

  RESULTADO = 1;
  SUSPEND;
END;
```

```sql
-- Privado
CREATE PROCEDURE PRV_INS_CLIENTE (
  P_NOMBRE  VARCHAR(100),
  P_EMAIL   VARCHAR(100)
)
RETURNS (COD_CLIENTE INTEGER)
AS
BEGIN
/*
  Nombre: PRV_INS_CLIENTE
  Descripción: Inserta el registro en CLIENTES.
  Última modificación: AAAA-MM-DD

  Precondiciones:
  - P_NOMBRE tiene valor (validado por el público)

  Postcondiciones:
  - Retorna el COD_CLIENTE insertado
*/
  INSERT INTO CLIENTES (NOMBRE, EMAIL)
  VALUES (:P_NOMBRE, :P_EMAIL)
  RETURNING COD_CLIENTE INTO :COD_CLIENTE;

  SUSPEND;
END;
```

---

## Comentarios obligatorios

Todo SP lleva un encabezado mínimo:

```sql
/*
  Nombre: <nombre del SP>
  Descripción: <qué hace>
  Última modificación: AAAA-MM-DD
*/
```

Los SPs privados agregan además:

```sql
/*
  Precondiciones:
  - <qué se garantiza al entrar>

  Postcondiciones:
  - <qué se garantiza al salir>
*/
```

---

## Patrón proxy (variantes por cliente)

Cuando un proceso requiere lógica diferente por empresa, el SP público detecta el cliente vía `TABLA_PRECOMPILADORES` y delega a un privado especializado (`PRV_*_X`, `PRV_*_Y`). El SP público contiene únicamente el routing; la lógica vive en los privados.

```sql
IF (EXISTS(SELECT 1 FROM TABLA_PRECOMPILADORES T WHERE T.PRECOMPILADOR = 'PRJ_EMPRESA_X')) THEN
BEGIN
  SELECT P.RESULTADO, P.MENSAJE_ERROR
  FROM PRV_PROCESO_X(:P_PARAM) P INTO :RESULTADO, :MENSAJE_ERROR;
  SUSPEND; EXIT;
END
-- fallback con lógica general...
```

---

## Tipos de datos preferidos

| Uso | Tipo Firebird |
|-----|---------------|
| Identificadores | `INTEGER` o `BIGINT` |
| Texto corto | `VARCHAR(n)` |
| Texto largo (memo) | `BLOB SUB_TYPE 1` |
| Fecha | `DATE` |
| Fecha y hora | `TIMESTAMP` |
| Montos | `DECIMAL(18,3)` |
| Flags booleanos | `SMALLINT` (0 = falso, 1 = verdadero) |

---

## Sugerencias de rendimiento

- Preferir consultas **set-based** (operaciones sobre conjuntos) en lugar de cursores o procesamiento fila por fila.
- Evitar lógica de negocio dentro de vistas; usar SPs.
