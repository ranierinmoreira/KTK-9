# 📝 Exemplo 2: Formulário Simples de Cadastro

## 🎯 Objetivo
Criar um formulário onde o usuário pode cadastrar um novo aluno.

---

## PASSO 1: Backend (Apex) - Método para Salvar

### Arquivo: `SimpleStudentForm.cls`

```apex
/**
 * Controller para salvar alunos
 * Este arquivo vai na pasta: force-app/main/default/classes/
 */
public class SimpleStudentForm {
    
    /**
     * Método para salvar um novo aluno
     * @AuraEnabled = Permite chamada do frontend
     * cacheable = NÃO (porque vamos MODIFICAR dados)
     */
    @AuraEnabled
    public static String salvarAluno(String nome, String email, String faixa) {
        
        // try = Tenta executar o código
        // catch = Se der erro, executa o catch
        try {
            
            // ============================================
            // VALIDAÇÕES (Verificar se dados estão corretos)
            // ============================================
            
            // Se nome está vazio ou null
            if (String.isBlank(nome)) {
                return 'Erro: Nome é obrigatório!';
            }
            
            // Se nome tem menos de 3 caracteres
            if (nome.length() < 3) {
                return 'Erro: Nome deve ter pelo menos 3 caracteres!';
            }
            
            // Se email está vazio
            if (String.isBlank(email)) {
                return 'Erro: Email é obrigatório!';
            }
            
            // Se email não tem @ (validação simples)
            if (!email.contains('@')) {
                return 'Erro: Email inválido!';
            }
            
            // Se faixa está vazia, usa "Branca" como padrão
            if (String.isBlank(faixa)) {
                faixa = 'Branca';
            }
            
            // ============================================
            // CRIAR O OBJETO (Preparar os dados)
            // ============================================
            
            // new Student__c() = Cria um novo aluno
            // Mas ainda NÃO salvou no banco!
            Student__c novoAluno = new Student__c(
                Name = nome,           // Nome do aluno
                Email__c = email,      // Email do aluno
                Belt__c = faixa        // Faixa do aluno
            );
            
            // ============================================
            // SALVAR NO BANCO DE DADOS
            // ============================================
            
            // insert = Comando para salvar no banco
            // Depois disso, o aluno tem um ID único
            insert novoAluno;
            
            // ============================================
            // RETORNAR SUCESSO
            // ============================================
            
            // Retorna mensagem de sucesso com o ID
            return 'Sucesso! Aluno cadastrado. ID: ' + novoAluno.Id;
            
        } 
        // Se der qualquer erro, cai aqui
        catch (Exception e) {
            // Retorna mensagem de erro
            return 'Erro ao salvar: ' + e.getMessage();
        }
    }
}
```

**Explicação passo a passo:**

```
1. Usuário preenche formulário
   ↓
2. Frontend chama salvarAluno(nome, email, faixa)
   ↓
3. Apex recebe os parâmetros
   ↓
4. Valida os dados (nome não vazio, email válido, etc.)
   ↓
5. Se validação OK:
   ↓
6. Cria objeto Student__c com os dados
   ↓
7. Salva no banco (insert)
   ↓
8. Retorna "Sucesso!"
   ↓
9. Frontend mostra mensagem na tela
```

---

## PASSO 2: Frontend (LWC) - Formulário

### Arquivo HTML: `simpleStudentForm.html`

```html
<!-- 
    Formulário de cadastro
    Este arquivo vai na pasta: force-app/main/default/lwc/simpleStudentForm/
-->
<template>
    <!-- Card que contém o formulário -->
    <lightning-card title="Cadastrar Novo Aluno">
        
        <!-- 
            Campo de texto para Nome
            label = Texto que aparece acima do campo
            value = Valor atual do campo (vinculado ao JavaScript)
            onchange = Função que executa quando usuário digita
            required = Campo obrigatório (mostra *)
        -->
        <lightning-input 
            label="Nome Completo"
            value={nome}
            onchange={handleNomeChange}
            required
            class="slds-m-bottom_small">
        </lightning-input>

        <!-- Campo de Email -->
        <lightning-input 
            label="Email"
            type="email"
            value={email}
            onchange={handleEmailChange}
            required
            class="slds-m-bottom_small">
        </lightning-input>

        <!-- Campo de Faixa -->
        <lightning-input 
            label="Faixa"
            value={faixa}
            onchange={handleFaixaChange}
            placeholder="Ex: Branca, Amarela, Verde..."
            class="slds-m-bottom_small">
        </lightning-input>

        <!-- 
            Botão Salvar
            onclick = Função que executa quando clica
            variant = Estilo do botão (brand = azul, destaque)
        -->
        <lightning-button 
            label="Salvar Aluno"
            onclick={handleSalvar}
            variant="brand"
            class="slds-m-top_medium">
        </lightning-button>

        <!-- 
            Botão Limpar
            variant = neutral = Botão secundário
        -->
        <lightning-button 
            label="Limpar"
            onclick={handleLimpar}
            variant="neutral"
            class="slds-m-top_medium slds-m-left_small">
        </lightning-button>

        <!-- 
            Mensagem de resultado
            if:true = Mostra apenas se "mensagem" tiver valor
        -->
        <template if:true={mensagem}>
            <div class={classeMensagem}>
                {mensagem}
            </div>
        </template>

    </lightning-card>
</template>
```

