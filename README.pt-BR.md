<p align="center">
  <a href="README.ja.md">日本語</a> | <a href="README.zh.md">中文</a> | <a href="README.es.md">Español</a> | <a href="README.fr.md">Français</a> | <a href="README.hi.md">हिन्दी</a> | <a href="README.it.md">Italiano</a> | <a href="README.md">English</a>
</p>

<p align="center">
  <img src="https://raw.githubusercontent.com/mcp-tool-shop-org/brand/main/logos/portlight-horizons/readme.png" width="400" alt="Portlight Horizons">
</p>

<p align="center">
  <a href="https://github.com/mcp-tool-shop-org/portlight-horizons/actions/workflows/ci.yml"><img src="https://github.com/mcp-tool-shop-org/portlight-horizons/actions/workflows/ci.yml/badge.svg" alt="CI"></a>
  <a href="https://github.com/mcp-tool-shop-org/portlight-horizons/blob/main/LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="MIT License"></a>
  <a href="https://mcp-tool-shop-org.github.io/portlight-horizons/"><img src="https://img.shields.io/badge/landing-page-blue" alt="Landing Page"></a>
  <a href="https://mcp-tool-shop-org.github.io/portlight-horizons/handbook/"><img src="https://img.shields.io/badge/docs-handbook-blue" alt="Handbook"></a>
</p>

**Portlight Horizons** é um RPG marítimo de exploração, comércio e combate naval, ambientado na Era dos Navegantes, com gráficos 2.5D, desenvolvido em **Godot 4.7**, inspirado em *Uncharted Waters: New Horizons* e com uma estética de guache do início da era moderna **Salt Road**.

Escolha um dos seis capitães marítimos, ajuste as velas para se adaptar aos ventos e correntes oceânicas realistas em um mar aberto de 24.576 por 18.432 unidades, comercie dezoito produtos em vinte portos costeiros, mapeie quinze descobertas escondidas, recrute oficiais especializados em tavernas iluminadas por lanternas e lute em duelos de bordo contra corsários rivais, tendo em conta a direção do vento.

## Início Rápido

### Requisitos
- **Godot Engine 4.7+** (versão padrão GDScript — Windows, Linux ou macOS)

### Executar no Windows
Clique duas vezes em `play.cmd` a partir de uma cópia clonada (usa a instalação padrão WinGet Godot 4.7) ou inicie diretamente com qualquer binário Godot 4.7:

```powershell
godot --path .
```

### Executar Verificação em Modo "Headless"
```bash
GODOT_BIN=godot bash scripts/verify.sh
```

## Principais Características

- **Seis Capitães Jogáveis:** Comece como **Lorenzo Conti** (*Porto Novo*, Brigantino Mercante), **Mateo Vale** (*Silva Bay*, Escuna Rápida), **Henrik Lind** (*Stormwall*, Brigantino Mercante), **Tariq Al-Mansur** (*Al-Manar*, Galeão Mercante), **Vasco Duarte** (*Palm Cove*, Escuna Costeira) ou **Ernst Vermeer** (*Jade Port*, Escuna Rápida) — cada um com águas territoriais distintas, navio inicial, tesouro e modificadores de carreira.

- **Mar Aberto de 24.576 por 18.432 Unidades:** Cinco regiões oceânicas (Mediterrâneo, Atlântico Norte, África Ocidental, Indias Orientais, Mares do Sul), vinte portos costeiros verificados como acessíveis, curvas de velocidade de navegação em função do ângulo em relação ao vento, cinturões de vento de Hadley e monções, quatro rotas de correntes oceânicas, cinco células de tempestades ciclónicas em movimento, rotas de navegação mercante, corsários em busca de presas e um mapa do mundo com névoa.

- **Economia Reativa com 18 Produtos e Contratos de Guilda:** Preços unitários `quote_buy` e `quote_sell` por porto (sem arbitragem de compra/venda), lotes de carga FIFO, contratos de entrega da Guilda Mercante com prazos definidos, quatro classes de casco (Escuna Costeira, Escuna Rápida, Brigantino Mercante, Galeão Mercante) com melhorias de Carga/Cabines/Canhões no estaleiro e trilhos de Comércio, Descoberta e Fama Naval.

