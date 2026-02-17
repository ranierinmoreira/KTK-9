# 🌐 Desenvolvimento Web no Salesforce

## ❓ Apex pode criar sites?

**Resposta curta:** Não diretamente, mas sim através de outras tecnologias!

### 🔍 Entendendo o Ecossistema

**Apex** é uma linguagem **backend** (server-side), como PHP ou Java. Ela roda no servidor do Salesforce e não cria interfaces visuais diretamente.

**MAS** o Salesforce oferece várias formas de criar sites e interfaces web que **usam Apex** como backend!

---

## 🎨 Tecnologias para Criar Sites no Salesforce

### 1. **Lightning Web Components (LWC)** ⭐ RECOMENDADO

**O que é:** Framework moderno baseado em **Web Standards** (HTML, CSS, JavaScript ES6+)

**Características:**
- ✅ Componentes web modernos e reutilizáveis
- ✅ Performance excelente
- ✅ Baseado em padrões web (não proprietário)
- ✅ Funciona dentro e fora do Salesforce
- ✅ Usa Apex como backend via chamadas de API

**Exemplo de estrutura:**
```
meu-componente/
├── meuComponente.html      # Template HTML
├── meuComponente.js       # Lógica JavaScript
├── meuComponente.css      # Estilos
└── meuComponente.js-meta.xml  # Metadados
```

**Quando usar:**
- Sites modernos e interativos
- Aplicações Salesforce (dentro da plataforma)
- Componentes reutilizáveis
- Experiências de usuário modernas

---

### 2. **Visualforce** (Legado, mas ainda usado)

**O que é:** Framework mais antigo, similar a ASP.NET ou JSP

**Características:**
- ✅ Páginas completas (não apenas componentes)
- ✅ Usa Apex como controller
- ✅ HTML + Apex tags
- ⚠️ Mais antigo, mas ainda funcional

**Exemplo:**
```html
<apex:page controller="MeuController">
    <h1>Bem-vindo, {!usuario.Nome}!</h1>
    <apex:dataTable value="{!alunos}" var="aluno">
        <apex:column value="{!aluno.Nome}"/>
        <apex:column value="{!aluno.Email}"/>
    </apex:dataTable>
</apex:page>
```

**Quando usar:**
- Páginas completas e estáticas
- Relatórios customizados
- Integrações com sistemas legados

---

### 3. **Salesforce Sites / Experience Cloud**

**O que é:** Plataforma para criar sites públicos ou comunidades

**Características:**
- ✅ Sites públicos (sem login obrigatório)
- ✅ Comunidades para clientes/parceiros
- ✅ Pode usar Visualforce ou LWC
- ✅ Customização completa

**Quando usar:**
- Sites públicos
- Portais de clientes
- Comunidades de parceiros
- Sites de autoatendimento

---

## 🏗️ Arquitetura: Como Funciona?

```
┌─────────────────────────────────────────┐
│         FRONTEND (Interface)            │
│                                         │
│  ┌─────────────┐  ┌─────────────┐     │
│  │     LWC      │  │ Visualforce │     │
│  │  (Moderno)   │  │  (Legado)   │     │
│  └──────┬───────┘  └──────┬───────┘     │
│         │                 │             │
│         └────────┬────────┘             │
│                  │                      │
│         Chamadas de API                │
│         (REST/SOAP)                    │
└──────────────────┼──────────────────────┘
                   │
┌──────────────────┼──────────────────────┐
│         BACKEND (Lógica)                │
│                  │                      │
│         ┌────────▼────────┐            │
│         │   APEX CLASSES   │            │
│         │   (Controllers)  │            │
│         └────────┬─────────┘            │
│                  │                      │
│         ┌────────▼────────┐            │
│         │   DATABASE      │             │
│         │   (Salesforce)  │             │
│         └─────────────────┘            │
└─────────────────────────────────────────┘
```

---

## 💻 Exemplo Prático: Site de Alunos de Taekwondo

### Backend (Apex) - Controller

```apex
public class StudentController {
    
    // Método chamado pelo frontend (LWC ou Visualforce)
    @AuraEnabled(cacheable=true)
    public static List<Student__c> getAllStudents() {
        return [
            SELECT Id, Name, Email__c, Phone__c, Belt__c
            FROM Student__c
            ORDER BY Name
            LIMIT 100
        ];
    }
    
    // Método para salvar (chamado do frontend)
    @AuraEnabled
    public static Student__c saveStudent(Student__c student) {
        upsert student;
        return student;
    }
}
```

### Frontend (LWC) - Componente Web

**HTML:**
```html
<!-- studentList.html -->
<template>
    <lightning-card title="Lista de Alunos">
        <template if:true={students.data}>
            <template for:each={students.data} for:item="student">
                <div key={student.Id} class="slds-p-around_small">
                    <p><strong>{student.Name}</strong></p>
                    <p>Email: {student.Email__c}</p>
                    <p>Faixa: {student.Belt__c}</p>
                </div>
            </template>
        </template>
    </lightning-card>
</template>
```

**JavaScript:**
```javascript
// studentList.js
import { LightningElement, wire } from 'lwc';
import getAllStudents from '@salesforce/apex/StudentController.getAllStudents';

export default class StudentList extends LightningElement {
    @wire(getAllStudents)
    students;
}
```

**CSS:**
```css
/* studentList.css */
.slds-p-around_small {
    border-bottom: 1px solid #ddd;
}
```

---

## 🌍 Criar Site Público (Salesforce Sites)