**Visual do formulário:**

```
┌─────────────────────────────────┐
│  Cadastrar Novo Aluno           │
├─────────────────────────────────┤
│                                 │
│  Nome Completo *                │
│  ┌───────────────────────────┐ │
│  │                           │ │
│  └───────────────────────────┘ │
│                                 │
│  Email *                        │
│  ┌───────────────────────────┐ │
│  │                           │ │
│  └───────────────────────────┘ │
│                                 │
│  Faixa                          │
│  ┌───────────────────────────┐ │
│  │                           │ │
│  └───────────────────────────┘ │
│                                 │
│  [ Salvar Aluno ]  [ Limpar ]   │
│                                 │
│  ✅ Sucesso! Aluno cadastrado.  │
│                                 │
└─────────────────────────────────┘
```

---

### Arquivo JavaScript: `simpleStudentForm.js`

```javascript
/**
 * JavaScript Controller do formulário
 * Este arquivo vai na pasta: force-app/main/default/lwc/simpleStudentForm/
 */

// Importa o método Apex que criamos
import salvarAluno from '@salesforce/apex/SimpleStudentForm.salvarAluno';
import { LightningElement } from 'lwc';

export default class SimpleStudentForm extends LightningElement {
    
    // ============================================
    // VARIÁVEIS (Estado do componente)
    // ============================================
    
    nome = '';        // Valor do campo Nome
    email = '';       // Valor do campo Email
    faixa = 'Branca'; // Valor do campo Faixa (padrão)
    mensagem = '';    // Mensagem de sucesso/erro
    classeMensagem = ''; // Classe CSS para estilizar mensagem

    // ============================================
    // HANDLERS (Funções que respondem a eventos)
    // ============================================

    /**
     * Quando usuário digita no campo Nome
     * event = Objeto com informações do evento
     * event.target.value = Valor que o usuário digitou
     */
    handleNomeChange(event) {
        // Guarda o valor digitado na variável "nome"
        this.nome = event.target.value;
        // Limpa mensagem anterior (se houver)
        this.mensagem = '';
    }

    /**
     * Quando usuário digita no campo Email
     */
    handleEmailChange(event) {
        this.email = event.target.value;
        this.mensagem = '';
    }

    /**
     * Quando usuário digita no campo Faixa
     */
    handleFaixaChange(event) {
        this.faixa = event.target.value;
        this.mensagem = '';
    }

    /**
     * Quando usuário clica em "Limpar"
     */
    handleLimpar() {
        // Limpa todos os campos
        this.nome = '';
        this.email = '';
        this.faixa = 'Branca';
        this.mensagem = '';
    }

    /**
     * Quando usuário clica em "Salvar"
     * async = Função assíncrona (pode esperar)
     */
    async handleSalvar() {
        
        // ============================================
        // VALIDAÇÃO NO FRONTEND (Antes de enviar)
        // ============================================
        
        // Se nome está vazio
        if (!this.nome || this.nome.trim() === '') {
            this.mensagem = 'Por favor, preencha o nome!';
            this.classeMensagem = 'slds-text-color_error';
            return; // Para aqui, não continua
        }
        
        // Se email está vazio
        if (!this.email || this.email.trim() === '') {
            this.mensagem = 'Por favor, preencha o email!';
            this.classeMensagem = 'slds-text-color_error';
            return;
        }
        
        // Se email não tem @
        if (!this.email.includes('@')) {
            this.mensagem = 'Email inválido! Deve conter @';
            this.classeMensagem = 'slds-text-color_error';
            return;
        }
        
        // ============================================
        // CHAMAR O MÉTODO APEX (Salvar no banco)
        // ============================================
        
        try {
            // Mostra mensagem de carregamento
            this.mensagem = 'Salvando...';
            this.classeMensagem = 'slds-text-color_default';
            
            // await = Espera a resposta do Apex
            // salvarAluno = Método que criamos no Apex
            // { nome: ..., email: ..., faixa: ... } = Parâmetros
            const resultado = await salvarAluno({
                nome: this.nome,
                email: this.email,
                faixa: this.faixa
            });
            
            // Se chegou aqui, deu certo!
            this.mensagem = resultado; // Mostra mensagem de sucesso
            this.classeMensagem = 'slds-text-color_success';
            
            // Limpa os campos após salvar
            this.nome = '';
            this.email = '';
            this.faixa = 'Branca';
            
        } catch (error) {
            // Se deu erro, mostra mensagem de erro
            this.mensagem = 'Erro: ' + (error.body ? error.body.message : error.message);
            this.classeMensagem = 'slds-text-color_error';
        }
    }
}
```

