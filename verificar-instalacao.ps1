# Script de Verificação - Salesforce CLI e Configuração
# Execute este script para verificar se tudo está configurado corretamente

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Verificação de Instalação Salesforce" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Verificar Node.js
Write-Host "1. Verificando Node.js..." -ForegroundColor Yellow
try {
    $nodeVersion = node --version
    Write-Host "   ✅ Node.js instalado: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "   ❌ Node.js NÃO encontrado" -ForegroundColor Red
    Write-Host "   📥 Instale em: https://nodejs.org" -ForegroundColor Yellow
}
Write-Host ""

# Verificar npm
Write-Host "2. Verificando npm..." -ForegroundColor Yellow
try {
    $npmVersion = npm --version
    Write-Host "   ✅ npm instalado: $npmVersion" -ForegroundColor Green
} catch {
    Write-Host "   ❌ npm NÃO encontrado" -ForegroundColor Red
}
Write-Host ""

# Verificar Salesforce CLI
Write-Host "3. Verificando Salesforce CLI..." -ForegroundColor Yellow
try {
    $sfVersion = sf --version 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "   ✅ Salesforce CLI instalado" -ForegroundColor Green
        Write-Host "   Versão: $sfVersion" -ForegroundColor Gray
    } else {
        throw "CLI não encontrado"
    }
} catch {
    Write-Host "   ❌ Salesforce CLI NÃO encontrado" -ForegroundColor Red
    Write-Host "   📥 Instale com: npm install -g @salesforce/cli" -ForegroundColor Yellow
    Write-Host "   💡 Ou baixe o instalador: https://developer.salesforce.com/tools/salesforcecli" -ForegroundColor Yellow
}
Write-Host ""

# Verificar orgs autenticadas
Write-Host "4. Verificando orgs autenticadas..." -ForegroundColor Yellow
try {
    $orgs = sf org list 2>&1
    if ($?) {
        Write-Host "   ✅ Salesforce CLI respondeu" -ForegroundColor Green
        Write-Host "   Execute 'sf org list' para ver orgs autenticadas" -ForegroundColor Gray
    } else {
        Write-Host "   ⚠️  Nenhuma org autenticada ou CLI não configurado" -ForegroundColor Yellow
        Write-Host "   🔐 Autentique com: sf org login web" -ForegroundColor Yellow
    }
} catch {
    Write-Host "   ⚠️  Não foi possível verificar orgs" -ForegroundColor Yellow
    Write-Host "   🔐 Autentique com: sf org login web" -ForegroundColor Yellow
}
Write-Host ""

# Verificar extensões VS Code (se VS Code estiver instalado)
Write-Host "5. Verificando extensões VS Code/Cursor..." -ForegroundColor Yellow
$vscodeExtensions = @()
$cursorExtensions = @()

# Verificar VS Code
$vscodePath = "$env:USERPROFILE\.vscode\extensions"
if (Test-Path $vscodePath) {
    $vscodeExtensions = Get-ChildItem $vscodePath -Directory | Where-Object { $_.Name -like "*salesforce*" }
}

# Verificar Cursor
$cursorPath = "$env:USERPROFILE\.cursor\extensions"
if (Test-Path $cursorPath) {
    $cursorExtensions = Get-ChildItem $cursorPath -Directory | Where-Object { $_.Name -like "*salesforce*" }
}

if ($vscodeExtensions.Count -gt 0 -or $cursorExtensions.Count -gt 0) {
    Write-Host "   ✅ Extensões Salesforce encontradas" -ForegroundColor Green
    if ($vscodeExtensions.Count -gt 0) {
        Write-Host "   VS Code: $($vscodeExtensions.Count) extensão(ões)" -ForegroundColor Gray
    }
    if ($cursorExtensions.Count -gt 0) {
        Write-Host "   Cursor: $($cursorExtensions.Count) extensão(ões)" -ForegroundColor Gray
    }
} else {
    Write-Host "   ⚠️  Extensões Salesforce não encontradas" -ForegroundColor Yellow
    Write-Host "   📥 Instale: Salesforce Extension Pack no Cursor/VS Code" -ForegroundColor Yellow
}
Write-Host ""

# Resumo
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Resumo" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Próximos passos:" -ForegroundColor Yellow
Write-Host "1. Se o CLI não está instalado, execute como Admin:" -ForegroundColor White
Write-Host "   npm install -g @salesforce/cli" -ForegroundColor Gray
Write-Host ""
Write-Host "2. Crie uma conta Developer Edition:" -ForegroundColor White
Write-Host "   https://developer.salesforce.com/signup" -ForegroundColor Gray
Write-Host ""
Write-Host "3. Autentique no Salesforce:" -ForegroundColor White
Write-Host "   sf org login web --alias minha-org" -ForegroundColor Gray
Write-Host ""
Write-Host "4. Instale as extensões no Cursor:" -ForegroundColor White
Write-Host "   Ctrl+Shift+X → Busque 'Salesforce Extension Pack'" -ForegroundColor Gray
Write-Host ""
Write-Host "5. Consulte o guia completo:" -ForegroundColor White
Write-Host "   INSTALACAO_SALESFORCE.md" -ForegroundColor Gray
Write-Host ""
