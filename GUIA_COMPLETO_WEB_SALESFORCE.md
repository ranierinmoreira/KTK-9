# 📚 Guia Completo: Criando Sites no Salesforce

## 🎯 Entendendo o Conceito

Pense no desenvolvimento web no Salesforce como uma **pizza**:

```
┌─────────────────────────────────────────┐
│         MASSAS (Frontend)                │
│  ┌─────────────┐  ┌─────────────┐      │
│  │     LWC      │  │ Visualforce │      │
│  │  (Moderno)   │  │  (Tradicional)│    │
│  └─────────────┘  └─────────────┘      │
│         │                 │              │
│         └────────┬────────┘             │
│                  │                      │
│         QUEIJO (API/Comunicação)        │
│                  │                      │
└──────────────────┼──────────────────────┘
                   │
┌──────────────────┼──────────────────────┐
│         REcheio (Backend)                │
│                  │                      │
│         ┌────────▼────────┐            │
│         │      APEX       │            │
│         │  (Lógica/Regras)│            │
│         └────────┬────────┘            │
│                  │                      │
│         ┌────────▼────────┐            │
│         │    BANCO DE     │             │
│         │     DADOS       │             │
│         └─────────────────┘            │
└─────────────────────────────────────────┘
```

- **Frontend (LWC/Visualforce)** = O que o usuário vê e interage
- **Apex** = A lógica por trás (validações, cálculos, regras de negócio)
- **Banco de Dados** = Onde os dados são armazenados

---

## 🔄 Fluxo Completo: Como Funciona na Prática

### Cenário: Usuário quer ver lista de alunos

```
1. USUÁRIO
   └─> Clica em "Ver Alunos" no site
       │
       ▼
2. FRONTEND (LWC)
   └─> Componente JavaScript detecta o clique
       │
       ▼
3. CHAMADA DE API
   └─> Frontend chama método Apex: getAllStudents()
       │
       ▼
4. BACKEND (APEX)
   └─> Método executa query no banco:
       SELECT Name, Email FROM Student__c
       │
       ▼
5. BANCO DE DADOS
   └─> Retorna lista de alunos
       │
       ▼
6. BACKEND (APEX)
   └─> Processa e retorna dados para frontend
       │
       ▼
7. FRONTEND (LWC)
   └─> Recebe dados e atualiza a tela
       │
       ▼
8. USUÁRIO
   └─> Vê a lista de alunos na tela! ✅
```

---

## 📝 Exemplo 1: Sistema Simples de Lista

Vamos criar um exemplo MUITO simples passo a passo:

### PASSO 1: Criar o Backend (Apex)

**O que faz:** Busca alunos do banco de dados

```apex
// Arquivo: StudentListController.cls
public class StudentListController {
    
    // Este método será chamado pelo frontend
    @AuraEnabled(cacheable=true)
    public static List<Student__c> getStudents() {
        // Query simples no banco
        return [
            SELECT Id, Name, Email__c, Belt__c 
            FROM Student__c 
            ORDER BY Name
        ];
    }
}
```

**Explicação linha por linha:**

1. `public class` = Classe pública (pode ser usada de qualquer lugar)
2. `@AuraEnabled` = Permite que o frontend chame este método
3. `cacheable=true` = Pode guardar resultado em cache (mais rápido)
4. `static` = Método que não precisa de instância da classe
5. `List<Student__c>` = Retorna uma lista de alunos
6. `SELECT ... FROM Student__c` = Query SQL do Salesforce (SOQL)

---

### PASSO 2: Criar o Frontend (LWC)

**O que faz:** Mostra os alunos na tela

#### Arquivo HTML (studentList.html)

