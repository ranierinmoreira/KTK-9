# 🎨 Resumo Visual: Como Tudo Funciona Junto

## 🎯 Visão Geral Simplificada

```
┌─────────────────────────────────────────────────────────────┐
│                    USUÁRIO                                   │
│              (Pessoa usando o site)                          │
└────────────────────┬────────────────────────────────────────┘
                     │
                     │ Clica, digita, interage
                     ▼
┌─────────────────────────────────────────────────────────────┐
│              FRONTEND (LWC)                                 │
│  ┌────────────────────────────────────────────────────┐   │
│  │  HTML = Estrutura visual                            │   │
│  │  "O que aparece na tela"                           │   │
│  └────────────────────────────────────────────────────┘   │
│  ┌────────────────────────────────────────────────────┐   │
│  │  JavaScript = Lógica                                │   │
│  │  "O que acontece quando usuário clica"              │   │
│  └────────────────────────────────────────────────────┘   │
│  ┌────────────────────────────────────────────────────┐   │
│  │  CSS = Estilos                                       │   │
│  │  "Como fica bonito"                                  │   │
│  └────────────────────────────────────────────────────┘   │
└────────────────────┬────────────────────────────────────────┘
                     │
                     │ Chamadas de API
                     │ (getAllStudents, saveStudent)
                     ▼
┌─────────────────────────────────────────────────────────────┐
│              BACKEND (APEX)                                  │
│  ┌────────────────────────────────────────────────────┐   │
│  │  Métodos @AuraEnabled                               │   │
│  │  "Lógica de negócio"                                 │   │
│  │  - Validações                                        │   │
│  │  - Cálculos                                          │   │
│  │  - Regras de negócio                                 │   │
│  └────────────────────────────────────────────────────┘   │
└────────────────────┬────────────────────────────────────────┘
                     │
                     │ Queries (SELECT, INSERT, UPDATE)
                     ▼
┌─────────────────────────────────────────────────────────────┐
│              BANCO DE DADOS                                 │
│  ┌────────────────────────────────────────────────────┐   │
│  │  Tabelas (Objects)                                  │   │
│  │  - Student__c                                       │   │
│  │  - Account                                           │   │
│  │  - Contact                                           │   │
│  └────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────┘
```

---

## 📊 Comparação: Lista vs Formulário

### 📋 LISTA (Ler Dados)

```
┌─────────────────────────────────────┐
│  FRONTEND (LWC)                     │
│                                      │
│  @wire(getAllStudents)              │ ← Automático!
│  wiredStudents({ data }) {         │
│    this.students = { data }         │
│  }                                  │
│                                      │
│  <template for:each={students}>    │ ← Mostra lista
│    {student.Name}                   │
│  </template>                        │
└──────────────┬──────────────────────┘
               │
               │ Chama automaticamente
               ▼
┌─────────────────────────────────────┐
│  BACKEND (APEX)                     │
│                                      │
│  @AuraEnabled(cacheable=true)      │ ← Só lê!
│  public static List getStudents() { │
│    return [SELECT ... FROM ...];   │ ← Query
│  }                                  │
└──────────────┬──────────────────────┘
               │
               │ Retorna lista
               ▼
┌─────────────────────────────────────┐
│  BANCO DE DADOS                     │
│                                      │
│  Student__c                         │
│  ┌─────────┬─────────┐             │
│  │ Name     │ Email   │             │
│  ├─────────┼─────────┤             │
│  │ João     │ joao@.. │             │
│  │ Maria    │ maria@..│             │
│  └─────────┴─────────┘             │
└─────────────────────────────────────┘
```

**Características:**
- ✅ Automático (@wire)
- ✅ Só lê dados
- ✅ cacheable = true
- ✅ Atualiza sozinho

---

### 📝 FORMULÁRIO (Salvar Dados)

