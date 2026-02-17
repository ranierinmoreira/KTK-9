# 🚀 Guia Passo a Passo - Instalação do Salesforce CLI

## ✅ Status Atual
- ✅ Node.js instalado (v22.19.0)
- ✅ npm instalado (v10.9.3)
- ❌ Salesforce CLI não instalado

---

## 📋 PASSO 1: Instalar Salesforce CLI

### Opção A: Via npm (Recomendado - Requer Administrador)

1. **Abra o PowerShell como Administrador:**
   - Clique com botão direito no menu Iniciar
   - Selecione "Windows PowerShell (Admin)" ou "Terminal (Admin)"

2. **Execute o comando:**
   ```powershell
   npm install -g @salesforce/cli
   ```

3. **Aguarde a instalação** (pode levar alguns minutos)

4. **Verifique a instalação:**
   ```powershell
   sf --version
   ```
   Você deve ver algo como: `@salesforce/cli/2.x.x`

### Opção B: Instalador Windows (Mais Fácil)

1. **Baixe o instalador:**
   - Acesse: https://developer.salesforce.com/tools/salesforcecli
   - Clique em "Download for Windows"

2. **Execute o instalador:**
   - Execute o arquivo `.exe` baixado
   - Siga as instruções do instalador

3. **Verifique a instalação:**
   ```powershell
   sf --version
   ```

---

## 📋 PASSO 2: Instalar Extensões no Cursor/VS Code

### Método 1: Via Interface (Recomendado)

1. **Abra o Cursor**
2. **Pressione `Ctrl+Shift+X`** para abrir a aba de Extensões
3. **Procure por:** `Salesforce Extension Pack`
4. **Clique em "Instalar"** no pacote oficial da Salesforce
5. **Aguarde a instalação** de todas as extensões incluídas

### Método 2: Via Command Palette

1. **Pressione `Ctrl+Shift+P`**
2. **Digite:** `Extensions: Install Extensions`
3. **Procure:** `Salesforce Extension Pack`
4. **Clique em Instalar**

### Método 3: Instalação Manual (se necessário)

Se a instalação automática não funcionar, instale individualmente:

1. `Salesforce Extension Pack` (ID: `salesforce.salesforcedx-vscode`)
2. `Apex Language Server` (ID: `salesforce.apex-language-server-extension`)

---

## 📋 PASSO 3: Criar Conta Developer Edition (Gratuita)

1. **Acesse:** https://developer.salesforce.com/signup

2. **Preencha o formulário:**
   - Nome
   - Sobrenome
   - Email (use um email válido)
   - Nome de usuário (será seu login)
   - Senha
   - Confirmação de senha
   - Aceite os termos

3. **Confirme seu email:**
   - Verifique sua caixa de entrada
   - Clique no link de confirmação

4. **Complete o perfil:**
   - Preencha algumas informações básicas
   - Escolha seu país (Brasil)

5. **Pronto!** Você terá acesso a um ambiente completo

**Nota:** Guarde suas credenciais (usuário e senha) em local seguro!

---

## 📋 PASSO 4: Autenticar no Salesforce via CLI

### Primeira Autenticação

1. **Abra o PowerShell** (não precisa ser admin agora)

2. **Execute o comando de autenticação:**
   ```powershell
   sf org login web --alias minha-org-dev
   ```

3. **Será aberto o navegador:**
   - Faça login com suas credenciais da Developer Edition
   - Autorize o acesso
   - Volte ao terminal quando concluir

4. **Verifique a autenticação:**
   ```powershell
   sf org list
   ```
   Você deve ver sua org listada!

---

## 📋 PASSO 5: Criar Primeiro Projeto no Cursor

### Via Command Palette

1. **Abra o Cursor**
2. **Pressione `Ctrl+Shift+P`**
3. **Digite:** `SFDX: Create Project`
4. **Escolha o tipo:**
   - **Standard** - Projeto completo com estrutura padrão
   - **Empty** - Projeto vazio (mais controle)
5. **Nomeie seu projeto:** (ex: `meu-primeiro-projeto-sf`)
6. **Escolha a pasta:** Selecione onde salvar
7. **Aguarde a criação**

### Estrutura Criada

```
meu-primeiro-projeto-sf/
├── .sfdx/
├── .vscode/
├── force-app/
│   └── main/
│       └── default/
│           ├── classes/
│           ├── triggers/
│           └── ...
├── manifest/
├── sfdx-project.json
└── README.md
```