```html
<!-- Template HTML - Estrutura visual -->
<template>
    <!-- Card (caixa) que contém a lista -->
    <lightning-card title="Alunos de Taekwondo">
        
        <!-- Se está carregando, mostra spinner -->
        <template if:true={loading}>
            <lightning-spinner></lightning-spinner>
        </template>

        <!-- Se tem dados, mostra a lista -->
        <template if:true={students.data}>
            <ul class="slds-list">
                <!-- Para cada aluno na lista -->
                <template for:each={students.data} for:item="student">
                    <li key={student.Id} class="slds-item">
                        <p><strong>{student.Name}</strong></p>
                        <p>Email: {student.Email__c}</p>
                        <p>Faixa: {student.Belt__c}</p>
                    </li>
                </template>
            </ul>
        </template>

        <!-- Se não tem alunos -->
        <template if:true={hasNoData}>
            <p>Nenhum aluno cadastrado ainda.</p>
        </template>

    </lightning-card>
</template>
```

**Explicação:**

- `<template>` = Estrutura base do componente LWC
- `{student.Name}` = Mostra o nome do aluno (vinculação de dados)
- `for:each` = Loop que repete para cada aluno
- `if:true` = Mostra apenas se a condição for verdadeira

---

#### Arquivo JavaScript (studentList.js)

```javascript
// Importa o método do Apex
import getAllStudents from '@salesforce/apex/StudentListController.getStudents';
import { LightningElement, wire } from 'lwc';

export default class StudentList extends LightningElement {
    
    // Variáveis reativas (mudam automaticamente)
    students;
    error;
    loading = true;

    // Wire service - busca dados automaticamente do Apex
    @wire(getAllStudents)
    wiredStudents({ error, data }) {
        this.loading = false;
        
        if (data) {
            // Se deu certo, guarda os dados
            this.students = { data };
            this.error = undefined;
        } else if (error) {
            // Se deu erro, guarda o erro
            this.error = error;
            this.students = undefined;
        }
    }

    // Propriedade computada (calculada automaticamente)
    get hasNoData() {
        return !this.loading && 
               (!this.students || this.students.data.length === 0);
    }
}
```

**Explicação linha por linha:**

1. `import getAllStudents` = Importa o método Apex que criamos
2. `@wire(getAllStudents)` = Conecta automaticamente com o Apex
3. `wiredStudents({ error, data })` = Recebe resultado (sucesso ou erro)
4. `this.students = { data }` = Guarda os alunos na variável
5. `get hasNoData()` = Calcula se não tem dados

---

### PASSO 3: Como Funciona Junto

```
┌─────────────────────────────────────────┐
│  1. Componente LWC carrega              │
│     ↓                                    │
│  2. @wire chama automaticamente         │
│     StudentListController.getStudents() │
│     ↓                                    │
│  3. Apex executa query no banco         │
│     ↓                                    │
│  4. Retorna lista de alunos             │
│     ↓                                    │
│  5. LWC recebe dados                    │
│     ↓                                    │
│  6. HTML atualiza automaticamente       │
│     Mostra lista na tela! ✅            │
└─────────────────────────────────────────┘
```

---

## 📝 Exemplo 2: Formulário de Cadastro

Agora vamos criar um formulário que SALVA dados:

### PASSO 1: Backend (Apex) - Método para Salvar

```apex
public class StudentFormController {
    
    // Método para salvar aluno
    @AuraEnabled
    public static String saveStudent(String nome, String email, String faixa) {
        try {
            // Validações
            if (String.isBlank(nome)) {
                return 'Erro: Nome é obrigatório';
            }
            
            if (String.isBlank(email)) {
                return 'Erro: Email é obrigatório';
            }
            
            // Criar novo aluno
            Student__c aluno = new Student__c(
                Name = nome,
                Email__c = email,
                Belt__c = faixa
            );
            
            // Salvar no banco
            insert aluno;
            
            // Retornar sucesso
            return 'Sucesso! Aluno cadastrado com ID: ' + aluno.Id;
            
        } catch (Exception e) {
            // Se der erro, retornar mensagem
            return 'Erro: ' + e.getMessage();
        }
    }
}
```

**Diferenças importantes:**

- `@AuraEnabled` sem `cacheable` = Método que MODIFICA dados
- `insert aluno` = Salva no banco de dados
- `try/catch` = Trata erros

---

### PASSO 2: Frontend (LWC) - Formulário