```
┌─────────────────────────────────────┐
│  FRONTEND (LWC)                     │
│                                      │
│  async handleSalvar() {              │ ← Manual!
│    const resultado = await          │
│      saveStudent({                   │
│        nome: this.nome,              │
│        email: this.email             │
│      });                            │
│  }                                  │
│                                      │
│  <lightning-input                   │
│    value={nome}                     │ ← Campo
│    onchange={handleNomeChange}>     │
│  </lightning-input>                 │
└──────────────┬──────────────────────┘
               │
               │ Chama quando usuário clica
               ▼
┌─────────────────────────────────────┐
│  BACKEND (APEX)                     │
│                                      │
│  @AuraEnabled                       │ ← Modifica!
│  public static String saveStudent() {│
│    Student__c aluno = new ...;     │ ← Cria objeto
│    insert aluno;                    │ ← Salva!
│    return "Sucesso!";               │
│  }                                  │
└──────────────┬──────────────────────┘
               │
               │ Salva registro
               ▼
┌─────────────────────────────────────┐
│  BANCO DE DADOS                     │
│                                      │
│  INSERT INTO Student__c             │
│  VALUES ('João', 'joao@email.com')  │
│                                      │
│  ✅ Novo registro criado!            │
└─────────────────────────────────────┘
```

**Características:**
- ✅ Manual (await método())
- ✅ Modifica dados
- ✅ cacheable = false (ou omitido)
- ✅ Você controla quando executa

---

## 🔄 Fluxo Completo: Exemplo Real

### Cenário: Usuário quer cadastrar um aluno

```
┌─────────────────────────────────────────────────────────┐
│  PASSO 1: Usuário abre o site                          │
│  └─> Componente LWC carrega                            │
└─────────────────────────────────────────────────────────┘
                    │
                    ▼
┌─────────────────────────────────────────────────────────┐
│  PASSO 2: Usuário vê formulário                        │
│  └─> HTML mostra campos vazios                          │
│      - Nome: [________]                                 │
│      - Email: [________]                                │
│      - Faixa: [________]                                │
│      [ Salvar ]                                         │
└─────────────────────────────────────────────────────────┘
                    │
                    ▼
┌─────────────────────────────────────────────────────────┐
│  PASSO 3: Usuário digita dados                         │
│  └─> handleNomeChange() executa                        │
│      this.nome = "João Silva"                          │
│                                                          │
│  └─> handleEmailChange() executa                       │
│      this.email = "joao@email.com"                      │
└─────────────────────────────────────────────────────────┘
                    │
                    ▼
┌─────────────────────────────────────────────────────────┐
│  PASSO 4: Usuário clica em "Salvar"                    │
│  └─> handleSalvar() executa                            │
│      Valida campos no frontend                          │
│      ✅ Nome OK                                         │
│      ✅ Email OK                                        │
└─────────────────────────────────────────────────────────┘
                    │
                    ▼
┌─────────────────────────────────────────────────────────┐
│  PASSO 5: Frontend chama Apex                          │
│  └─> await saveStudent({                                │
│        nome: "João Silva",                             │
│        email: "joao@email.com",                        │
│        faixa: "Branca"                                 │
│      })                                                 │
└─────────────────────────────────────────────────────────┘
                    │
                    ▼
┌─────────────────────────────────────────────────────────┐
│  PASSO 6: Apex recebe e valida                         │
│  └─> SimpleStudentForm.salvarAluno()                  │
│      ✅ Nome não vazio                                  │
│      ✅ Email válido                                    │
│      ✅ Faixa OK                                        │
└─────────────────────────────────────────────────────────┘
                    │
                    ▼
┌─────────────────────────────────────────────────────────┐
│  PASSO 7: Apex cria objeto                             │
│  └─> Student__c aluno = new Student__c(                │
│        Name = "João Silva",                            │
│        Email__c = "joao@email.com",                     │
│        Belt__c = "Branca"                              │
│      )                                                  │
└─────────────────────────────────────────────────────────┘
                    │
                    ▼
┌─────────────────────────────────────────────────────────┐
│  PASSO 8: Apex salva no banco                          │
│  └─> insert aluno;                                     │
│      ✅ Registro criado com ID: 001xx000000ABC         │
└─────────────────────────────────────────────────────────┘
                    │
                    ▼
┌─────────────────────────────────────────────────────────┐
│  PASSO 9: Apex retorna sucesso                          │
│  └─> return "Sucesso! Aluno cadastrado. ID: 001..."    │
└─────────────────────────────────────────────────────────┘
                    │
                    ▼
┌─────────────────────────────────────────────────────────┐
│  PASSO 10: Frontend recebe resultado                   │
│  └─> resultado = "Sucesso! Aluno cadastrado..."        │
│      this.mensagem = resultado                          │
│      this.classeMensagem = "success"                     │
└─────────────────────────────────────────────────────────┘
                    │
                    ▼
┌─────────────────────────────────────────────────────────┐
│  PASSO 11: HTML atualiza                               │
│  └─> Mostra mensagem verde:                            │
│      "✅ Sucesso! Aluno cadastrado. ID: 001..."         │
│                                                          │
│  └─> Limpa campos:                                     │
│      Nome: [________]                                   │
│      Email: [________]                                  │
└─────────────────────────────────────────────────────────┘
                    │
                    ▼
┌─────────────────────────────────────────────────────────┐
│  PASSO 12: Usuário vê sucesso! ✅                      │
│  └─> Mensagem aparece na tela                         │
│      Campos foram limpos                                │
│      Pronto para cadastrar próximo aluno                 │
└─────────────────────────────────────────────────────────┘
```

