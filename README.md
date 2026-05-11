# MeuBot - Bot Discord em Elixir

## ⚡ MODO APRESENTAÇÃO (Tudo Já Instalado)

Se o computador **já tem tudo** (Elixir, projeto clonado, token pronto), é só:

```powershell
# 1. Defina o token
$env:DISCORD_BOT_TOKEN="seu_token_aqui"

# 2. Vá para a pasta
cd C:\Users\Matheus\Downloads\bot_discord-main\bot_discord-main

# 3. Rode o bot
cmd /c mix run --no-halt
```

**Pronto! Bot está rodando! 🚀**

Teste no Discord: `!ping`, `!clima São Paulo`, `!cep 01310100`, etc.

---

## Divulgação de Uso de IA

**GitHub Copilot foi utilizado durante o desenvolvimento deste projeto.**

Durante a implementação, usei GitHub Copilot como ferramenta de assistência para:
- Sugestões de sintaxe Elixir
- Completação de código


Todos os requisitos foram implementados por mim, testados e validados. O código foi revisado para garantir que atende 100% aos requisitos técnicos pedidos.

---

## Descrição

Bot Discord desenvolvido em Elixir que implementa 7 comandos funcionais, demonstrando conceitos fundamentais de Programação Funcional e OTP (Open Telecom Platform).

## Requisitos Técnicos Cumpridos

| Requisito | Implementação | Arquivo |
|-----------|---------------|---------|
| **7 Comandos** | ping, clima, cep, converter, traduzir, lembrar, lembretes, curiosidade | `lib/meu_bot/commands.ex` |
| **Pattern Matching** | Despacho de comandos via clauses | `lib/meu_bot/consumer.ex` |
| **HTTP Client (Tesla)** | Requisições para 5+ APIs | `lib/meu_bot/api_client.ex` |
| **JSON (Jason)** | Serialização e deserialização | `lib/meu_bot/store.ex` |
| **GenServer** | Persistência de dados em memória e JSON | `lib/meu_bot/store.ex` |
| **Supervisor OTP** | Gerenciamento de processos | `lib/meu_bot/application.ex` |
| **Token Seguro** | Leitura de variável de ambiente | `config/runtime.exs` |

## Arquitetura

```
MeuBot.Application (Supervisor)
├── MeuBot.Consumer (Nostrum.Consumer)
│   └── Despacha comandos por pattern matching
├── MeuBot.Store (GenServer)
│   └── Persiste dados em JSON
└── MeuBot.Commands
    ├── Lógica de cada comando
    └── Integração com APIs
```

### Módulos

| Arquivo | Responsabilidade |
|---------|------------------|
| `application.ex` | Supervisor principal que inicia Consumer e Store |
| `consumer.ex` | Handler de mensagens Discord com pattern matching |
| `commands.ex` | Implementação dos 7 comandos |
| `api_client.ex` | Cliente HTTP com Tesla para requisições |
| `store.ex` | GenServer para persistência em JSON |
| `meu_bot.ex` | Configuração de processos filhos |

## Comandos

### Sem Parâmetro (1x)
- **`!ping`** - Responde "pong" usando API GitHub Zen

### Um Parâmetro (2x)
- **`!clima <cidade>`** - Temperatura e umidade (Open-Meteo)
- **`!cep <cep>`** - Busca endereço por CEP (ViaCEP)

### Dois ou Mais Parâmetros (2x)
- **`!conv <valor> <moeda_origem> <moeda_destino>`** - Converte moedas (exchangerate-api)
- **`!traduz <idioma> <texto>`** - Traduz texto (MyMemory)

### Persistência JSON (1x - 2 comandos)
- **`!lembrar <texto>`** - Salva anotação do usuário
- **`!lembretes`** - Lista anotações salvas (GenServer + JSON)

### Combinando 2 APIs (1x)
- **`!curiosidade <cidade>`** - Info da cidade (Open-Meteo) + país (Rest Countries)

## Como Executar

### Pré-requisitos
- Elixir 1.19+ (já instalado)
- Token de Bot Discord
- Projeto já clonado/copiado

### Passos para Rodar

```powershell
# 1. Vá para a pasta do projeto
cd C:\Users\Matheus\Downloads\bot_discord-main\bot_discord-main

# 2. Defina o token (substitua pelo seu)
$env:DISCORD_BOT_TOKEN="seu_token_aqui"

# 3. Execute o bot
cmd /c mix run --no-halt
```

**Pronto! 🚀 Bot está rodando!**

Teste no Discord:
```
!ping                            → pong! Estou online.
!clima São Paulo                 → Temperatura e Umidade
!cep 01310100                    → Endereço
!conv 100 usd brl                → Conversão de moeda
!traduz english Hello            → Tradução
!lembrar comprar leite            → Salva nota
!lembretes                       → Lista notas
!curiosidade Paris               → Info da cidade + país
```

---

### Se der erro

| Erro | Solução |
|------|---------|
| `mix : O termo 'mix' não é reconhecido` | Reinstale Elixir ou reinicie o PowerShell |
| `Cannot find DISCORD_BOT_TOKEN` | Defina: `$env:DISCORD_BOT_TOKEN="seu_token"` |
| `Connection refused` | Token inválido ou bot sem permissões |
| `Timeout na API` | Verifique sua conexão de internet |

## Estrutura de Arquivos

```
bot_discord-main/
├── lib/
│   ├── meu_bot.ex                 # Configuração de processos filhos
│   └── meu_bot/
│       ├── application.ex         # Supervisor OTP
│       ├── consumer.ex            # Handler de mensagens (Pattern Matching)
│       ├── commands.ex            # 7 comandos funcionais
│       ├── api_client.ex          # Cliente Tesla
│       └── store.ex               # GenServer + JSON
├── config/
│   ├── config.exs                 # Configuração geral
│   └── runtime.exs                # Token de ambiente
├── test/
│   ├── meu_bot_test.exs           # Testes
│   └── test_helper.exs
├── mix.exs                         # Dependências
└── README.md                       # Este arquivo
```


## APIs Utilizadas

1. **GitHub Zen** - Frases motivacionais para !ping
2. **Open-Meteo** - Geocoding + Clima para !clima e !curiosidade
3. **ViaCEP** - Endereços por CEP para !cep
4. **exchangerate-api** - Conversão de moedas para !conv
5. **MyMemory** - Tradução para !traduz
6. **Rest Countries** - Info de países para !curiosidade

## Testes

```powershell
cmd /c mix test
```

Resultado esperado:
```
Running ExUnit
. 
Finished in 0.03s
1 test, 0 failures
```

## Compilação

```powershell
cmd /c mix compile
```

Resultado esperado:
```
Compiling 4 files (.ex)
Generated meu_bot app
```

