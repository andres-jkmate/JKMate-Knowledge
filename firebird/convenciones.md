# Firebird 3.5 — Convenciones JKMate

## Naming de Stored Procedures

| Tipo | Prefijo | Ejemplo |
  |------|---------|----------|
  | Consulta (solo lectura) | `SP_GET_` | `SP_GET_CLIENTE` |
  | Modificación (insert/update/delete) | `SP_SET_` | `SP_SET_FACTURA` |
| Proceso de negocio complejo | `SP_RUN_` | `SP_RUN_CIERRE_CAJA` |

  ## Documentación obligatoria en SPs

  Todo SP debe incluir un bloque de comentario en su cabecera:

```sql
  /* ============================================
     SP_GET_CLIENTE
     Propósito : Retorna datos del cliente por ID
   Parámetros:
     IN  : P_ID_CLIENTE (INTEGER)
     OUT : P_NOMBRE, P_RUC, P_ESTADO
   Módulos  : Ventas, Facturación, CRM
     Autor    : [nombre]
     Fecha    : [YYYY-MM-DD]
     ============================================ */
  ```

  ## Naming de Tablas

  - Prefijo por módulo en mayúsculas: `VEN_` (ventas), `COM_` (compras), `INV_` (inventario)
  - Nombres en singular: `VEN_FACTURA`, no `VEN_FACTURAS`
  - Claves primarias: `ID_[TABLA]` — ejemplo: `ID_FACTURA`
  - Claves foráneas: `ID_[TABLA_REFERENCIADA]` — ejemplo: `ID_CLIENTE`

  ## Tipos de datos preferidos

  | Uso | Tipo Firebird |
  |-----|---------------|
  | Identificadores | `INTEGER` o `BIGINT` |
  | Texto corto | `VARCHAR(n)` |
  | Texto largo | `BLOB SUB_TYPE TEXT` |
  | Fechas | `DATE` |
  | Fecha y hora | `TIMESTAMP` |
| Montos | `DECIMAL(15,2)` |
  | Flags booleanos | `SMALLINT` (0/1) |

  ## Motor y versión

  - Firebird **3.5** es el único motor soportado
- La lógica de negocio vive en SPs, **no** en el código de aplicación
- Los generadores (sequences) siguen el patrón: `GEN_[TABLA]_ID`
