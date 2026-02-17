# ⚡ Início Rápido - Salesforce Apex

## 🎯 O que você precisa fazer AGORA:

### ✅ PASSO 1: Instalar Salesforce CLI (5 minutos)

**Opção A - Via npm (Requer PowerShell como Admin):**
1. Clique com botão direito no menu Iniciar
2. Escolha "Windows PowerShell (Admin)" ou "Terminal (Admin)"
3. Execute:
   ```powershell
   npm install -g @salesforce/cli
   ```
4. Aguarde a instalação
5. Verifique: `sf --version`

**Opção B - Instalador Windows (Mais fácil):**
1. Acesse: https://developer.salesforce.com/tools/salesforcecli
2. Baixe o instalador para Windows
3. Execute o `.exe` baixado
4. Siga as instruções

---

### ✅ PASSO 2: Criar Conta Developer Edition (2 minutos)

1. Acesse: **https://developer.salesforce.com/signup**
2. Preencha o formulário:
   - Nome e Sobrenome
   - Email válido
   - Escolha um nome de usuário único
   - Crie uma senha forte
3. Confirme seu email
4. **Guarde suas credenciais!** 📝

---

### ✅ PASSO 3: Instalar Extensões no Cursor (2 minutos)

1. Abra o **Cursor**
2. Pressione **`Ctrl+Shift+X`**
3. Procure: **`Salesforce Extension Pack`**
4. Clique em **Instalar**
5. Aguarde todas as extensões instalarem

---

### ✅ PASSO 4: Autenticar no Salesforce (1 minuto)

1. Abra o **PowerShell** (normal, não precisa ser admin)
2. Execute:
   ```powershell
   sf org login web --alias minha-org-dev
   ```
3. O navegador abrirá automaticamente
4. Faça login com suas credenciais da Developer Edition
5. Autorize o acesso
6. Volte ao terminal - deve mostrar sucesso!

---

### ✅ PASSO 5: Criar Primeiro Projeto (2 minutos)

1. No **Cursor**, pressione **`Ctrl+Shift+P`**
2. Digite: **`SFDX: Create Project`**
3. Escolha: **Standard**
4. Nomeie: `meu-primeiro-projeto`
5. Escolha onde salvar
6. Pronto! Projeto criado!

---

### ✅ PASSO 6: Criar Primeira Classe Apex (1 minuto)

1. No projeto criado, pressione **`Ctrl+Shift+P`**
2. Digite: **`SFDX: Create Apex Class`**
3. Nomeie: `MinhaPrimeiraClasse`
4. Escolha template: **DefaultApexClass**
5. Pronto! Sua primeira classe está criada!

---

### ✅ PASSO 7: Fazer Deploy (1 minuto)

1. Clique com botão direito na classe `.cls`
2. Escolha: **`SFDX: Deploy Source to Org`**
3. Aguarde o deploy
4. Abra sua org: **`Ctrl+Shift+P`** → **`SFDX: Open Org`**
5. Vá em: **Setup → Apex Classes**
6. Sua classe deve estar lá! 🎉

---

## 📋 Checklist Rápido

- [ ] Salesforce CLI instalado (`sf --version` funciona)
- [ ] Conta Developer Edition criada
- [ ] Extensões instaladas no Cursor
- [ ] Autenticado (`sf org login web`)
- [ ] Projeto criado
- [ ] Primeira classe criada
- [ ] Deploy realizado

---

## 🆘 Problemas?

### "sf não é reconhecido"
→ Feche e reabra o terminal, ou reinstale o CLI

### Extensão não instala
→ Reinicie o Cursor e tente novamente

### Autenticação falha
→ Verifique suas credenciais e tente: `sf org logout --all` depois `sf org login web`

---

## 📚 Documentação Completa

Para mais detalhes, consulte:
- **`INSTALACAO_SALESFORCE.md`** - Guia completo passo a passo
- **`SALESFORCE_SETUP.md`** - Configurações e recursos

---

## 🎓 Próximos Passos

Depois de completar tudo acima:

1. Explore o **Trailhead**: https://trailhead.salesforce.com
2. Pratique criando mais classes
3. Aprenda sobre **SOQL** (queries)
4. Estude **Triggers** e **Testes**

---

**Boa sorte! 🚀**
