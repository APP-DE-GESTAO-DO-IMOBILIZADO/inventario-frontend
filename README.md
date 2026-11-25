# inventario-frontend

App de celular (Flutter, Android e iPhone) do **Inventário Patrimonial com Visão Computacional**.
É o único front-end do sistema. As regras de negócio ficam no
[inventario-backend](https://github.com/APP-DE-GESTAO-DO-IMOBILIZADO/inventario-backend).

## Estrutura

```
lib/
  main.dart            início do app
  config/ambiente.dart configuração que vem de fora (URL da API)
  api/                 ligação com o cliente gerado da API
  app/                 navegação e telas gerais
api/
  openapi.json         cópia do OpenAPI do backend (origem do cliente gerado)
  openapi-generator.yaml
packages/inventario_api/   cliente da API GERADO. Não edite à mão.
tool/gerar_api.ps1     gera o cliente de novo
```

## Rodar no emulador ou no celular

O Flutter desta máquina é chamado por `C:\Android\flutter\bin\flutter.bat`
(atalho sem espaço no caminho; com espaço a compilação falha).

```powershell
# emulador Android: 10.0.2.2 é o próprio computador visto de dentro do emulador
C:\Android\flutter\bin\flutter.bat run --dart-define=API_URL=http://10.0.2.2:8000

# celular na mesma rede Wi-Fi: use o IP do computador
C:\Android\flutter\bin\flutter.bat run --dart-define=API_URL=http://192.168.0.10:8000

# gerar o APK de teste (fica em build\app\outputs\flutter-apk\app-debug.apk)
C:\Android\flutter\bin\flutter.bat build apk --debug --dart-define=API_URL=http://192.168.0.10:8000
```

A URL da API nunca fica no código. HTTP sem criptografia só funciona no build de
desenvolvimento (`--debug`); o de produção exige HTTPS.

## Quando o backend mudar

```powershell
.\tool\gerar_api.ps1 -Url http://localhost:8000   # baixa o openapi.json e gera o cliente
```

Precisa de Node e do Java do Android Studio. Faça o commit de `api/openapi.json`
e de `packages/inventario_api` juntos.

## Regras

- Nada de segredo, foto, vídeo ou dado de cliente no git.
- Tokens só no `flutter_secure_storage`.
- O app não pede localização e nunca fala com a IA: quem chama a IA é o backend.