---

## 📋 PASSO 6: Autenticar Projeto no Cursor

1. **Abra o projeto criado no Cursor**
2. **Pressione `Ctrl+Shift+P`**
3. **Digite:** `SFDX: Authorize an Org`
4. **Escolha:**
   - **Production** - Org de produção
   - **Sandbox** - Org de sandbox
   - **Developer Edition** - Sua org de desenvolvimento (escolha esta!)
5. **Nomeie o alias:** (ex: `dev-org`)
6. **Siga o fluxo no navegador**
7. **Pronto!** Projeto autenticado

---

## 📋 PASSO 7: Criar Primeira Classe Apex

### Via Command Palette

1. **No Cursor, pressione `Ctrl+Shift+P`**
2. **Digite:** `SFDX: Create Apex Class`
3. **Nomeie:** `MinhaPrimeiraClasse`
4. **Escolha o template:**
   - **DefaultApexClass** - Classe básica
   - **ApexUnitTest** - Classe de teste
5. **A classe será criada em:** `force-app/main/default/classes/`

### Exemplo de Classe Criada

```apex
public class MinhaPrimeiraClasse {
    public void meuMetodo() {
        System.debug('Olá Salesforce!');
    }
}
```

---

## 📋 PASSO 8: Fazer Deploy da Classe

### Método 1: Via Command Palette

1. **Clique com botão direito na classe `.cls`**
2. **Selecione:** `SFDX: Deploy Source to Org`
3. **Ou pressione `Ctrl+Shift+P`** e digite: `SFDX: Deploy Source to Org`
4. **Escolha a classe ou pasta**
5. **Aguarde o deploy**

### Método 2: Via Terminal

```powershell
# Deploy de uma classe específica
sf project deploy start --source-dir force-app/main/default/classes/MinhaPrimeiraClasse.cls

# Deploy de todo o projeto
sf project deploy start
```

### Verificar Deploy

1. **No Cursor:** `Ctrl+Shift+P`
2. **Digite:** `SFDX: Open Org`
3. **Sua org abrirá no navegador**
4. **Vá em:** Setup → Apex Classes
5. **Sua classe deve estar lá!**

---

## 🎯 Comandos Úteis para Praticar

```powershell
# Listar orgs autenticadas
sf org list

# Abrir org no navegador
sf org open

# Ver status do deploy
sf project deploy report

# Executar testes Apex
sf apex run test --class-names MinhaPrimeiraClasseTest

# Ver logs de debug
sf apex log tail

# Criar classe via CLI
sf apex generate class --name NovaClasse --template DefaultApexClass
```

---

## ✅ Checklist de Verificação

Marque conforme completa:

- [ ] Salesforce CLI instalado (`sf --version` funciona)
- [ ] Extensões Salesforce instaladas no Cursor
- [ ] Conta Developer Edition criada
- [ ] Autenticado via CLI (`sf org login web`)
- [ ] Projeto criado no Cursor
- [ ] Projeto autenticado no Cursor
- [ ] Primeira classe Apex criada
- [ ] Deploy realizado com sucesso

---

## 🐛 Problemas Comuns e Soluções

### Problema: "sf não é reconhecido"
**Solução:** 
- Feche e reabra o terminal
- Verifique se o PATH está correto
- Reinstale o Salesforce CLI

### Problema: Extensão não instala
**Solução:**
- Reinicie o Cursor
- Verifique conexão com internet
- Tente instalar individualmente

### Problema: Autenticação falha
**Solução:**
- Verifique suas credenciais
- Tente: `sf org logout --all` e autentique novamente
- Use modo web: `sf org login web`

### Problema: Deploy falha
**Solução:**
- Verifique os logs: `sf project deploy report`
- Valide o código: `sf project validate source`
- Verifique se está autenticado: `sf org list`

---

## 📚 Próximos Passos

1. ✅ Complete a instalação acima
2. 📖 Explore o Trailhead: https://trailhead.salesforce.com
3. 💻 Pratique criando mais classes Apex
4. 🧪 Aprenda sobre testes Apex
5. 🔗 Explore integrações com APIs

---

## 🆘 Precisa de Ajuda?

Se encontrar problemas:
1. Verifique os logs de erro
2. Consulte a documentação: https://developer.salesforce.com/docs
3. Participe da comunidade Salesforce Brasil

---

**Boa sorte com seu aprendizado em Salesforce! 🚀**