### Passo a Passo:

1. **Criar Visualforce Page ou LWC**
   - Desenvolva sua página/componente

2. **Habilitar Salesforce Sites**
   - Setup → Sites → New Site
   - Configure domínio e permissões

3. **Publicar**
   - Ative o site
   - Configure acesso público (se necessário)

4. **Acessar**
   - Seu site terá uma URL como: `https://seu-org.force.com/site`

---

## 🆚 Comparação: LWC vs Visualforce

| Característica | Lightning Web Components | Visualforce |
|---------------|-------------------------|-------------|
| **Modernidade** | ⭐⭐⭐⭐⭐ Muito moderno | ⭐⭐ Mais antigo |
| **Performance** | ⭐⭐⭐⭐⭐ Excelente | ⭐⭐⭐ Boa |
| **Padrões Web** | ✅ Sim (Web Standards) | ❌ Não (proprietário) |
| **Curva de Aprendizado** | ⭐⭐⭐ Média | ⭐⭐⭐⭐ Fácil |
| **Reutilização** | ⭐⭐⭐⭐⭐ Muito reutilizável | ⭐⭐⭐ Limitada |
| **Mobile** | ⭐⭐⭐⭐⭐ Excelente | ⭐⭐⭐ Boa |
| **Recomendação** | ✅ Use para novos projetos | ⚠️ Use apenas se necessário |

---

## 🎯 Quando Usar Cada Tecnologia?

### Use **LWC** quando:
- ✅ Criando novos projetos
- ✅ Precisa de performance
- ✅ Quer componentes reutilizáveis
- ✅ Desenvolvimento moderno
- ✅ Sites responsivos

### Use **Visualforce** quando:
- ⚠️ Mantendo código legado
- ⚠️ Precisa de páginas completas simples
- ⚠️ Integração com sistemas antigos

### Use **Apex** para:
- ✅ Lógica de negócio
- ✅ Processamento de dados
- ✅ Integrações com APIs externas
- ✅ Validações complexas
- ✅ Triggers e automações

---

## 📚 Stack Completo para Desenvolvimento Web no Salesforce

```
Frontend:
├── HTML5
├── CSS3
├── JavaScript (ES6+)
├── Lightning Web Components (LWC)
└── Visualforce (legado)

Backend:
├── Apex (lógica de negócio)
├── SOQL (queries no banco)
└── Salesforce APIs (REST/SOAP)

Infraestrutura:
├── Salesforce Platform (cloud)
├── Salesforce Sites (sites públicos)
└── Experience Cloud (comunidades)
```

---

## 🚀 Exemplo Completo: Site de Cadastro

### 1. Apex Controller (Backend)

```apex
public class StudentWebController {
    
    @AuraEnabled(cacheable=true)
    public static List<Student__c> getStudents() {
        return [SELECT Id, Name, Email__c, Belt__c FROM Student__c];
    }
    
    @AuraEnabled
    public static String saveStudent(String name, String email, String belt) {
        try {
            Student__c student = new Student__c(
                Name = name,
                Email__c = email,
                Belt__c = belt
            );
            insert student;
            return 'Sucesso! Aluno cadastrado.';
        } catch (Exception e) {
            return 'Erro: ' + e.getMessage();
        }
    }
}
```

### 2. LWC Component (Frontend)

```html
<!-- studentForm.html -->
<template>
    <lightning-card title="Cadastro de Aluno">
        <lightning-input 
            label="Nome" 
            value={name}
            onchange={handleNameChange}>
        </lightning-input>
        
        <lightning-input 
            label="Email" 
            type="email"
            value={email}
            onchange={handleEmailChange}>
        </lightning-input>
        
        <lightning-button 
            label="Salvar" 
            onclick={handleSave}
            variant="brand">
        </lightning-button>
        
        <template if:true={message}>
            <p>{message}</p>
        </template>
    </lightning-card>
</template>
```

```javascript
// studentForm.js
import { LightningElement } from 'lwc';
import saveStudent from '@salesforce/apex/StudentWebController.saveStudent';

export default class StudentForm extends LightningElement {
    name = '';
    email = '';
    belt = 'Branca';
    message = '';

    handleNameChange(event) {
        this.name = event.target.value;
    }

    handleEmailChange(event) {
        this.email = event.target.value;
    }

    async handleSave() {
        try {
            const result = await saveStudent({
                name: this.name,
                email: this.email,
                belt: this.belt
            });
            this.message = result;
        } catch (error) {
            this.message = 'Erro ao salvar: ' + error.body.message;
        }
    }
}
```

---

## ✅ Resumo

1. **Apex sozinho não cria sites** - é backend
2. **LWC + Apex** = Site moderno e poderoso ⭐
3. **Visualforce + Apex** = Site tradicional (legado)
4. **Salesforce Sites** = Plataforma para sites públicos
5. **Apex fornece a lógica**, LWC/Visualforce criam a interface

---

## 🎓 Próximos Passos

1. Aprenda **LWC** (recomendado):
   - Trailhead: "Lightning Web Components Basics"
   - Documentação: https://developer.salesforce.com/docs/component-library

2. Pratique **Apex** como backend:
   - Crie controllers
   - Use `@AuraEnabled` para expor métodos

3. Explore **Salesforce Sites**:
   - Crie um site público
   - Configure domínio customizado

---

**Conclusão:** Sim, você pode criar sites no Salesforce! Use **LWC** (frontend) + **Apex** (backend) para criar sites modernos e poderosos! 🚀
