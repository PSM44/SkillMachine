<#
    Exportar-Skills.ps1
    Copia las skills elegidas a <Carpeta>\SKILLS_PARA_SUBIR, para subirlas a un chat.
    Un archivo por skill: su SKILL.md y despues sus anexos, con una marca de fin.
    No borra nada. Solo reemplaza archivos que el mismo escribio y que nadie cambio.
    Si algo no cuadra, se detiene antes de escribir.
    aprobado: PENDIENTE
#>
[CmdletBinding()]
param(
    [string[]] $Skills,
    [string] $Carpeta
)

$ErrorActionPreference = 'Stop'
$nombreCarpeta = 'SKILLS_PARA_SUBIR'
$nombreRegistro = '_NO_SUBIR_registro.json'
$maximo = 10
$utf8 = New-Object System.Text.UTF8Encoding($false)
$raiz = [System.IO.Path]::GetFullPath((Split-Path -Parent $PSScriptRoot))

function Write-BloqueFinal {
    param([string] $Estado, [string] $Bloqueo, [string] $Destino, [int] $Cantidad, [string] $Siguiente)
    1..5 | ForEach-Object { Write-Output '' }
    Write-Output '=== BLOQUE FINAL ==='
    Write-Output ('estado: {0}' -f $Estado)
    Write-Output ('bloqueo: {0}' -f $Bloqueo)
    Write-Output ('skills: {0}' -f $Cantidad)
    Write-Output ('destino: {0}' -f $Destino)
    Write-Output 'repositorio: sin cambios'
    Write-Output ('siguiente: {0}' -f $Siguiente)
    Write-Output '=== FIN ==='
}

function Get-Huella {
    param([byte[]] $Bytes)
    $sha = [System.Security.Cryptography.SHA256]::Create()
    try { return ([System.BitConverter]::ToString($sha.ComputeHash($Bytes)) -replace '-', '').ToLowerInvariant() }
    finally { $sha.Dispose() }
}

function Test-EsEnlace {
    param([string] $Ruta)
    $item = Get-Item -LiteralPath $Ruta -Force
    return [bool]($item.Attributes -band [System.IO.FileAttributes]::ReparsePoint)
}

