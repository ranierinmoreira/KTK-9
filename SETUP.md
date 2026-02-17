# Guia de Configuração Completa

## ⚠️ Importante: Configuração Inicial

Este projeto foi criado manualmente. Para que funcione completamente, você precisa gerar as pastas nativas do React Native.

## 📱 Opção 1: Usar React Native CLI (Recomendado)

Se você ainda não tem as pastas `android/` e `ios/`, execute:

```bash
npx react-native init Taekwon2026 --template react-native-template-typescript
```

Depois, copie os arquivos `src/`, `App.tsx`, `package.json`, etc. para o novo projeto.

## 📱 Opção 2: Gerar apenas as pastas nativas

Se você já tem o projeto configurado, mas falta as pastas nativas:

### Para Android:
```bash
npx react-native init TempProject
cp -r TempProject/android .
cp -r TempProject/ios .
rm -rf TempProject
```

### Para iOS (apenas macOS):
```bash
cd ios
pod install
cd ..
```

## 🔧 Configurações Adicionais Necessárias

### Android

1. Certifique-se de que o `android/build.gradle` tenha:
```gradle
buildscript {
    ext {
        buildToolsVersion = "34.0.0"
        minSdkVersion = 21
        compileSdkVersion = 34
        targetSdkVersion = 34
        ndkVersion = "25.1.8937393"
    }
}
```

2. No `android/app/build.gradle`, adicione:
```gradle
android {
    defaultConfig {
        applicationId "com.taekwon2026"
        minSdkVersion rootProject.ext.minSdkVersion
        targetSdkVersion rootProject.ext.targetSdkVersion
    }
}
```

### iOS

1. Abra o projeto no Xcode:
```bash
open ios/Taekwon2026.xcworkspace
```

2. Configure o Bundle Identifier no Xcode
3. Configure os Signing & Capabilities

## 🚀 Primeira Execução

Após instalar todas as dependências:

1. **Android:**
   ```bash
   npm install
   npm run android
   ```

2. **iOS:**
   ```bash
   npm install
   cd ios && pod install && cd ..
   npm run ios
   ```

## 📦 Dependências Nativas

As seguintes dependências requerem configuração nativa adicional:

- `react-native-gesture-handler` - Já configurado automaticamente
- `react-native-screens` - Já configurado automaticamente
- `@react-native-async-storage/async-storage` - Já configurado automaticamente

## 🐛 Solução de Problemas

### Erro: "Unable to resolve module"
```bash
npm start -- --reset-cache
```

### Erro no Android: "SDK location not found"
Configure a variável de ambiente `ANDROID_HOME` no seu sistema.

### Erro no iOS: "Pod install failed"
```bash
cd ios
pod deintegrate
pod install
cd ..
```

### Limpar cache do Metro
```bash
npm start -- --reset-cache
```

### Limpar build do Android
```bash
cd android
./gradlew clean
cd ..
```

### Limpar build do iOS
```bash
cd ios
rm -rf build
rm -rf Pods
pod install
cd ..
```
