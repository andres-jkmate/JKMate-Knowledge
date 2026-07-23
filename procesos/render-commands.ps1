<#
.SYNOPSIS
    Genera .claude/commands/{spec,work,roadmap}.md de un proyecto (o de todos los
    proyectos hermanos) combinando la base canónica de procesos/comandos-template/
    con el .sdd/vars.md particular de cada proyecto.

.DESCRIPTION
    Nunca editar a mano los archivos generados en .claude/commands/ — se pisan en
    el próximo render. Para cambiar algo común a todos los proyectos, editar los
    archivos de comandos-template/ (este repo) y volver a correr este script.

.PARAMETER Proyecto
    Ruta a la raíz de un proyecto puntual (debe tener .sdd/vars.md).

.PARAMETER Todos
    Busca, entre las carpetas hermanas de este hub, todas las que tengan
    .sdd/vars.md y las renderiza.

.EXAMPLE
    ..\JKMate-Knowledge\procesos\render-commands.ps1 -Proyecto .

.EXAMPLE
    .\render-commands.ps1 -Todos
#>

[CmdletBinding()]
param(
    [string]$Proyecto,
    [switch]$Todos
)

$ErrorActionPreference = "Stop"

$templatesDir = Join-Path $PSScriptRoot "comandos-template"
$hubRoot = Split-Path $PSScriptRoot -Parent

if (-not (Test-Path $templatesDir)) {
    Write-Error "No se encontró $templatesDir"
    exit 1
}

$templateFiles = Get-ChildItem $templatesDir -Filter "*.md"

function Read-VarsFile {
    param([string]$Path)

    $vars = @{}
    if (-not (Test-Path $Path)) { return $vars }

    $content = Get-Content -Path $Path -Raw -Encoding UTF8
    # Divide por encabezados "## CLAVE" (deben estar solos en su línea)
    $parts = [regex]::Split($content, '(?m)^##\s+(\w+)\s*$')

    # $parts alterna: [texto-antes-del-primer-header, clave1, valor1, clave2, valor2, ...]
    for ($i = 1; $i -lt $parts.Count; $i += 2) {
        $key = $parts[$i].Trim()
        $value = if ($i + 1 -lt $parts.Count) { $parts[$i + 1].Trim() } else { "" }
        $vars[$key] = $value
    }

    return $vars
}

function Resolve-Placeholders {
    param(
        [string]$Content,
        [hashtable]$Vars
    )

    foreach ($key in $Vars.Keys) {
        $placeholder = "{{$key}}"
        $value = $Vars[$key]

        $lines = $Content -split "`r?`n"
        $newLines = New-Object System.Collections.Generic.List[string]

        foreach ($line in $lines) {
            if ($line.Trim() -eq $placeholder) {
                # El placeholder ocupa toda la línea: si el valor está vacío,
                # se elimina la línea entera en vez de dejarla en blanco.
                if ($value -ne "") {
                    $newLines.Add($value)
                }
            } else {
                $newLines.Add($line.Replace($placeholder, $value))
            }
        }

        $Content = [string]::Join("`n", $newLines)
    }

    # Colapsa 3+ líneas en blanco consecutivas (quedan tras borrar placeholders de línea completa)
    $Content = [regex]::Replace($Content, "`n{3,}", "`n`n")

    return $Content
}

function Render-Project {
    param([string]$ProjectPath)

    $ProjectPath = (Resolve-Path $ProjectPath).Path
    $varsPath = Join-Path $ProjectPath ".sdd/vars.md"

    if (-not (Test-Path $varsPath)) {
        Write-Warning "No se encontró .sdd/vars.md en $ProjectPath — salteando"
        return
    }

    $vars = Read-VarsFile $varsPath
    $commandsDir = Join-Path $ProjectPath ".claude/commands"
    New-Item -ItemType Directory -Force -Path $commandsDir | Out-Null

    foreach ($tpl in $templateFiles) {
        $raw = Get-Content -Path $tpl.FullName -Raw -Encoding UTF8
        $rendered = Resolve-Placeholders -Content $raw -Vars $vars

        $header = "<!-- Generado automáticamente desde JKMate-Knowledge/procesos/comandos-template/$($tpl.Name) + .sdd/vars.md de este proyecto. No editar a mano: se pisa en el próximo render. -->`n`n"
        $outPath = Join-Path $commandsDir $tpl.Name

        # El frontmatter YAML debe quedar en la primera línea del archivo (Claude Code lo requiere
        # para leer description/argument-hint) — el comentario de "generado" va DESPUÉS de cerrarlo.
        if ($rendered -match '(?s)^(---\r?\n.*?\r?\n---\r?\n)') {
            $frontmatter = $matches[1]
            $body = $rendered.Substring($frontmatter.Length)
            $final = $frontmatter + "`n" + $header + $body
        } else {
            $final = $header + $rendered
        }

        # -Encoding utf8NoBOM solo existe en PowerShell 7+; usamos .NET directo para no-BOM en Windows PowerShell 5.1
        [System.IO.File]::WriteAllText($outPath, $final, (New-Object System.Text.UTF8Encoding($false)))

        $remaining = [regex]::Matches($rendered, '\{\{\w+\}\}')
        if ($remaining.Count -gt 0) {
            $keys = ($remaining | ForEach-Object { $_.Value } | Select-Object -Unique) -join ", "
            Write-Warning "$($tpl.Name) en '$ProjectPath' quedó con placeholders sin resolver: $keys"
        }
    }

    Write-Host "Renderizado: $ProjectPath" -ForegroundColor Green
}

if ($Todos) {
    $parent = Split-Path $hubRoot -Parent
    $candidatos = Get-ChildItem -Path $parent -Directory | Where-Object {
        $_.FullName -ne $hubRoot -and (Test-Path (Join-Path $_.FullName ".sdd/vars.md"))
    }

    if ($candidatos.Count -eq 0) {
        Write-Warning "No se encontró ningún proyecto hermano con .sdd/vars.md en $parent"
    }

    foreach ($c in $candidatos) {
        Render-Project $c.FullName
    }
}
elseif ($Proyecto) {
    Render-Project $Proyecto
}
else {
    Write-Error "Especificá -Proyecto <ruta> o -Todos. Ver ejemplos con: Get-Help .\render-commands.ps1 -Examples"
    exit 1
}
