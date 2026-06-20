<#
.SYNOPSIS
    Autentica em uma org Salesforce e registra no log.

.PARAMETER Alias
    Alias da org (padrão: minha-org-dev).

.EXAMPLE
    .\scripts\sf-auth.ps1
    .\scripts\sf-auth.ps1 -Alias "taekwon-dev"
#>

param(
    [string]$Alias = "minha-org-dev"
)

$projectRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$logScript = Join-Path $projectRoot "scripts\log-activity.ps1"

Set-Location $projectRoot

Write-Host "Abrindo login Salesforce para alias: $Alias" -ForegroundColor Cyan
Write-Host "O navegador sera aberto. Faca login na sua Developer Edition." -ForegroundColor Yellow

try {
    & sf org login web --alias $Alias --set-default
  if ($LASTEXITCODE -eq 0) {
        & $logScript -Action "AUTH" -Message "Org autenticada com sucesso: alias=$Alias"
        Write-Host "Autenticacao concluida! Alias: $Alias" -ForegroundColor Green
        Write-Host "Proximo passo: .\scripts\sf-deploy.ps1 -TargetOrg $Alias" -ForegroundColor Cyan
        exit 0
    }

    & $logScript -Action "ERROR" -Message "Falha na autenticacao Salesforce: alias=$Alias"
    exit 1
} catch {
    & $logScript -Action "ERROR" -Message "Erro na autenticacao: $($_.Exception.Message)"
    exit 1
}
