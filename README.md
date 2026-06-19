# JKMate-Knowledge

Fuente de verdad para todos los productos y equipos de JKMate.
Este repositorio NO contiene código fuente — contiene el conocimiento.

> **Regla de oro:** si no está aquí, no es oficial.
>
> ---
>
> ## Índice
>
> ### [`empresa/`](empresa/README.md)
> Descripción de JKMate, productos, stack tecnológico y estructura del equipo.
>
> ### [`firebird/`](firebird/convenciones.md)
> Convenciones y estándares para Firebird 3.5: naming de SPs y tablas,
> types de datos, documentación obligatoria.
>
> ### [`migracion-delphi/`](migracion-delphi/README.md)
> Proceso de migración de lógica de negocio desde código Delphi
> (JediVCS / unidad N:) hacia Stored Procedures de Firebird.
> - [`specs/_plantilla.md`](migracion-delphi/specs/_plantilla.md) — plantilla para nuevas specs
>
> ### [`netcore/`](netcore/convenciones.md)
> Convenciones para proyectos .NET Core: naming, async, logging con Serilog,
> inyección de dependencias, configuración y servicios de fondo (BackgroundService).
>
> ### [`procesos/`](procesos/flujo-specs.md)
> - Metodología de trabajo: flujo de specs, regla spec-primero,
> - cómo se aprueba una spec via PR.
> - ---
>
> ## Cómo contribuir
>
> 1. Cloná el repo
> 2. 2. Creá una rama: `git checkout -b docs/nombre-del-cambio`
> 3. 3. Escribió o modificá el archivo `.md` correspondiente
> 4. 4. Abrí un Pull Request con título: `spec:` o `docs:` según corresponda
> 5. 5. Esperá al menos 1 aprobación antes de hacer merge
> 6. Ver flujo completo en [`procesos/flujo-specs.md`](procesos/flujo-specs.md).
> 7. ---
> 8. ## Estado actual
>
> | Carpeta | Estado |
> |---------|--------|
> | `empresa/` | ✅ Inicial completo |
> | `firebird/` | ✅ Convenciones base |
> | `migracion-delphi/` | ✅ Flujo + plantilla |
> | `procesos/` | ✅ Flujo de specs |
> | `netcore/` | ✅ Convenciones base |
> | `lenguajes/` | 🕐 Pendiente (mes 1) |
> | `firebird/stored-procedures.md` | 🕐 Pendiente (mes 1) |
> 