- **Descobertas em um Mundo Inexplorado:** Explore as costas inexploradas, cadeias vulcânicas, recifes e ruínas com o seu telescópio para registrar quinze descobertas mundiais e vender os seus achados aos cartógrafos da Guilda por prata e patrocínio.

- **20 Portos 2.5D Pintados e Oficiais Especializados:** Desembarque em vinte panoramas Salt Road à beira-mar, com perspectivas calibradas, cais de pedra, água animada e iluminação crepuscular/lunar para visitar a **Bolsa de Comércio**, a **Taverna do Porto**, a **Sede da Guilda Mercante** e o **Estaleiro Mestre**.

- **Duelos Navais Táticos em 2.5D:** Manobre para obter vantagem contra corsários rivais (**Scarlet Ana**, **Sargento Kruze**, **Typhoon Mei**, **Old Coral**), dispare salvas de bordo e bombardeie, agarre-se e embarque, e reivindique prata e carga como prêmio.

- **Salvamentos Atômicos em 3 Slots:** Três slots manuais mais salvamentos automáticos ao atracar no porto (`user://saves/`), com rotação de `.tmp` a `.bak` e estado de névoa comprimido com DEFLATE.

## Controles

| Modo | Controles |
|------|----------|
| **World Sea** | `WASD` / Setas / Clique no mar para manobrar · Roda do mouse para dar zoom · `Space` Recife / Âncora · `Q` Binóculo · `R` Ração pela Metade · `Tab` `1x` / `2x` / `3x` velocidade · `E` Lançar Âncora no Porto · `M` Atlas Completo · `F5` Save Rápido · `Esc` Registro de Viagem e Saves |
| **Harbour Quay** | `A` / `D` ou Clique no Cais / Porta para caminhar · `E` Entrar no Edifício / Embarcar no Navio · `1` Mercado · `2` Taverna · `3` Guilda · `4` Estaleiro · `5` Saves · `Esc` Zarpar |
| **Naval Battle** | `A` / `D` Leme · `W` / `S` Velas Completas / Metade · `Space` / Clique para Disparar Salvas de Bordo · `B` Agarrar e Embarcar (`< 145 yds`) · `F` / `Esc` Desfazer Contato |

## Layout do Projeto

```text
portlight-horizons/
├── assets/
│   ├── art/            # 58 bespoke Salt Road paintings (ports, portraits, interiors, modules, quays)
│   └── audio/sfx/      # Maritime voyage, harbour, trade, and contract sound effects
├── data/
│   └── world_content.json  # 18 goods, 20 port markets, 4 ships, 43 routes, 24 contracts, 6 captains, 6 mates, 15 discoveries
├── docs/canon/         # Visual & world bible, regional architecture, character roster, art briefs
├── scenes/             # Main Godot 4.7 scene entrypoints
├── scripts/            # GDScript simulation, sea physics, fair economy, 2.5D harbour quays, naval duels, atomic saves
└── shaders/            # Custom water, parchment fog-of-war, and tactical battle sea shaders
```

## Segurança e Escopo de Dados

**Portlight Horizons** é executado **100% offline** como um aplicativo de desktop local para um único jogador:

- **Dados acessados:** Lê os recursos do projeto agrupados (`res://`) e grava slots de save JSON locais (`slot_1.json`–`slot_3.json`, `autosave.json` e `.bak` backups) exclusivamente dentro do diretório de aplicativo por usuário Godot (`user://saves/`).
- **Sem telemetria ou envio de dados para a rede:** Não faz solicitações de rede, não coleta dados analíticos e não lida com credenciais, carteiras ou segredos externos.
- Relatório completo e política de escopo: [SECURITY.md](SECURITY.md).

## Licença

O código é licenciado sob a [Licença MIT](LICENSE) (`Copyright (c) 2026 mcp-tool-shop`). A arte original Salt Road sob `assets/art/` é licenciada sob **CC BY 4.0** (atribuição: `mcp-tool-shop`).

---

<p align="center">
  Built by <a href="https://mcp-tool-shop.github.io/">MCP Tool Shop</a>
</p>