**Fluxo completo:**

```
1. Usuário digita "João Silva" no campo Nome
   ↓
2. handleNomeChange() executa
   ↓
3. this.nome = "João Silva"
   ↓
4. Usuário digita "joao@email.com" no campo Email
   ↓
5. handleEmailChange() executa
   ↓
6. this.email = "joao@email.com"
   ↓
7. Usuário clica em "Salvar"
   ↓
8. handleSalvar() executa
   ↓
9. Valida campos (nome não vazio, email válido)
   ↓
10. Se OK, chama salvarAluno({ nome: "João Silva", ... })
    ↓
11. Apex recebe, valida novamente, salva no banco
    ↓
12. Retorna "Sucesso! Aluno cadastrado. ID: 001..."
    ↓
13. Frontend recebe resultado
    ↓
14. this.mensagem = "Sucesso!..."
    ↓
15. HTML mostra mensagem na tela
    ↓
16. Campos são limpos
    ↓
17. Usuário vê "Sucesso!" ✅
```

---

### Arquivo CSS: `simpleStudentForm.css`

```css
/**
 * Estilos do formulário
 * Este arquivo vai na pasta: force-app/main/default/lwc/simpleStudentForm/
 */

/* Mensagem de sucesso (verde) */
.slds-text-color_success {
    color: #04844b;
    background-color: #d4edda;
    padding: 0.75rem;
    border-radius: 4px;
    margin-top: 1rem;
    border-left: 4px solid #04844b;
}

/* Mensagem de erro (vermelho) */
.slds-text-color_error {
    color: #c23934;
    background-color: #f8d7da;
    padding: 0.75rem;
    border-radius: 4px;
    margin-top: 1rem;
    border-left: 4px solid #c23934;
}

/* Mensagem padrão (azul) */
.slds-text-color_default {
    color: #0070d2;
    background-color: #e8f4f8;
    padding: 0.75rem;
    border-radius: 4px;
    margin-top: 1rem;
}
```

---

### Arquivo de Metadados: `simpleStudentForm.js-meta.xml`

```xml
<?xml version="1.0" encoding="UTF-8"?>
<LightningComponentBundle xmlns="http://soap.sforce.com/2006/04/metadata">
    <apiVersion>60.0</apiVersion>
    <isExposed>true</isExposed>
    <targets>
        <target>lightning__AppPage</target>
        <target>lightning__RecordPage</target>
        <target>lightning__HomePage</target>
        <target>lightningCommunity__Page</target>
        <target>lightningCommunity__Default</target>
    </targets>
</LightningComponentBundle>
```

---

## 🎯 Diferenças Importantes: Lista vs Formulário

| Característica | Lista (Exemplo 1) | Formulário (Exemplo 2) |
|----------------|-------------------|------------------------|
| **@wire** | ✅ Sim (leitura automática) | ❌ Não |
| **await método()** | ❌ Não | ✅ Sim (chamada manual) |
| **cacheable** | ✅ true (só lê) | ❌ false (modifica) |
| **Quando executa** | Automaticamente ao carregar | Quando usuário clica |
| **Retorna** | Lista de dados | Mensagem de sucesso/erro |

---

## ✅ Checklist

- [ ] Classe Apex criada com método `salvarAluno`
- [ ] Método tem validações
- [ ] Método salva no banco (insert)
- [ ] Componente LWC criado (HTML, JS, CSS, meta.xml)
- [ ] Campos vinculados às variáveis JavaScript
- [ ] Handlers capturam valores dos campos
- [ ] Validação no frontend antes de enviar
- [ ] Chamada imperativa ao Apex (await)
- [ ] Tratamento de erros (try/catch)
- [ ] Mensagens de sucesso/erro
- [ ] Deploy realizado
- [ ] Testado e funcionando!

---

## 🐛 Problemas Comuns

### "Erro: Campo obrigatório não preenchido"
**Solução:** Verifique se os campos obrigatórios estão marcados com `required`

### "Erro ao salvar: DML Exception"
**Solução:** Verifique permissões do usuário e campos obrigatórios no objeto

### "Mensagem não aparece"
**Solução:** Verifique se `if:true={mensagem}` está correto no HTML

---

**Pronto! Você criou seu primeiro formulário! 🎉**