---

## 📚 Arquivos e Onde Ficam

```
projeto-salesforce/
│
├── force-app/
│   └── main/
│       └── default/
│           │
│           ├── classes/              ← BACKEND (APEX)
│           │   ├── SimpleStudentList.cls
│           │   ├── SimpleStudentList.cls-meta.xml
│           │   ├── SimpleStudentForm.cls
│           │   └── SimpleStudentForm.cls-meta.xml
│           │
│           └── lwc/                  ← FRONTEND (LWC)
│               ├── simpleStudentList/
│               │   ├── simpleStudentList.html
│               │   ├── simpleStudentList.js
│               │   ├── simpleStudentList.css
│               │   └── simpleStudentList.js-meta.xml
│               │
│               └── simpleStudentForm/
│                   ├── simpleStudentForm.html
│                   ├── simpleStudentForm.js
│                   ├── simpleStudentForm.css
│                   └── simpleStudentForm.js-meta.xml
```

---

## 🎯 Decisões: Quando Usar Cada Coisa

### Preciso LER dados?
```
✅ Use @wire
✅ cacheable = true
✅ Método retorna List ou Object
✅ Atualiza automaticamente
```

### Preciso SALVAR/EDITAR/DELETAR?
```
✅ Use await método()
✅ cacheable = false (ou omita)
✅ Método retorna String (mensagem)
✅ Você controla quando executa
```

### Preciso VALIDAR?
```
✅ Valide no FRONTEND (rápido, melhor UX)
✅ Valide no BACKEND (seguro, obrigatório)
✅ Valide nos DOIS (melhor prática!)
```

---

## ✅ Checklist Final

### Para Lista:
- [ ] Apex com `@AuraEnabled(cacheable=true)`
- [ ] Método retorna `List<Object>`
- [ ] LWC com `@wire`
- [ ] HTML com `for:each`
- [ ] Deploy e teste

### Para Formulário:
- [ ] Apex com `@AuraEnabled` (sem cacheable)
- [ ] Método recebe parâmetros
- [ ] Método faz `insert/update/delete`
- [ ] LWC com `await método()`
- [ ] HTML com campos `lightning-input`
- [ ] Handlers para `onchange`
- [ ] Validação frontend e backend
- [ ] Tratamento de erros
- [ ] Deploy e teste

---

## 🎓 Próximos Passos

1. ✅ Entendeu a diferença entre @wire e await?
2. ✅ Entendeu quando usar cada um?
3. ✅ Criou sua primeira lista?
4. ✅ Criou seu primeiro formulário?
5. 🚀 Agora pratique e crie seus próprios componentes!

---

**Agora você entende TUDO! 🎉**

**Lembre-se:**
- **@wire** = Leitura automática
- **await método()** = Escrita manual
- **Apex** = Lógica de negócio
- **LWC** = Interface visual

**Boa sorte com seus projetos! 🚀**
