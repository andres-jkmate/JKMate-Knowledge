# Workspaces de VS Code

Política de la empresa: VS Code para (casi) todo. Esta guía define cómo estructurar carpetas y workspaces para que el hub (`JKMate-Knowledge`) y cada proyecto convivan sin necesitar submódulos de git, y para que Claude Code / la extensión de VS Code puedan referenciar `@JKMate-Knowledge/...` desde cualquier proyecto.

## Por qué multi-root y no git submodule

Un [multi-root workspace](https://code.visualstudio.com/docs/editor/multi-root-workspaces) abre varias carpetas independientes (cada una su propio repo git) como si fueran una sola ventana de VS Code. Con eso alcanza para nuestro caso: no necesitamos que `JKMate-Knowledge` esté *dentro* del árbol git de cada proyecto, solo que esté *visible* al editor y a Claude Code al mismo tiempo. Ventajas frente a un submódulo:

- No hay puntero de commit que sincronizar ni el problema clásico de "olvidé inicializar el submódulo".
- Actualizar el hub es simplemente `git pull` en esa carpeta — no hace falta ningún paso extra en los proyectos.
- `render-commands.ps1` puede ubicar el hub con una ruta relativa simple (`..\JKMate-Knowledge\...`).

La única condición es que **todos los repos vivan como hermanos, bajo la misma carpeta padre**.

## Convención de carpetas

```
C:\JKMate\                          (o la carpeta que elijas — misma para todo el equipo)
├── JKMate-Knowledge\                ← el hub, clonado como cualquier otro repo
├── FirebirdMigraciones\
├── Jk4Angular\
├── WebApiNetCore\
└── ...
```

No importa el nombre exacto de la carpeta padre, pero sí que la relación de hermandad se mantenga — es lo que le permite a `render-commands.ps1` (y a las rutas relativas de cada `.code-workspace`) funcionar igual en la máquina de cualquiera del equipo.

## El `.code-workspace` de cada proyecto

Cada proyecto tiene su propio archivo `<Proyecto>.code-workspace` en su raíz (ya lo estás usando en `FirebirdMigraciones.code-workspace`). Agregarle el hub como segunda carpeta raíz:

```json
{
  "folders": [
    { "path": ".", "name": "📦 FirebirdMigraciones" },
    { "path": "../JKMate-Knowledge", "name": "📚 JKMate-Knowledge" }
  ],
  "settings": {
    "files.exclude": {
      "**/.git": true,
      "**/bin": true,
      "**/obj": true,
      "**/node_modules": true
    }
  }
}
```

Con esto abierto en VS Code, Claude Code (y su extensión) ven ambas carpetas en el mismo árbol y podés referenciar, por ejemplo, `@JKMate-Knowledge/firebird/convenciones.md` desde una conversación que está trabajando en `FirebirdMigraciones`.

## Un workspace "ómnibus" para trabajo transversal

Para cambios que tocan varios proyectos a la vez (ej. actualizar `comandos-template/` y correr `render-commands.ps1 -Todos`), conviene un segundo workspace en la raíz de `JKMate-Knowledge` que abra el hub más todos los proyectos activos:

`JKMate-Knowledge/JKMate-Todos.code-workspace`:

```json
{
  "folders": [
    { "path": "." , "name": "📚 JKMate-Knowledge" },
    { "path": "../FirebirdMigraciones", "name": "📦 FirebirdMigraciones" },
    { "path": "../Jk4Angular", "name": "📦 Jk4Angular" },
    { "path": "../WebApiNetCore", "name": "📦 WebApiNetCore" }
  ]
}
```

Este archivo sí conviene mantenerlo al día a mano (agregar una línea por cada proyecto nuevo) — no vale la pena automatizarlo mientras el número de proyectos sea manejable.

## Onboarding de alguien nuevo al equipo

1. Crear la carpeta padre acordada (ej. `C:\JKMate\`).
2. Clonar `JKMate-Knowledge` ahí.
3. Clonar los proyectos en los que va a trabajar, como hermanos del hub.
4. Abrir el `.code-workspace` del proyecto correspondiente (o `JKMate-Todos.code-workspace` si va a tocar varios).
5. Confirmar que VS Code muestra ambas carpetas raíz en el explorador.

## Nota sobre Claude Code

Claude Code lee el filesystem tal cual está en disco — no "renderiza" plantillas en runtime. Por eso los comandos (`spec.md`, `work.md`, `roadmap.md`) tienen que existir ya resueltos dentro de `.claude/commands/` de cada proyecto (generados por `render-commands.ps1`), y no se puede reemplazar ese paso por referenciar `comandos-template/` en vivo desde el workspace.
