# 🔐 Guia: Como Fazer Push para o GitHub

## ✅ O que já foi feito:

1. ✅ Remote configurado corretamente: `https://github.com/ranierinmoreira/KTK-9.git`
2. ✅ Commit criado com sucesso (43 arquivos, 5899 linhas)
3. ❌ Push falhou por falta de autenticação

---

## 🔑 Problema: Autenticação Necessária

O GitHub não permite mais usar senha diretamente. Você precisa usar um **Personal Access Token (PAT)**.

---

## 🚀 Solução: Opção 1 - Personal Access Token (Recomendado)

### Passo 1: Criar Token no GitHub

1. **Acesse:** https://github.com/settings/tokens
2. **Clique em:** "Generate new token" → "Generate new token (classic)"
3. **Nomeie o token:** (ex: "KTK-9-Push")
4. **Selecione permissões:**
   - ✅ `repo` (acesso completo aos repositórios)
5. **Clique em:** "Generate token"
6. **COPIE O TOKEN** (você só verá uma vez!)

### Passo 2: Fazer Push com Token

**No PowerShell, execute:**

```powershell
# O Git vai pedir usuário e senha
# Usuário: ranierinmoreira
# Senha: COLE O TOKEN AQUI (não sua senha do GitHub!)
git push -u origin main
```

**OU configure o token diretamente:**

```powershell
# Substitua SEU_TOKEN pelo token que você copiou
git remote set-url origin https://SEU_TOKEN@github.com/ranierinmoreira/KTK-9.git

# Depois faça push normalmente
git push -u origin main
```

---

## 🔐 Solução: Opção 2 - SSH (Mais Seguro)

### Passo 1: Gerar Chave SSH

```powershell
# Gerar chave SSH (se ainda não tiver)
ssh-keygen -t ed25519 -C "seu-email@exemplo.com"

# Quando pedir, pressione Enter para usar local padrão
# Digite uma senha (ou deixe vazio)
```

### Passo 2: Copiar Chave Pública

```powershell
# Mostrar chave pública
cat ~/.ssh/id_ed25519.pub

# OU no Windows:
type $env:USERPROFILE\.ssh\id_ed25519.pub
```

**Copie toda a chave** (começa com `ssh-ed25519`)

### Passo 3: Adicionar Chave no GitHub

1. **Acesse:** https://github.com/settings/keys
2. **Clique em:** "New SSH key"
3. **Cole a chave** que você copiou
4. **Salve**

### Passo 4: Mudar Remote para SSH

```powershell
# Mudar de HTTPS para SSH
git remote set-url origin git@github.com:ranierinmoreira/KTK-9.git

# Verificar
git remote -v

# Fazer push
git push -u origin main
```

---

## 🛠️ Solução: Opção 3 - GitHub CLI (Mais Fácil)

### Passo 1: Instalar GitHub CLI

```powershell
# Via winget (Windows 11)
winget install --id GitHub.cli

# OU baixe em: https://cli.github.com/
```

### Passo 2: Autenticar

```powershell
# Autenticar no GitHub
gh auth login

# Escolha:
# - GitHub.com
# - HTTPS
# - Login via navegador
```

### Passo 3: Fazer Push

```powershell
git push -u origin main
```

---

## 📋 Comandos Rápidos (Já Executados)

```powershell
# ✅ Remote já configurado
git remote set-url origin https://github.com/ranierinmoreira/KTK-9.git

# ✅ Commit já criado
git commit -m "Initial commit: App React Native Taekwondo + Guias Salesforce"

# ⏳ Falta apenas fazer push
git push -u origin main
```

---

## 🐛 Problemas Comuns

### "fatal: unable to access"
**Solução:** Configure autenticação (token ou SSH)

### "remote: Support for password authentication was removed"
**Solução:** Use Personal Access Token ao invés de senha

### "Permission denied (publickey)"
**Solução:** Configure chave SSH ou use HTTPS com token

---

## ✅ Checklist Final

- [ ] Token criado no GitHub (Opção 1) OU
- [ ] Chave SSH configurada (Opção 2) OU
- [ ] GitHub CLI instalado e autenticado (Opção 3)
- [ ] Remote configurado corretamente ✅
- [ ] Commit criado ✅
- [ ] Push realizado ⏳

---

## 🎯 Recomendação

**Para começar rápido:** Use **Opção 1 (Personal Access Token)**

**Para segurança a longo prazo:** Use **Opção 2 (SSH)**

**Para facilitar:** Use **Opção 3 (GitHub CLI)**

---

## 📞 Depois do Push

Quando o push funcionar, você verá:

```
Enumerating objects: 43, done.
Counting objects: 100% (43/43), done.
Writing objects: 100% (43/43), done.
To https://github.com/ranierinmoreira/KTK-9.git
 * [new branch]      main -> main
Branch 'main' set up to track remote branch 'main' from 'origin'.
```

**E seu repositório no GitHub estará atualizado! 🎉**

---

**Escolha uma opção acima e execute os comandos!**