#### HTML (studentForm.html)

```html
<template>
    <lightning-card title="Cadastrar Aluno">
        
        <!-- Campo Nome -->
        <lightning-input 
            label="Nome Completo"
            value={nome}
            onchange={handleNomeChange}
            required>
        </lightning-input>

        <!-- Campo Email -->
        <lightning-input 
            label="Email"
            type="email"
            value={email}
            onchange={handleEmailChange}
            required>
        </lightning-input>

        <!-- Campo Faixa -->
        <lightning-input 
            label="Faixa"
            value={faixa}
            onchange={handleFaixaChange}>
        </lightning-input>

        <!-- Botão Salvar -->
        <lightning-button 
            label="Salvar"
            onclick={handleSave}
            variant="brand"
            class="slds-m-top_medium">
        </lightning-button>

        <!-- Mensagem de resultado -->
        <template if:true={mensagem}>
            <div class={mensagemClasse}>
                {mensagem}
            </div>
        </template>

    </lightning-card>
</template>
```

---

#### JavaScript (studentForm.js)

```javascript
// Importa o método Apex
import saveStudent from '@salesforce/apex/StudentFormController.saveStudent';
import { LightningElement } from 'lwc';

export default class StudentForm extends LightningElement {
    
    // Variáveis para guardar valores dos campos
    nome = '';
    email = '';
    faixa = 'Branca';
    mensagem = '';
    mensagemClasse = '';

    // Quando usuário digita no campo Nome
    handleNomeChange(event) {
        this.nome = event.target.value;
    }

    // Quando usuário digita no campo Email
    handleEmailChange(event) {
        this.email = event.target.value;
    }

    // Quando usuário digita no campo Faixa
    handleFaixaChange(event) {
        this.faixa = event.target.value;
    }

    // Quando usuário clica em Salvar
    async handleSave() {
        // Limpa mensagem anterior
        this.mensagem = '';
        
        // Validação no frontend
        if (!this.nome || !this.email) {
            this.mensagem = 'Por favor, preencha todos os campos obrigatórios';
            this.mensagemClasse = 'slds-text-color_error';
            return;
        }

        try {
            // Chama o método Apex (chamada imperativa)
            const resultado = await saveStudent({
                nome: this.nome,
                email: this.email,
                faixa: this.faixa
            });

            // Mostra mensagem de sucesso
            this.mensagem = resultado;
            this.mensagemClasse = 'slds-text-color_success';
            
            // Limpa os campos
            this.nome = '';
            this.email = '';
            this.faixa = 'Branca';
            
        } catch (error) {
            // Mostra mensagem de erro
            this.mensagem = 'Erro: ' + error.body.message;
            this.mensagemClasse = 'slds-text-color_error';
        }
    }
}
```

**Explicação importante:**

- `async handleSave()` = Função assíncrona (aguarda resposta)
- `await saveStudent()` = Chama Apex e espera resposta
- `{ nome: this.nome }` = Passa parâmetros para o Apex

---

### Fluxo Completo do Formulário

```
1. USUÁRIO
   └─> Digita dados no formulário
       │
       ▼
2. FRONTEND (LWC)
   └─> Guarda valores nas variáveis (nome, email, faixa)
       │
       ▼
3. USUÁRIO
   └─> Clica em "Salvar"
       │
       ▼
4. FRONTEND (LWC)
   └─> Valida campos (frontend)
       │
       ▼
5. CHAMADA DE API
   └─> Chama saveStudent() no Apex
       Passa: nome, email, faixa
       │
       ▼
6. BACKEND (APEX)
   └─> Valida novamente (backend)
       Cria objeto Student__c
       Salva no banco (insert)
       │
       ▼
7. BANCO DE DADOS
   └─> Salva o registro
       Retorna ID do aluno criado
       │
       ▼
8. BACKEND (APEX)
   └─> Retorna mensagem de sucesso
       │
       ▼
9. FRONTEND (LWC)
   └─> Recebe mensagem
       Mostra "Sucesso!" na tela
       Limpa formulário
       │
       ▼
10. USUÁRIO
    └─> Vê mensagem de sucesso! ✅
```

