# 📖 Exemplo 1: Lista Simples de Alunos

## 🎯 Objetivo
Criar uma lista que mostra todos os alunos cadastrados.

---

## PASSO 1: Backend (Apex)

### Arquivo: `SimpleStudentList.cls`

```apex
/**
 * Controller simples para listar alunos
 * Este arquivo vai na pasta: force-app/main/default/classes/
 */
public class SimpleStudentList {
    
    /**
     * Método que busca alunos do banco de dados
     * @AuraEnabled = Permite que o frontend chame este método
     * cacheable = true = Pode guardar resultado (mais rápido)
     * static = Não precisa criar instância da classe
     */
    @AuraEnabled(cacheable=true)
    public static List<Student__c> buscarAlunos() {
        
        // SELECT = Buscar dados
        // FROM Student__c = Da tabela Student__c
        // ORDER BY Name = Ordenar por nome
        // LIMIT 50 = Máximo 50 registros
        return [
            SELECT Id, Name, Email__c, Belt__c 
            FROM Student__c 
            ORDER BY Name
            LIMIT 50
        ];
    }
}
```

**O que cada parte faz:**

| Código | O que faz |
|--------|-----------|
| `@AuraEnabled` | "Ei frontend, você pode me chamar!" |
| `cacheable=true` | "Guarde o resultado, não precisa buscar de novo" |
| `public static` | "Qualquer um pode usar, sem precisar criar objeto" |
| `List<Student__c>` | "Vou retornar uma lista de alunos" |
| `SELECT ... FROM` | "Buscar dados do banco" |

---

## PASSO 2: Frontend (LWC)

### Arquivo HTML: `simpleStudentList.html`

```html
<!-- 
    Template HTML - Estrutura visual do componente
    Este arquivo vai na pasta: force-app/main/default/lwc/simpleStudentList/
-->
<template>
    <!-- 
        lightning-card = Caixa bonita do Salesforce
        title = Título que aparece no topo
    -->
    <lightning-card title="Lista de Alunos">
        
        <!-- 
            Se "loading" for verdadeiro, mostra spinner (carregando)
            if:true = Mostra apenas se a condição for verdadeira
        -->
        <template if:true={loading}>
            <lightning-spinner alternative-text="Carregando alunos...">
            </lightning-spinner>
        </template>

        <!-- 
            Se "alunos" tiver dados, mostra a lista
            students.data = Dados que vieram do Apex
        -->
        <template if:true={students.data}>
            <!-- 
                Para cada aluno na lista, repete o código abaixo
                for:each = Loop (repetir)
                for:item = Nome da variável para cada item
            -->
            <template for:each={students.data} for:item="aluno">
                <!-- 
                    key = Identificador único (obrigatório no loop)
                    class = Classe CSS para estilizar
                -->
                <div key={aluno.Id} class="aluno-item">
                    <!-- 
                        {aluno.Name} = Mostra o nome do aluno
                        {} = Vinculação de dados (data binding)
                    -->
                    <p class="nome"><strong>{aluno.Name}</strong></p>
                    <p class="email">📧 {aluno.Email__c}</p>
                    <p class="faixa">🥋 Faixa: {aluno.Belt__c}</p>
                </div>
            </template>
        </template>

        <!-- Se não tem alunos, mostra mensagem -->
        <template if:true={semAlunos}>
            <p class="sem-dados">Nenhum aluno cadastrado ainda.</p>
        </template>

    </lightning-card>
</template>
```

**Explicação visual:**

```
┌─────────────────────────────────┐
│  Lista de Alunos                │ ← Título do card
├─────────────────────────────────┤
│                                 │
│  ┌───────────────────────────┐ │
│  │ João Silva                 │ │ ← aluno.Name
│  │ 📧 joao@email.com          │ │ ← aluno.Email__c
│  │ 🥋 Faixa: Branca           │ │ ← aluno.Belt__c
│  └───────────────────────────┘ │
│                                 │
│  ┌───────────────────────────┐ │
│  │ Maria Santos               │ │
│  │ 📧 maria@email.com         │ │
│  │ 🥋 Faixa: Amarela          │ │
│  └───────────────────────────┘ │
│                                 │
└─────────────────────────────────┘
```

---

### Arquivo JavaScript: `simpleStudentList.js`

```javascript
/**
 * JavaScript Controller - Lógica do componente
 * Este arquivo vai na pasta: force-app/main/default/lwc/simpleStudentList/
 */

// Importa o método do Apex que criamos
// @salesforce/apex = Caminho para métodos Apex
// SimpleStudentList.buscarAlunos = Nome da classe e método
import buscarAlunos from '@salesforce/apex/SimpleStudentList.buscarAlunos';

// Importa recursos do Lightning Web Components
import { LightningElement, wire } from 'lwc';

/**
 * Classe do componente
 * export default = Pode ser usado em outros lugares
 * extends LightningElement = Herda funcionalidades do LWC
 */
export default class SimpleStudentList extends LightningElement {
    
    // Variáveis do componente (estado)
    students;      // Guarda os alunos que vieram do Apex
    error;         // Guarda erros, se houver
    loading = true; // Indica se está carregando

    /**
     * @wire = Conecta automaticamente com método Apex
     * buscarAlunos = Método que será chamado
     * wiredStudents = Nome da função que recebe o resultado
     */
    @wire(buscarAlunos)
    wiredStudents({ error, data }) {
        // Quando terminar de buscar, para de mostrar loading
        this.loading = false;
        
        // Se veio dados (sucesso)
        if (data) {
            // Guarda os alunos na variável
            this.students = { data };
            // Limpa erros
            this.error = undefined;
        } 
        // Se deu erro
        else if (error) {
            // Guarda o erro
            this.error = error.body ? error.body.message : 'Erro desconhecido';
            // Limpa os alunos
            this.students = undefined;
        }
    }

    /**
     * Propriedade computada (calculada automaticamente)
     * get = Quando você acessa "semAlunos", calcula na hora
     */
    get semAlunos() {
        // Retorna true se:
        // - Não está carregando E
        // - Não tem alunos OU lista está vazia
        return !this.loading && 
               (!this.students || !this.students.data || this.students.data.length === 0);
    }
}
```

