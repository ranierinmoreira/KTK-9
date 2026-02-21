# Script para sincronizar com GitHub
# Execute após configurar autenticação (token ou SSH)

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Sincronizando com GitHub" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Verificar status
Write-Host "1. Verificando status local..." -ForegroundColor Yellow
git status --short
Write-Host ""

# Fazer pull (buscar mudanças do GitHub)
Write-Host "2. Fazendo pull do GitHub..." -ForegroundColor Yellow
git pull origin main
if ($LASTEXITCODE -eq 0) {
    Write-Host "   ✅ Pull realizado com sucesso!" -ForegroundColor Green
} else {
    Write-Host "   ⚠️  Pull falhou. Verifique autenticação." -ForegroundColor Yellow
    Write-Host "   💡 Consulte GUIA_GITHUB_PUSH.md para configurar autenticação" -ForegroundColor Yellow
}
Write-Host ""

# Verificar se há mudanças para commitar
Write-Host "3. Verificando mudanças locais..." -ForegroundColor Yellow
$status = git status --porcelain
if ($status) {
    Write-Host "   📝 Mudanças encontradas:" -ForegroundColor Yellow
    git status --short
    Write-Host ""
    Write-Host "   Para commitar, execute:" -ForegroundColor White
    Write-Host "   git add ." -ForegroundColor Gray
    Write-Host "   git commit -m 'Sua mensagem aqui'" -ForegroundColor Gray
} else {
    Write-Host "   ✅ Nenhuma mudança para commitar" -ForegroundColor Green
}
Write-Host ""

# Verificar commits locais não enviados
Write-Host "4. Verificando commits não enviados..." -ForegroundColor Yellow
$localCommits = git log origin/main..HEAD --oneline 2>&1
if ($localCommits -and $localCommits -notmatch "fatal") {
    Write-Host "   📤 Commits locais não enviados:" -ForegroundColor Yellow
    git log origin/main..HEAD --oneline
    Write-Host ""
    Write-Host "   Para enviar, execute:" -ForegroundColor White
    Write-Host "   git push -u origin main" -ForegroundColor Gray
} else {
    Write-Host "   ✅ Todos os commits já foram enviados" -ForegroundColor Green
}
Write-Host ""

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Concluído!" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
