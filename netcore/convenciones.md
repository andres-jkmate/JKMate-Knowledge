# .NET Core — Convenciones JKMate

## Versión y stack base

- **Versión mínima:** .NET 9
- Los servicios que corren en producción se despliegan como **Windows Services** usando `AddWindowsService`.
- El logging usa **Serilog** con sink a **Seq**. No se usa `ILogger<T>` directamente; se usa `Log.*` de Serilog.
- Toda dependencia externa se registra en `Program.cs` con el contenedor de DI de `Microsoft.Extensions`.

---

## Naming

| Elemento | Convención | Ejemplo |
|----------|-----------|---------|
| Clase, interfaz, enum, struct | PascalCase | `FirebirdEventListener` |
| Interfaz | Prefijo `I` + PascalCase | `IEventProcessor` |
| Método | PascalCase | `HandleChangedEvent` |
| Método asíncrono | PascalCase + sufijo `Async` | `HandleChangedEventAsync` |
| Propiedad | PascalCase | `ConnectionString` |
| Parámetro / variable local | camelCase | `connStr`, `dbName` |
| Campo privado | `_` + camelCase | `_connectionStrings` |
| Constante | PascalCase | `DefaultRetryDelay` |
| Namespace | PascalCase, refleja la carpeta | `JKMate.Listeners.Firebird` |

No se usa `UPPER_SNAKE_CASE` para constantes. No se usan prefijos húngaros (`str`, `int`, `bln`).

---

## Estructura de proyectos

- Un proyecto = una responsabilidad. Si un proyecto hace dos cosas distintas, se separa.
- La jerarquía de carpetas refleja la jerarquía de namespaces.
- Un tipo por archivo. La excepción son registros o DTOs muy pequeños que pertenecen conceptualmente al mismo archivo.
- El punto de entrada es siempre `Program.cs`. La configuración del host (DI, logging, configuración) vive ahí.

```
MiServicio/
├── Program.cs              ← host, DI, logging
├── MiServicio.csproj
├── appsettings.json
├── appsettings.Development.json
└── Workers/
    └── MiBackgroundService.cs
```

---

## Async y concurrencia

- Toda operación de I/O es `async`/`await` de punta a punta. No se usan `.Result`, `.Wait()` ni `.GetAwaiter().GetResult()`.
- Siempre se recibe y propaga `CancellationToken` en métodos asíncronos.
- `async void` está prohibido salvo en manejadores de eventos donde no hay alternativa. En ese caso, usar el patrón `FireAndForget`: iniciar la tarea y capturar excepciones con `ContinueWith`.

```csharp
// Correcto: async void de evento resuelto con FireAndForget
someEvent += (sender, args) =>
{
    var task = HandleEventAsync(args, stoppingToken);
    FireAndForget(task);
};

private void FireAndForget(Task task)
{
    task.ContinueWith(t =>
    {
        if (t.IsFaulted)
            Log.Error(t.Exception, "Error en tarea de fondo");
    }, TaskScheduler.Default);
}
```

---

## Logging con Serilog

- Se usa logging estructurado. Las propiedades van como argumentos nombrados, **no** con interpolación de strings.
- Los nombres de las propiedades en la plantilla de mensaje empiezan con mayúscula.

```csharp
// Correcto
Log.Information("Escuchando eventos en {Database}", dbName);
Log.Error(ex, "Error al procesar evento en {Database}", dbName);

// Incorrecto
Log.Information($"Escuchando eventos en {dbName}");
```

- Niveles de log:

| Nivel | Cuándo usarlo |
|-------|--------------|
| `Debug` | Diagnóstico detallado, solo en desarrollo local |
| `Information` | Eventos normales del ciclo de vida (inicio, conexión, procesamiento) |
| `Warning` | Situación recuperable que merece atención (pérdida de conexión, retry) |
| `Error` | Falla que impide completar una operación concreta |

- Los sinks y el nivel mínimo se configuran en `Program.cs`. No se configura el logger dentro de clases de negocio.
- Toda instancia de Serilog se enriquece con `Empresa` y `Entorno` como propiedades globales.

---

## Inyección de dependencias

- Toda dependencia se declara en el constructor. No se usa el service locator (`IServiceProvider` inyectado en clases de negocio).
- Los servicios que corren en segundo plano implementan `BackgroundService`.
- Los arrays y listas de configuración se inyectan directamente como `T[]` o `List<T>` registrados como `Singleton`.

```csharp
// Program.cs
var connectionStrings = builder.Configuration
    .GetSection("FirebirdDatabases")
    .Get<string[]>();

builder.Services.AddSingleton(connectionStrings);
builder.Services.AddHostedService<MiListener>();
```

---

## Configuración

- Toda configuración vive en `appsettings.json`. Los valores que varían por entorno van en `appsettings.{Entorno}.json`.
- No se hardcodean URLs, connection strings ni credenciales.
- Las secciones de configuración siguen PascalCase: `"Seq"`, `"FirebirdDatabases"`, `"Empresa"`.
- Para configuraciones complejas (más de dos campos) se usa una clase de opciones y se bindea con `GetSection("Seccion").Get<MiOpcionesClass>()`.

---

## Servicios de fondo (BackgroundService)

- La lógica de escucha o polling vive en un método privado `RunWorkerAsync` separado de `ExecuteAsync`.
- El bucle principal tiene manejo explícito de `OperationCanceledException` para shutdown limpio.
- Cada reconexión o reintento tiene un delay configurable antes de volver a intentar.
- El health check de conexiones se implementa con una query liviana (`SELECT 1 FROM RDB$DATABASE` para Firebird).

```csharp
protected override async Task ExecuteAsync(CancellationToken stoppingToken)
{
    while (!stoppingToken.IsCancellationRequested)
    {
        try
        {
            await RunWorkerAsync(stoppingToken);
        }
        catch (OperationCanceledException)
        {
            break;
        }
        catch (Exception ex)
        {
            Log.Error(ex, "Error en worker. Reintentando en {Delay}s", RetryDelay.TotalSeconds);
            await Task.Delay(RetryDelay, stoppingToken).ConfigureAwait(false);
        }
    }
}
```
