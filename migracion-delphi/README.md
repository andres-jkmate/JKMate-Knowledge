# Migración Delphi → Stored Procedures

## Propósito

Este directorio documenta el proceso de migrar lógica de negocio desde
el código Delphi existente hacia Stored Procedures de Firebird 3.5.

## Fuente del código Delphi

El código Delphi original está versionado en **JediVCS**,
accesible en la unidad de red **N:** en cada máquina de desarrollo.

No existe mirror Git. Las specs aquí describen el *comportamiento*
del código en N:, no el código en sí mismo.

## Flujo de migración

1. Identificar la lógica Delphi a migrar (ruta exacta en N:)
2. Documentar el comportamiento actual en `specs/`
3. Diseñar el SP equivalente siguiendo `../firebird/convenciones.md`
4. Crear el SP en Firebird y verificar equivalencia funcional
5. Actualizar `specs/` con el SP resultante

## Contenido

| Archivo/Carpeta | Descripción |
|-----------------|-------------|
| `specs/` | Una spec por módulo en proceso de migración |
| `specs/_plantilla.md` | Plantilla base para nuevas specs |
| `equivalencias.md` | Tabla de equivalencias Delphi → Firebird |

## Convenciones

Ver reglas de Firebird: [`../firebird/convenciones.md`](../firebird/convenciones.md)
