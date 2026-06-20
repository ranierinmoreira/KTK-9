<#
.SYNOPSIS
    Executa deploy Salesforce e registra no log de atividades.

.PARAMETER SourceDir
    Diretório de origem (padrão: force-app).

.PARAMETER TargetOrg
    Alias da org Salesforce (opcional).

.EXAMPLE
    .\scripts\sf-deploy.ps1
    .\scripts\sf-deploy.ps1 -SourceDir "force-app/main/default/classes" -TargetOrg "minha-org-dev"
#>

param(
    [string]$SourceDir = "force-app",
    [string]$TargetOrg = ""
)

$projectRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$logScript = Join-Path $projectRoot "scripts\log-activity.ps1"

Set-Location $projectRoot

Write-Host "Iniciando deploy de: $SourceDir" -ForegroundColor Cyan

$deployArgs = @("project", "deploy", "start", "--source-dir", $SourceDir, "--json")
if ($TargetOrg) {
    $deployArgs += @("--target-org", $TargetOrg)
}

try {
    $result = & sf @deployArgs 2>&1 | Out-String
    $json = $result | ConvertFrom-Json -ErrorAction SilentlyContinue

    if ($json -and $json.status -eq 0) {
        & $logScript -Action "DEPLOY" -Message "Deploy concluído com sucesso: $SourceDir" -Files @($SourceDir)
        Write-Host "Deploy concluído com sucesso!" -ForegroundColor Green
        exit 0
    }

    $errorMsg = if ($json -and $json.message) { $json.message } else { $result }
    & $logScript -Action "ERROR" -Message "Falha no deploy: $SourceDir - $errorMsg" -Files @($SourceDir)
    Write-Host "Falha no deploy:" -ForegroundColor Red
    Write-Host $errorMsg
    exit 1
} catch {
    & $logScript -Action "ERROR" -Message "Erro ao executar deploy: $($_.Exception.Message)" -Files @($SourceDir)
    Write-Host "Erro: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
