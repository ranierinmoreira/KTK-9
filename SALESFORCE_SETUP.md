# 🚀 Guia de Configuração para Desenvolvimento Apex no Cursor/VS Code

## 📦 Extensões Necessárias

### 1. Salesforce Extension Pack (Recomendado)
**Nome:** `Salesforce Extension Pack`  
**ID:** `salesforce.salesforcedx-vscode`  
**Link:** [VS Code Marketplace](https://marketplace.visualstudio.com/items?itemName=salesforce.salesforcedx-vscode)

Este pacote inclui todas as extensões necessárias:
- ✅ Salesforce CLI Integration
- ✅ Apex Language Server
- ✅ Apex Debugger
- ✅ Visualforce Language Support
- ✅ Lightning Web Components
- ✅ SOQL Language Support

### 2. Instalação Individual (Alternativa)

Se preferir instalar individualmente:

- **Apex Language Server**
  - ID: `salesforce.apex-language-server-extension`
  
- **Salesforce CLI Integration**
  - ID: `salesforce.salesforcedx-vscode-core`

## 🔧 Pré-requisitos

### 1. Instalar Salesforce CLI (SFDX)

**Windows:**
```powershell
# Opção 1: Via npm (recomendado)
npm install -g @salesforce/cli

# Opção 2: Via instalador
# Baixe em: https://developer.salesforce.com/tools/salesforcecli
```

**Verificar instalação:**
```bash
sf --version
```

### 2. Criar Conta Developer Edition (Gratuita)

1. Acesse: https://developer.salesforce.com/signup
2. Preencha o formulário
3. Você receberá um ambiente completo para desenvolvimento

## 📝 Configuração no Cursor/VS Code

### Passo 1: Instalar Extensões

1. Abra o Cursor/VS Code
2. Pressione `Ctrl+Shift+X` (ou `Cmd+Shift+X` no Mac)
3. Procure por: **"Salesforce Extension Pack"**
4. Clique em **Instalar**

### Passo 2: Autenticar no Salesforce

1. Abra o Command Palette: `Ctrl+Shift+P` (ou `Cmd+Shift+P`)
2. Digite: `SFDX: Authorize an Org`
3. Escolha o tipo de org (Production, Sandbox, Developer Edition)
4. Siga o fluxo de autenticação no navegador

### Passo 3: Criar Projeto Salesforce

1. Command Palette: `Ctrl+Shift+P`
2. Digite: `SFDX: Create Project`
3. Escolha:
   - **Standard** (projeto padrão)
   - **Empty** (projeto vazio)
   - **Visualforce** (se necessário)
4. Nomeie seu projeto
5. Escolha a pasta de destino

## 📁 Estrutura de um Projeto Apex

```
meu-projeto-salesforce/
├── .sfdx/
│   └── (configurações)
├── force-app/
│   └── main/
│       └── default/
│           ├── classes/          # Classes Apex
│           ├── triggers/         # Triggers Apex
│           ├── objects/          # Objetos customizados
│           ├── layouts/         # Layouts
│           └── lwc/             # Lightning Web Components
├── manifest/
│   └── package.xml              # Manifesto de deploy
└── sfdx-project.json            # Configuração do projeto
```

## 💻 Criando sua Primeira Classe Apex

### 1. Criar Classe

1. Command Palette: `Ctrl+Shift+P`
2. Digite: `SFDX: Create Apex Class`
3. Nomeie a classe (ex: `StudentController`)
4. Escolha o template (Basic, Test, etc.)

### 2. Exemplo de Classe Apex

```apex
public class StudentController {
    
    // Método para buscar alunos
    public static List<Student__c> getAllStudents() {
        return [
            SELECT Id, Name, Email__c, Phone__c, Belt__c
            FROM Student__c
            ORDER BY Name
            LIMIT 100
        ];
    }
    
    // Método para buscar aluno por ID
    public static Student__c getStudentById(Id studentId) {
        return [
            SELECT Id, Name, Email__c, Phone__c, Belt__c, 
                   BirthDate__c, Address__c, Notes__c
            FROM Student__c
            WHERE Id = :studentId
            LIMIT 1
        ];
    }
    
    // Método para salvar aluno
    public static Student__c saveStudent(Student__c student) {
        upsert student;
        return student;
    }
    
    // Método para deletar aluno
    public static void deleteStudent(Id studentId) {
        Student__c student = [
            SELECT Id FROM Student__c WHERE Id = :studentId LIMIT 1
        ];
        delete student;
    }
}
```

## 🎯 Comandos Úteis do Salesforce CLI

### Autenticação
```bash
# Autenticar em uma org
sf org login web --alias minha-org

# Listar orgs autenticadas
sf org list

# Abrir org no navegador
sf org open
```

### Deploy
```bash
# Deploy para org
sf project deploy start

# Deploy específico
sf project deploy start --source-dir force-app/main/default/classes

# Verificar status
sf project deploy report
```

### Desenvolvimento
```bash
# Criar classe Apex
sf apex generate class --name MinhaClasse --template DefaultApexClass

# Executar testes
sf apex run test --class-names MinhaClasseTest --result-format human

# Abrir debugger
sf apex debug log tail
```

## 🔍 Recursos da Extensão

### IntelliSense
- ✅ Autocompletar código
- ✅ Sugestões contextuais
- ✅ Documentação inline

### Navegação
- ✅ Go to Definition (`F12`)
- ✅ Find All References (`Shift+F12`)
- ✅ Peek Definition (`Alt+F12`)

### Debugging
- ✅ Breakpoints
- ✅ Step through code
- ✅ Inspect variables
- ✅ View debug logs

### SOQL Support
- ✅ Syntax highlighting
- ✅ Autocomplete para objetos e campos
- ✅ Validação de queries

## 📚 Recursos Adicionais

### Documentação Oficial
- [Apex Developer Guide](https://developer.salesforce.com/docs/atlas.en-us.apexcode.meta/apexcode/)
- [Salesforce CLI Guide](https://developer.salesforce.com/docs/atlas.en-us.sfdx_cli_reference.meta/sfdx_cli_reference/)

### Trailhead
- [Apex Basics & Database](https://trailhead.salesforce.com/content/learn/modules/apex_database)
- [Apex Testing](https://trailhead.salesforce.com/content/learn/modules/apex_testing)

## ⚙️ Configurações Recomendadas (settings.json)

```json
{
  "salesforcedx-vscode-apex.enable-semantic-errors": true,
  "salesforcedx-vscode-apex.advanced.enable-completion-statistics": true,
  "salesforcedx-vscode-core.telemetry.enabled": false,
  "files.exclude": {
    "**/.sfdx": false
  }
}
```

## 🐛 Troubleshooting

### Problema: Apex Language Server não inicia
**Solução:**
1. Command Palette: `SFDX: Restart Apex Language Server`
2. Verifique se o Salesforce CLI está instalado: `sf --version`

### Problema: Autenticação falha
**Solução:**
1. Limpe credenciais: `sf org logout --all`
2. Tente autenticar novamente: `sf org login web`

### Problema: Deploy falha
**Solução:**
1. Verifique os logs: `sf project deploy report`
2. Valide o código: `sf project validate source`

---

## 🎓 Próximos Passos

1. ✅ Instalar Salesforce CLI
2. ✅ Instalar Salesforce Extension Pack
3. ✅ Criar conta Developer Edition
4. ✅ Autenticar no Salesforce
5. ✅ Criar primeiro projeto
6. ✅ Escrever primeira classe Apex
7. ✅ Fazer deploy e testar

---

**Dica:** Use o Trailhead para aprender Apex passo a passo! 🚀