**Fluxo de execução:**

```
1. Componente carrega
   ↓
2. @wire detecta e chama buscarAlunos() automaticamente
   ↓
3. Apex executa query no banco
   ↓
4. Retorna lista de alunos
   ↓
5. wiredStudents() recebe os dados
   ↓
6. this.students = { data } guarda os alunos
   ↓
7. HTML detecta mudança e atualiza automaticamente
   ↓
8. Lista aparece na tela! ✅
```

---

### Arquivo CSS: `simpleStudentList.css`

```css
/**
 * Estilos CSS para o componente
 * Este arquivo vai na pasta: force-app/main/default/lwc/simpleStudentList/
 */

/* Estilo para cada item de aluno */
.aluno-item {
    padding: 1rem;                    /* Espaçamento interno */
    margin: 0.5rem 0;                /* Espaçamento externo */
    background-color: #f8f9fa;       /* Cor de fundo */
    border-left: 4px solid #0070d2; /* Borda esquerda azul */
    border-radius: 4px;               /* Cantos arredondados */
}

/* Quando passa mouse por cima */
.aluno-item:hover {
    background-color: #e8f4f8;      /* Muda cor de fundo */
    box-shadow: 0 2px 4px rgba(0,0,0,0.1); /* Sombra */
}

/* Estilo do nome */
.nome {
    font-size: 1.1rem;               /* Tamanho da fonte */
    color: #333;                      /* Cor do texto */
    margin-bottom: 0.5rem;            /* Espaço abaixo */
}

/* Estilo do email */
.email {
    color: #666;                      /* Cor cinza */
    font-size: 0.9rem;               /* Fonte menor */
    margin: 0.25rem 0;                /* Espaçamento */
}

/* Estilo da faixa */
.faixa {
    color: #0070d2;                   /* Cor azul */
    font-weight: bold;                /* Negrito */
    margin-top: 0.5rem;               /* Espaço acima */
}

/* Mensagem quando não tem dados */
.sem-dados {
    text-align: center;               /* Centraliza texto */
    padding: 2rem;                    /* Espaçamento */
    color: #999;                      /* Cor cinza claro */
    font-style: italic;               /* Itálico */
}
```

---

### Arquivo de Metadados: `simpleStudentList.js-meta.xml`

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- 
    Arquivo de configuração do componente
    Define onde o componente pode ser usado
-->
<LightningComponentBundle xmlns="http://soap.sforce.com/2006/04/metadata">
    <!-- Versão da API do Salesforce -->
    <apiVersion>60.0</apiVersion>
    
    <!-- isExposed = true = Componente pode ser usado -->
    <isExposed>true</isExposed>
    
    <!-- Onde o componente pode ser usado -->
    <targets>
        <!-- Páginas de aplicativo -->
        <target>lightning__AppPage</target>
        
        <!-- Páginas de registro -->
        <target>lightning__RecordPage</target>
        
        <!-- Página inicial -->
        <target>lightning__HomePage</target>
        
        <!-- Sites públicos (Experience Cloud) -->
        <target>lightningCommunity__Page</target>
        <target>lightningCommunity__Default</target>
    </targets>
</LightningComponentBundle>
```

---

## 🎯 Como Usar Este Componente

### 1. Deploy dos Arquivos

```bash
# Deploy da classe Apex
sf project deploy start --source-dir force-app/main/default/classes/SimpleStudentList.cls

# Deploy do componente LWC
sf project deploy start --source-dir force-app/main/default/lwc/simpleStudentList/
```

### 2. Adicionar a uma Página

1. No Salesforce, vá em **Setup → Lightning App Builder**
2. Crie uma nova página ou edite existente
3. Arraste o componente `simpleStudentList` para a página
4. Salve e ative

### 3. Ver Resultado

- A lista de alunos aparecerá automaticamente!
- Se não houver alunos, mostrará mensagem

---

## ✅ Checklist

- [ ] Classe Apex criada com `@AuraEnabled`
- [ ] Método retorna lista de alunos
- [ ] Componente LWC criado (HTML, JS, CSS, meta.xml)
- [ ] @wire conectado ao método Apex
- [ ] HTML mostra os dados
- [ ] CSS estiliza o componente
- [ ] Deploy realizado
- [ ] Componente adicionado à página
- [ ] Testado e funcionando!

---

## 🐛 Problemas Comuns

### "Erro: Método não encontrado"
**Solução:** Verifique se o nome do método no import está correto

### "Lista não aparece"
**Solução:** 
- Verifique se há alunos cadastrados
- Veja o console do navegador (F12) para erros
- Verifique se o método Apex está deployado

### "Erro de permissões"
**Solução:** Verifique se o usuário tem acesso ao objeto Student__c

---

**Pronto! Você criou sua primeira lista! 🎉**