---

## 🎨 Exemplo 3: Componente Completo com Estilos

Vamos criar um componente mais bonito:

### CSS (studentCard.css)

```css
/* Estilos personalizados */
.card-container {
    padding: 1rem;
    margin: 0.5rem;
    border-radius: 8px;
    box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    transition: transform 0.2s;
}

.card-container:hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 8px rgba(0,0,0,0.2);
}

.student-name {
    font-size: 1.2rem;
    font-weight: bold;
    color: #333;
    margin-bottom: 0.5rem;
}

.student-info {
    color: #666;
    font-size: 0.9rem;
    margin: 0.25rem 0;
}

.belt-badge {
    display: inline-block;
    padding: 0.25rem 0.75rem;
    border-radius: 12px;
    font-size: 0.85rem;
    font-weight: bold;
    margin-top: 0.5rem;
}

.belt-branca {
    background-color: #ffffff;
    color: #333;
    border: 1px solid #ddd;
}

.belt-amarela {
    background-color: #ffeb3b;
    color: #333;
}

.belt-verde {
    background-color: #4caf50;
    color: white;
}

.belt-azul {
    background-color: #2196f3;
    color: white;
}

.belt-vermelha {
    background-color: #f44336;
    color: white;
}

.belt-preta {
    background-color: #212121;
    color: white;
}
```

---

## 🔄 Comparação: @wire vs Chamada Imperativa

### @wire (Automático) - Para LEITURA

```javascript
// Busca dados automaticamente quando componente carrega
@wire(getAllStudents)
students;

// Vantagens:
// ✅ Automático
// ✅ Reativo (atualiza sozinho)
// ✅ Mais simples

// Desvantagens:
// ❌ Só para leitura
// ❌ Menos controle
```

### Chamada Imperativa (Manual) - Para ESCRITA

```javascript
// Você controla quando chamar
async handleSave() {
    const resultado = await saveStudent({...});
}

// Vantagens:
// ✅ Controle total
// ✅ Pode fazer ações (salvar, deletar)
// ✅ Melhor para formulários

// Desvantagens:
// ❌ Precisa chamar manualmente
// ❌ Mais código
```

---

## 📊 Tabela de Comparação

| Situação | Usar @wire | Usar Imperativa |
|----------|------------|-----------------|
| Listar dados | ✅ Sim | ❌ Não |
| Buscar um registro | ✅ Sim | ⚠️ Pode |
| Salvar dados | ❌ Não | ✅ Sim |
| Deletar dados | ❌ Não | ✅ Sim |
| Atualizar dados | ❌ Não | ✅ Sim |
| Busca com filtros dinâmicos | ⚠️ Pode | ✅ Melhor |

---

## 🎯 Resumo dos Conceitos

### 1. Apex (Backend)
- ✅ Processa lógica de negócio
- ✅ Acessa banco de dados
- ✅ Valida dados
- ✅ Executa regras complexas

### 2. LWC (Frontend)
- ✅ Mostra interface visual
- ✅ Captura interações do usuário
- ✅ Validação básica
- ✅ Chama métodos Apex

### 3. Comunicação
- ✅ `@wire` = Leitura automática
- ✅ `await método()` = Escrita manual
- ✅ `@AuraEnabled` = Expõe métodos Apex

---

## 🚀 Próximos Passos

1. **Pratique criando componentes simples**
2. **Entenda a diferença entre @wire e chamadas imperativas**
3. **Aprenda sobre validações (frontend e backend)**
4. **Explore componentes Lightning prontos**
5. **Crie seu primeiro site público**

---

## 💡 Dicas Importantes

1. **Sempre valide no backend** - Frontend pode ser burlado
2. **Use @wire para leitura** - Mais eficiente
3. **Use chamadas imperativas para escrita** - Mais controle
4. **Trate erros sempre** - Use try/catch
5. **Teste seus componentes** - Crie testes unitários

---

**Agora você entende como criar sites no Salesforce! 🎉**
