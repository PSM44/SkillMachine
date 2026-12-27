<#
    Build-Indice.ps1
    Genera INDICE.md leyendo el encabezado de cada SKILL.md y de cada ADR.
    Control de documentos por fecha y hora de aprobacion (yyyy.mm.dd.HH.mm).
    No edita skills. No toca git. Solo escribe INDICE.md en la raiz del paquete.
    aprobado: 2026.12.26.20.03
#>
[CmdletBinding()]
param(
    [string] $Raiz
)
if ([string]::IsNullOrWhiteSpace($Raiz)) { $Raiz = Split-Path -Parent $PSScriptRoot }

$ErrorActionPreference = 'Stop'

function Get-CampoFrontmatter {
    param([string[]] $Lineas, [string] $Campo)
    foreach ($linea in $Lineas) {
        if ($linea -match "^\s*${Campo}\s*:\s*(.+?)\s*$") {
            return $Matches[1].Trim('"').Trim("'")
        }
    }
    return ''
}

$filas = @()
$rutaSkills = Join-Path $Raiz 'skills'
if (Test-Path -LiteralPath $rutaSkills) {
    $archivos = Get-ChildItem -LiteralPath $rutaSkills -Filter 'SKILL.md' -Recurse -File |
                Sort-Object FullName
    foreach ($archivo in $archivos) {
        $lineas = Get-Content -LiteralPath $archivo.FullName -Encoding UTF8
        $filas += [pscustomobject]@{
            Nombre      = Get-CampoFrontmatter -Lineas $lineas -Campo 'name'
            Aprobado    = Get-CampoFrontmatter -Lineas $lineas -Campo 'aprobado'
            Estado      = Get-CampoFrontmatter -Lineas $lineas -Campo 'estado'
            Evaluacion  = Get-CampoFrontmatter -Lineas $lineas -Campo 'ultima_evaluacion'
            Descripcion = Get-CampoFrontmatter -Lineas $lineas -Campo 'description'
            Ruta        = 'skills/' + $archivo.Directory.Name + '/SKILL.md'
            Lineas      = $lineas.Count
        }
    }
}

$decisiones = @()
$rutaDecisiones = Join-Path $Raiz 'decisiones'
if (Test-Path -LiteralPath $rutaDecisiones) {
    $archivos = Get-ChildItem -LiteralPath $rutaDecisiones -Filter 'ADR-*.md' -File |
                Sort-Object Name
    foreach ($archivo in $archivos) {
        $lineas = Get-Content -LiteralPath $archivo.FullName -Encoding UTF8
        $titulo = ($lineas | Where-Object { $_ -like '# *' } | Select-Object -First 1)
        if ($null -eq $titulo) { $titulo = $archivo.BaseName } else { $titulo = $titulo.Substring(2) }
        $decisiones += [pscustomobject]@{
            Titulo   = $titulo
            Aprobado = Get-CampoFrontmatter -Lineas $lineas -Campo '- aprobado'
            Ruta     = 'decisiones/' + $archivo.Name
        }
    }
}

$salida = New-Object System.Collections.Generic.List[string]
$salida.Add('# Indice del nucleo transversal')
$salida.Add('')
$salida.Add('Generado por scripts/Build-Indice.ps1. No editar a mano.')
$salida.Add('El control de documentos es la fecha y hora de aprobacion, formato yyyy.mm.dd.HH.mm.')
$salida.Add('')
$salida.Add(('Skills: {0}. Decisiones: {1}.' -f $filas.Count, $decisiones.Count))
$salida.Add('')
$salida.Add('## Skills')
$salida.Add('')
$salida.Add('| Skill | Aprobado | Estado | Evaluacion | Lineas |')
$salida.Add('| --- | --- | --- | --- | --- |')
foreach ($fila in ($filas | Sort-Object Aprobado, Nombre)) {
    $salida.Add(('| [{0}]({1}) | {2} | {3} | {4} | {5} |' -f `
        $fila.Nombre, $fila.Ruta, $fila.Aprobado, $fila.Estado, $fila.Evaluacion, $fila.Lineas))
}
$salida.Add('')
$salida.Add('## Decisiones')
$salida.Add('')
$salida.Add('| Decision | Aprobado |')
$salida.Add('| --- | --- |')
foreach ($d in $decisiones) {
    $salida.Add(('| [{0}]({1}) | {2} |' -f $d.Titulo, $d.Ruta, $d.Aprobado))
}
$salida.Add('')
$salida.Add('## Cuando aplica cada skill')
$salida.Add('')
foreach ($fila in ($filas | Sort-Object Nombre)) {
    $salida.Add(('- **{0}**: {1}' -f $fila.Nombre, $fila.Descripcion))
}
$salida.Add('')

$destino = Join-Path $Raiz 'INDICE.md'
Set-Content -LiteralPath $destino -Value $salida -Encoding UTF8

Write-Output ''
Write-Output ''
Write-Output ''
Write-Output ''
Write-Output ''
Write-Output ''
Write-Output '=== BLOQUE FINAL ==='
Write-Output ('estado: OK')
Write-Output ('skills: {0}' -f $filas.Count)
Write-Output ('decisiones: {0}' -f $decisiones.Count)
Write-Output ('destino: {0}' -f $destino)
Write-Output ('siguiente: revisar INDICE.md y preparar la ruta en git')
Write-Output '=== FIN ==='
