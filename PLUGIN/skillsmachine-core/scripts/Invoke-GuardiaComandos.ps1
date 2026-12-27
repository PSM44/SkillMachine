# Guardia de comandos. Se ejecuta antes de cada Bash y bloquea lo prohibido.
# Contrato: lee el JSON del hook por stdin y responde JSON por stdout.
# Estilo segun SKILL.POWERSHELL.INTERACTIVE_SAFETY: sin else, sin here-strings largos.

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
$comando = ''
if ($null -ne $payload.tool_input) { $comando = [string]$payload.tool_input.command }
if ([string]::IsNullOrWhiteSpace($comando)) { exit 0 }

$rutaReglas = Join-Path $PSScriptRoot 'reglas.json'
if (-not (Test-Path -LiteralPath $rutaReglas)) {
    Write-Negativa 'No se encontro scripts/reglas.json, asi que no se puede verificar el comando. Revisa la instalacion del paquete.'
    exit 0
}

$reglas = (Get-Content -LiteralPath $rutaReglas -Raw -Encoding utf8 | ConvertFrom-Json).comandos

foreach ($regla in $reglas) {
    if ($comando -match $regla.patron) {
        Write-Negativa ("[{0}] {1} Ver skills/{2}/SKILL.md" -f $regla.id, $regla.razon, $regla.skill)
        exit 0
    }
}

exit 0
