<#
.SYNOPSIS
    Registra atividades e alterações do projeto KTK-9.

.DESCRIPTION
    Adiciona entradas ao arquivo logs/activity.log com timestamp, autor e detalhes.
    Use este script sempre que fizer deploy, alterações importantes ou operações Salesforce.

.PARAMETER Action
    Tipo da ação (ex: DEPLOY, CREATE, UPDATE, INSTALL, ERROR, INFO).

.PARAMETER Message
    Descrição do que foi feito ou alterado.

.PARAMETER Files
    Lista de arquivos afetados (opcional).

.EXAMPLE
    .\scripts\log-activity.ps1 -Action "DEPLOY" -Message "Deploy force-app concluído" -Files @("force-app/main/default/classes/")

.EXAMPLE
    .\scripts\log-activity.ps1 -Action "UPDATE" -Message "Atualizado studentList.js" -Files @("force-app/main/default/lwc/studentList/studentList.js")
#>

param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('CREATE', 'UPDATE', 'DELETE', 'DEPLOY', 'INSTALL', 'AUTH', 'TEST', 'ERROR', 'INFO')]
    [string]$Action,

    [Parameter(Mandatory = $true)]
    [string]$Message,

    [string[]]$Files = @(),

    [string]$Author = $env:USERNAME
)

$projectRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$logDir = Join-Path $projectRoot "logs"
$logFile = Join-Path $logDir "activity.log"
$indexFile = Join-Path $logDir "index.json"

if (-not (Test-Path $logDir)) {
    New-Item -ItemType Directory -Path $logDir -Force | Out-Null
}

$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
$entryId = [guid]::NewGuid().ToString("N").Substring(0, 8)

$filesText = if ($Files.Count -gt 0) { " | Arquivos: $($Files -join ', ')" } else { "" }
$logLine = "[$timestamp] [$Action] [$entryId] [$Author] $Message$filesText"

Add-Content -Path $logFile -Value $logLine -Encoding UTF8

# Atualiza índice JSON para consultas rápidas
$index = @()
if (Test-Path $indexFile) {
    try {
        $index = Get-Content $indexFile -Raw -Encoding UTF8 | ConvertFrom-Json
        if ($null -eq $index) { $index = @() }
    } catch {
        $index = @()
    }
}

$newEntry = [ordered]@{
    id        = $entryId
    timestamp = $timestamp
    action    = $Action
    author    = $Author
    message   = $Message
    files     = $Files
}

$indexList = [System.Collections.ArrayList]@()
if ($index -is [array]) {
    foreach ($item in $index) { [void]$indexList.Add($item) }
} elseif ($index) {
    [void]$indexList.Add($index)
}
[void]$indexList.Add($newEntry)

$indexList | ConvertTo-Json -Depth 5 | Set-Content $indexFile -Encoding UTF8

Write-Host "Log registrado: $logLine" -ForegroundColor Green
return $entryId
