# Sistema de Log — Projeto KTK-9

Registro de atividades e alterações a partir de **2026-06-18**.

## Arquivos

| Arquivo | Descrição |
|---------|-----------|
| `activity.log` | Log legível em texto (append-only) |
| `index.json` | Índice estruturado para consulta programática |

## Como registrar uma atividade

```powershell
.\scripts\log-activity.ps1 -Action "UPDATE" -Message "Descrição do que foi feito" -Files @("caminho/arquivo1", "caminho/arquivo2")
```

### Tipos de ação (`-Action`)

- `CREATE` — arquivo ou recurso criado
- `UPDATE` — arquivo alterado
- `DELETE` — arquivo removido
- `DEPLOY` — deploy Salesforce
- `INSTALL` — instalação de dependência/ferramenta
- `AUTH` — autenticação em org Salesforce
- `TEST` — execução de testes
- `ERROR` — falha ou erro
- `INFO` — informação geral

## Como consultar o histórico

```powershell
# Últimas 20 entradas
.\scripts\show-logs.ps1

# Últimas 50 entradas só de deploy
.\scripts\show-logs.ps1 -Last 50 -Action DEPLOY
```

## Deploy com log automático

```powershell
.\scripts\sf-deploy.ps1
.\scripts\sf-deploy.ps1 -SourceDir "force-app/main/default/classes" -TargetOrg "minha-org-dev"
```

## Formato das entradas

```
[2026-06-18 12:00:00] [CREATE] [a1b2c3d4] [usuario] Mensagem | Arquivos: path1, path2
```
