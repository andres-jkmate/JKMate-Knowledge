# Firebird 3.5 — Convenciones JKMate

## Naming de Stored Procedures

| Tipo | Prefijo | Ejemplo |
|------|---------|----------|
| Consulta (solo lectura) | `PROC_GET_` | `PROC_GET_CLIENTE` |
| Modificación (insert/update/delete) | `PROC_UPD_` | `PROC_UPD_FACTURA` |

## Documentación necesaria en SPs

El SP debe incluir un bloque de comentario en su cabecera:

```sql
/* ============================================
    PROC_GET_CLIENTE
    Propósito : Retorna datos del cliente por ID
  Parámetros:
    IN  : P_ID_CLIENTE (INTEGER)
    OUT : NOMBRE, RUC, ESTADO
    ============================================ */
```

## Naming de Tablas

- Nombres en PLURAL: `CLIENTES`
- Claves primarias: `COD_[TABLA]` — ejemplo: `COD_CLIENTE`
- Claves foráneas: `COD_[TABLA_REFERENCIADA]` — ejemplo: `COD_DOMICILIO`

## Tipos de datos preferidos

| Uso | Tipo Firebird |
|-----|---------------|
| Identificadores | `INTEGER` o `BIGINT` |
| Texto corto | `VARCHAR(n)` |
| Texto memo | `BLOB SUB_TYPE 1` |
| Fechas | `DATE` |
| Fecha y hora | `TIMESTAMP` |
| Montos | `DECIMAL(18,3)` |
| Flags booleanos | `SMALLINT` (0/1) |

## Motor y versión

- Firebird **3.5** es el único motor soportado
- La lógica de negocio vive en SPs, **no** en el código de aplicación
- Los generadores (sequences) siguen el patrón: `GEN_[TABLA]`
