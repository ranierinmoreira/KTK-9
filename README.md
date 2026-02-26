# Academia de Taekwondo - App de Cadastro de Alunos - ultima atualização hoje 

Aplicativo móvel desenvolvido em React Native com TypeScript para gerenciamento de cadastro de alunos de uma academia de taekwondo. Funciona em dispositivos Android e iOS.

## 🚀 Tecnologias Utilizadas

- **React Native 0.73.0** - Framework para desenvolvimento multiplataforma
- **TypeScript** - Tipagem estática para maior segurança no código
- **React Navigation** - Navegação entre telas
- **AsyncStorage** - Armazenamento local de dados
- **React Native Gesture Handler** - Melhor performance em gestos

## 📋 Funcionalidades

- ✅ Cadastro de novos alunos
- ✅ Edição de alunos existentes
- ✅ Listagem de todos os alunos cadastrados
- ✅ Visualização detalhada de cada aluno
- ✅ Exclusão de alunos
- ✅ Armazenamento local dos dados
- ✅ Seleção de faixa (Branca, Amarela, Verde, Azul, Vermelha, Preta)
- ✅ Validação de formulários

## 📱 Requisitos

Antes de começar, certifique-se de ter instalado:

- **Node.js** (versão 18 ou superior)
- **npm** ou **yarn**
- **React Native CLI**
- Para Android:
  - Android Studio
  - Android SDK
  - Emulador Android ou dispositivo físico
- Para iOS (apenas macOS):
  - Xcode
  - CocoaPods
  - Simulador iOS ou dispositivo físico

## 🔧 Instalação

### 1. Clone o repositório (se aplicável)

```bash
cd taekwon-2026
```

### 2. Instale as dependências

```bash
npm install
```

ou

```bash
yarn install
```

### 3. Instalação de dependências nativas (iOS)

Se você estiver desenvolvendo para iOS, instale as dependências do CocoaPods:

```bash
cd ios
pod install
cd ..
```

## 🏃 Executando o Aplicativo

### Android

```bash
npm run android
```

ou

```bash
yarn android
```

Certifique-se de que:
- Um emulador Android está rodando, OU
- Um dispositivo Android está conectado via USB com depuração USB ativada

### iOS (apenas macOS)

```bash
npm run ios
```

ou

```bash
yarn ios
```

### Metro Bundler

Para iniciar o Metro Bundler separadamente:

```bash
npm start
```

ou

```bash
yarn start
```

## 📁 Estrutura do Projeto

```
taekwon-2026/
├── src/
│   ├── screens/          # Telas do aplicativo
│   │   ├── HomeScreen.tsx
│   │   ├── StudentFormScreen.tsx
│   │   ├── StudentListScreen.tsx
│   │   └── StudentDetailScreen.tsx
│   ├── services/         # Serviços e lógica de negócio
│   │   └── StudentService.ts
│   ├── types/            # Definições de tipos TypeScript
│   │   └── Student.ts
│   └── utils/            # Funções utilitárias
│       └── helpers.ts
├── App.tsx               # Componente principal
├── index.js              # Ponto de entrada
├── package.json
├── tsconfig.json
└── README.md
```

## 🎨 Telas do Aplicativo

### Tela Inicial (Home)
- Menu principal com opções para cadastrar novo aluno ou listar alunos existentes

### Tela de Cadastro/Edição
- Formulário completo com validação
- Campos: Nome, Email, Telefone, Data de Nascimento, Endereço, Faixa, Observações
- Seleção visual de faixa

### Tela de Listagem
- Lista todos os alunos cadastrados
- Ordenação alfabética
- Pull-to-refresh para atualizar a lista
- Toque para ver detalhes, toque longo para excluir

### Tela de Detalhes
- Visualização completa das informações do aluno
- Opções para editar ou excluir

## 💾 Armazenamento de Dados

Os dados são armazenados localmente no dispositivo usando AsyncStorage. Todos os dados ficam salvos no dispositivo e não são sincronizados com servidor.

## 🛠️ Desenvolvimento

### Executar testes

```bash
npm test
```

### Verificar código (lint)

```bash
npm run lint
```

## 📝 Notas Importantes

- Os dados são armazenados localmente no dispositivo
- Para produção, considere implementar sincronização com backend
- As validações de formulário são básicas e podem ser expandidas conforme necessário
- O design segue as cores tradicionais do taekwondo (vermelho e azul)

## 🤝 Contribuindo

Este é um projeto em desenvolvimento. Sinta-se à vontade para sugerir melhorias ou reportar problemas.

## 📄 Licença

Este projeto é de uso interno da academia de taekwondo.

---

Desenvolvido em 2026 para gerenciamento de alunos de taekwondo.
# KTK-9
