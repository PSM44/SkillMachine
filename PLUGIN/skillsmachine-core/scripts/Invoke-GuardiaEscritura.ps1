# Guardia de escritura. Se ejecuta antes de cada Write, Edit o NotebookEdit.
# Impide escribir fuera del root autorizado y en rutas de credenciales.
# Estilo segun SKILL.POWERSHELL.INTERACTIVE_SAFETY: sin else.

$ErrorActionPreference = 'Stop'

function Write-Negativa {
    param([string]$Razon)
    $salida = @{
        hookSpecificOutput = @{
            hookEventName            = 'PreToolUse'
            permissionDecision       = 'deny'
            permissionDecisionReason = $Razon
        }
    }
    $salida | ConvertTo-Json -Depth 4 -Compress
}

$raw = [Console]::In.ReadToEnd()
if ([string]::IsNullOrWhiteSpace($raw)) { exit 0 }

$payload = $raw | ConvertFrom-Json
$destino = ''
if ($null -ne $payload.tool_input) { $destino = [string]$payload.tool_input.file_path }
if ([string]::IsNullOrWhiteSpace($destino)) { exit 0 }

$rutaReglas = Join-Path $PSScriptRoot 'reglas.json'
$config = (Get-Content -LiteralPath $rutaReglas -Raw -Encoding utf8 | ConvertFrom-Json).escritura

$root = $env:CLAUDE_PROJECT_DIR
if ([string]::IsNullOrWhiteSpace($root)) { $root = (Get-Location).Path }
$rootCompleto = [System.IO.Path]::GetFullPath($root)
if (-not $rootCompleto.EndsWith([System.IO.Path]::DirectorySeparatorChar)) {
    $rootCompleto = $rootCompleto + [System.IO.Path]::DirectorySeparatorChar
}

$destinoCompleto = [System.IO.Path]::GetFullPath($destino)

if (-not $destinoCompleto.StartsWith($rootCompleto, [System.StringComparison]::OrdinalIgnoreCase)) {
    Write-Negativa ("[FUERA-DE-ROOT] {0} Destino: {1}. Root autorizado: {2}" -f $config.razon_fuera_de_root, $destinoCompleto, $rootCompleto)
    exit 0
}

foreach ($protegida in $config.rutas_protegidas) {
    if ($destinoCompleto -like ('*' + $protegida + '*')) {
        Write-Negativa ("[RUTA-PROTEGIDA] {0} Destino: {1}" -f $config.razon_protegida, $destinoCompleto)
        exit 0
    }
}

exit 0
