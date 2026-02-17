# 🌐 Exemplos de Desenvolvimento Web no Salesforce

Este diretório contém exemplos práticos de como criar sites e interfaces web usando Salesforce.

## 📁 Arquivos Incluídos

### Backend (Apex)
- **StudentWebController.cls** - Controller Apex com métodos `@AuraEnabled` para uso em componentes web
- **StudentWebController.cls-meta.xml** - Metadados da classe

### Frontend (Lightning Web Components)

#### Componente: Lista de Alunos
- **studentList.html** - Template HTML do componente
- **studentList.js** - Lógica JavaScript
- **studentList.css** - Estilos CSS
- **studentList.js-meta.xml** - Metadados e configuração

#### Componente: Formulário de Cadastro
- **StudentForm.html** - Template do formulário
- **StudentForm.js** - Lógica do formulário
- **StudentForm.js-meta.xml** - Metadados

## 🚀 Como Usar

### 1. Deploy do Backend (Apex)

```bash
# Deploy da classe Apex
sf project deploy start --source-dir exemplo-web/StudentWebController.cls
```

### 2. Deploy dos Componentes (LWC)

```bash
# Deploy dos componentes LWC
sf project deploy start --source-dir force-app/main/default/lwc/
```

### 3. Adicionar Componentes a uma Página

1. No Salesforce, vá em **Setup → Lightning App Builder**
2. Crie uma nova página ou edite existente
3. Arraste os componentes `studentList` e `StudentForm` para a página
4. Salve e ative a página

### 4. Usar em Site Público (Salesforce Sites)

1. **Setup → Sites → New Site**
2. Configure o site
3. Adicione os componentes LWC à página do site
4. Publique o site

## 📚 Conceitos Importantes

### @AuraEnabled
- Permite que métodos Apex sejam chamados do frontend
- `cacheable=true` - Para métodos de leitura (melhor performance)
- `cacheable=false` - Para métodos que modificam dados

### Wire Service
- Busca dados automaticamente do Apex
- Reativo - atualiza quando dados mudam
- Usado para leitura de dados

### Imperative Apex Calls
- Chamadas manuais ao Apex
- Usado para ações (salvar, deletar, etc.)
- Mais controle sobre quando executar

## 🔗 Recursos

- [Documentação LWC](https://developer.salesforce.com/docs/component-library)
- [Trailhead: LWC Basics](https://trailhead.salesforce.com/content/learn/modules/lightning-web-components-basics)
- [Salesforce Sites](https://help.salesforce.com/s/articleView?id=sf.sites_overview.htm)

## 💡 Próximos Passos

1. Customize os componentes conforme sua necessidade
2. Adicione validações no frontend
3. Crie mais componentes reutilizáveis
4. Publique um site público
5. Explore Experience Cloud para comunidades