$destino = 'NINGUNO'
try {
    # 1. Parametros
    if (-not $PSBoundParameters.ContainsKey('Carpeta') -or [string]::IsNullOrWhiteSpace($Carpeta)) {
        throw 'falta -Carpeta: hay que nombrar la carpeta de destino'
    }
    if ($Carpeta -notmatch '^([A-Za-z]:[\\/]|\\\\)') { throw 'la carpeta debe ser una ruta completa' }
    if (-not (Test-Path -LiteralPath $Carpeta -PathType Container)) { throw ('la carpeta no existe: {0}' -f $Carpeta) }
    $base = [System.IO.Path]::GetFullPath($Carpeta).TrimEnd('\')
    if (($base + '\').StartsWith($raiz + '\', [System.StringComparison]::OrdinalIgnoreCase)) {
        throw 'el destino no puede estar dentro del paquete'
    }

    $pedidas = @($Skills | ForEach-Object { "$_" -split ',' } | ForEach-Object { $_.Trim() } | Where-Object { $_ } | Select-Object -Unique)
    if ($pedidas.Count -eq 0) { throw 'falta -Skills: hay que nombrar al menos una' }
    if ($pedidas.Count -gt $maximo) { throw ('son {0} skills y el maximo es {1}' -f $pedidas.Count, $maximo) }
    $disponibles = @(Get-ChildItem -LiteralPath (Join-Path $raiz 'skills') -Directory |
        Where-Object { Test-Path -LiteralPath (Join-Path $_.FullName 'SKILL.md') } | ForEach-Object { $_.Name })
    $malas = @($pedidas | Where-Object { $disponibles -cnotcontains $_ })
    if ($malas.Count -gt 0) {
        Write-Output ('Disponibles: {0}' -f ($disponibles -join ', '))
        throw ('no existe: {0}' -f ($malas -join ', '))
    }

    # 2. Armar todo en memoria
    $plan = @()
    foreach ($nombre in $pedidas) {
        $dir = Join-Path (Join-Path $raiz 'skills') $nombre
        $texto = [System.IO.File]::ReadAllText((Join-Path $dir 'SKILL.md')).Replace("`r`n", "`n").TrimEnd("`n")
        $aprobado = 'PENDIENTE'
        if ($texto -match '(?m)^\s*aprobado:\s*"?([^"\n]+)"?\s*$') { $aprobado = $Matches[1].Trim() }
        $anexos = @()
        $dirAnexos = Join-Path $dir 'references'
        if (Test-Path -LiteralPath $dirAnexos) {
            $anexos = @(Get-ChildItem -LiteralPath $dirAnexos -Filter '*.md' -File | Sort-Object Name)
        }
        foreach ($anexo in $anexos) {
            $cuerpo = [System.IO.File]::ReadAllText($anexo.FullName).Replace("`r`n", "`n").TrimEnd("`n")
            $texto += "`n`n=== ANEXO references/" + $anexo.Name + " ===`n`n" + $cuerpo
        }
        $texto += "`n`n=== FIN DE " + $nombre + ' | aprobado: ' + $aprobado + ' | anexos: ' + $anexos.Count + " ===`n"
        $bytes = $utf8.GetBytes($texto)
        $plan += [pscustomobject]@{
            Archivo = $nombre + '.md'; Bytes = $bytes; Huella = (Get-Huella -Bytes $bytes)
            Aprobado = $aprobado; Anexos = $anexos.Count
        }
    }

    # 3. Comprobar el destino antes de escribir
    $destino = Join-Path $base $nombreCarpeta
    $registro = @{}
    $rutaRegistro = Join-Path $destino $nombreRegistro
    if (Test-Path -LiteralPath $destino) {
        if (-not (Test-Path -LiteralPath $destino -PathType Container)) { throw ('hay un archivo con ese nombre: {0}' -f $destino) }
        if (Test-EsEnlace -Ruta $destino) { throw 'el destino es un enlace a otra carpeta' }
        if (Test-Path -LiteralPath $rutaRegistro) {
            if (Test-EsEnlace -Ruta $rutaRegistro) { throw 'el registro es un enlace' }
            $leido = [System.IO.File]::ReadAllText($rutaRegistro) | ConvertFrom-Json
            if ($leido.creado_por -ne 'Exportar-Skills.ps1') { throw 'el registro del destino no es de este script' }
            foreach ($entrada in @($leido.archivos)) { $registro[$entrada.archivo] = $entrada.sha256 }
        }
    }
    foreach ($p in $plan) {
        $ruta = Join-Path $destino $p.Archivo
        if (Test-Path -LiteralPath $ruta) {
            if (Test-EsEnlace -Ruta $ruta) { throw ('es un enlace, no se toca: {0}' -f $p.Archivo) }
            if (-not $registro.ContainsKey($p.Archivo)) { throw ('ya existe y no lo puso este script: {0}' -f $p.Archivo) }
            $actual = Get-Huella -Bytes ([System.IO.File]::ReadAllBytes($ruta))
            if ($actual -ne $registro[$p.Archivo]) { throw ('alguien lo cambio despues de exportarlo: {0}' -f $p.Archivo) }
        }
    }

    # 4. Escribir y comprobar
    [void][System.IO.Directory]::CreateDirectory($destino)
    foreach ($p in $plan) {
        $ruta = Join-Path $destino $p.Archivo
        [System.IO.File]::WriteAllBytes($ruta, $p.Bytes)
        if ((Get-Huella -Bytes ([System.IO.File]::ReadAllBytes($ruta))) -ne $p.Huella) { throw ('quedo distinto al escribir: {0}' -f $p.Archivo) }
        $registro[$p.Archivo] = $p.Huella
    }
    $entradas = @($registro.Keys | Sort-Object | ForEach-Object { [ordered]@{ archivo = $_; sha256 = $registro[$_] } })
    $json = [ordered]@{ creado_por = 'Exportar-Skills.ps1'; archivos = $entradas } | ConvertTo-Json -Depth 4
    [System.IO.File]::WriteAllText($rutaRegistro, $json, $utf8)

    # 5. Informar
    Write-Output 'Archivos para subir:'
    foreach ($p in $plan) {
        Write-Output ('- {0} | aprobado: {1} | anexos: {2} | {3} bytes' -f (Join-Path $destino $p.Archivo), $p.Aprobado, $p.Anexos, $p.Bytes.Length)
    }
    $deEstaVez = @($plan | ForEach-Object { $_.Archivo }) + $nombreRegistro
    $otros = @(Get-ChildItem -LiteralPath $destino -Force | Where-Object { $deEstaVez -notcontains $_.Name } | ForEach-Object { $_.Name })
    if ($otros.Count -gt 0) { Write-Output ('No son de esta exportacion, no los subas: {0}' -f ($otros -join ', ')) }
    Write-BloqueFinal -Estado 'OK' -Bloqueo 'NINGUNO' -Destino $destino -Cantidad $plan.Count -Siguiente 'subir los archivos listados y pedir la demostracion de recepcion'
    exit 0
}
catch {
    Write-BloqueFinal -Estado 'FALLA' -Bloqueo $_.Exception.Message -Destino $destino -Cantidad 0 -Siguiente 'corregir el bloqueo y volver a correr'
    exit 1
}
