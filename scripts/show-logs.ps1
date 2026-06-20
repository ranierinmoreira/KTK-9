<#
.SYNOPSIS
    Exibe o histórico de atividades do projeto.

.PARAMETER Last
    Quantidade de entradas recentes (padrão: 20).

.PARAMETER Action
    Filtrar por tipo de ação (CREATE, UPDATE, DEPLOY, etc.).

.EXAMPLE
    .\scripts\show-logs.ps1
    .\scripts\show-logs.ps1 -Last 50 -Action DEPLOY
#>

param(
    [int]$Last = 20,
    [string]$Action = ""
)

$projectRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$logFile = Join-Path $projectRoot "logs\activity.log"

if (-not (Test-Path $logFile)) {
    Write-Host "Nenhum log encontrado. Execute log-activity.ps1 para registrar atividades." -ForegroundColor Yellow
    exit 0
}

$lines = Get-Content $logFile -Encoding UTF8

if ($Action) {
    $lines = $lines | Where-Object { $_ -match "\[$Action\]" }
}

$lines | Select-Object -Last $Last | ForEach-Object { Write-Host $_ }

Write-Host ""
Write-Host "Total exibido: $([Math]::Min($Last, ($lines | Measure-Object).Count)) entradas" -ForegroundColor Cyan
