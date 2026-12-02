<p align="center">
  <a href="README.ja.md">日本語</a> | <a href="README.zh.md">中文</a> | <a href="README.es.md">Español</a> | <a href="README.fr.md">Français</a> | <a href="README.hi.md">हिन्दी</a> | <a href="README.md">English</a> | <a href="README.pt-BR.md">Português (BR)</a>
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

**Portlight Horizons** è un RPG marittimo 2.5D ambientato nell'epoca della navigazione a vela, che combina elementi di commercio, esplorazione e combattimenti navali, sviluppato con **Godot 4.7**, ispirato a *Uncharted Waters: New Horizons* e realizzato con uno stile pittorico in acquerella tipico dell'inizio dell'era moderna **Salt Road**.

Scegli uno dei sei capitani esperti di navigazione, regola le vele in base ai venti e alle correnti oceaniche realistiche in un vasto mare aperto di 24.576 x 18.432 unità, commercia diciotto merci diverse in venti porti costieri disegnati a mano, individua quindici luoghi nascosti, recluta ufficiali specializzati in taverne illuminate a lume di lanterna e affronta duelli con cannonate laterali contro corsari rivali, tenendo conto della direzione del vento.

## Avvio rapido

### Requisiti
- **Godot Engine 4.7+** (versione standard GDScript — Windows, Linux o macOS)

### Esecuzione su Windows
Fai doppio clic su `play.cmd` dopo aver clonato il progetto (utilizza l'installazione standard WinGet Godot 4.7) oppure avvialo direttamente con qualsiasi eseguibile Godot 4.7:

```powershell
godot --path .
```

### Esecuzione in modalità headless (senza interfaccia grafica) per la verifica
```bash
GODOT_BIN=godot bash scripts/verify.sh
```

## Funzionalità principali

- **Sei capitani giocabili:** Inizia l'avventura con **Lorenzo Conti** (*Porto Novo*, brigantino commerciale), **Mateo Vale** (*Silva Bay*, cutter veloce), **Henrik Lind** (*Stormwall*, brigantino commerciale), **Tariq Al-Mansur** (*Al-Manar*, galeone mercantile), **Vasco Duarte** (*Palm Cove*, sloop costiera) o **Ernst Vermeer** (*Jade Port*, cutter veloce), ognuno con acque territoriali, nave iniziale, tesoro e modificatori di carriera distinti.

- **Vasto mare aperto di 24.576 x 18.432 unità:** Cinque regioni oceaniche (Mediterraneo, Nord Atlantico, Africa occidentale, Indie orientali, Mari del Sud), venti porti costieri verificati e raggiungibili tramite algoritmo di riempimento, curve di velocità polari in base all'angolo di navigazione, fasce di venti alisei e monsoni, quattro principali correnti oceaniche, cinque celle di tempesta ciclonica in movimento, rotte commerciali, corsari in cerca di prede e una mappa del mondo con nebbia che copre l'area inesplorata, visualizzabile a schermo intero.

- **Economia dinamica con 18 merci e contratti di gilda:** Prezzi unitari `quote_buy` e `quote_sell` per ogni porto (nessun margine di profitto nell'acquisto/vendita), lotti di carico FIFO, contratti di consegna a tempo per la Gilda dei Mercanti, quattro classi di navi (sloop costiera, cutter veloce, brigantino commerciale, galeone mercantile) con possibilità di ammodernamento presso i cantieri navali per aumentare la capacità di carico, il numero di cabine e il numero di cannoni, e tre indicatori di progresso: Commercio, Scoperta e Reputazione Navale.

- **Scoperta di luoghi inesplorati:** Esplora le coste inesplorate, le creste vulcaniche, le barriere coralline e le rovine con il tuo binocolo per registrare quindici scoperte e vendere i tuoi risultati ai cartografi della Gilda per ottenere denaro e prestigio.

- **20 porti 2.5D disegnati a mano e ufficiali specializzati:** Sbarca in venti porti unici Salt Road, con prospettiva calibrata, banchine in pietra, acqua animata e illuminazione crepuscolare/lunare, per visitare il **Mercato**, la **Taverna del Porto**, la **Sede della Gilda dei Mercanti** e il **Cantiere Navale**.

- **Duelli navali tattici 2.5D:** Manovra per ottenere il vantaggio tattico contro i corsari rivali (**Scarlet Ana**, **Sergeant Kruze**, **Typhoon Mei**, **Old Coral**), spara con i cannoni sui lati della nave, aggancia e abborda la nave nemica e conquista argento e merci come bottino.

- **Salvataggi in tre slot:** Tre slot manuali più salvataggi automatici quando la nave attracca al porto (`user://saves/`), supportati da una rotazione da `.tmp` a `.bak` e dallo stato della nebbia compresso con DEFLATE.

## Controlli

| Modalità | Controlli |
|------|----------|
| **World Sea** | `WASD` / Tasti freccia / Clic sul mare per sterzare · Rotella del mouse per zoomare · `Space` Scogliera / Ancora · `Q` Binocolo · `R` Razioni ridotte · `Tab` `1x` / `2x` / `3x` velocità · `E` Lancia l'ancora in porto · `M` Mappa completa · `F5` Salvataggio rapido · `Esc` Registro di viaggio e salvataggi |
| **Harbour Quay** | `A` / `D` o clic sulla banchina / porta per camminare · `E` Entra nell'edificio / Sali a bordo della nave · `1` Mercato · `2` Taverna · `3` Gilda · `4` Cantiere navale · `5` Salvataggi · `Esc` Salpa |
| **Naval Battle** | `A` / `D` Timone · `W` / `S` Vele completamente spiegate / mezze spiegate · `Space` / Clic per sparare con i cannoni sui fianchi · `B` Aggancia e abborda (`< 145 yds`) · `F` / `Esc` Interrompi il contatto |

## Struttura del progetto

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

## Sicurezza e ambito dei dati

**Portlight Horizons** funziona in modalità **completamente offline** come applicazione desktop locale per giocatore singolo:

- **Dati accessibili:** Legge le risorse del progetto incluse (`res://`) e scrive gli slot di salvataggio JSON locali (`slot_1.json`–`slot_3.json`, `autosave.json` e `.bak` come backup) esclusivamente all'interno della directory dell'applicazione per utente Godot (`user://saves/`).
- **Nessun telemetria o trasmissione di dati in rete:** Non effettua richieste di rete, non raccoglie dati analitici e non gestisce credenziali, portafogli o segreti esterni.
- Politica completa sulla segnalazione e l'ambito: [SECURITY.md](SECURITY.md).

## Licenza

Il codice è rilasciato sotto licenza [MIT](LICENSE) (`Copyright (c) 2026 mcp-tool-shop`). Le opere d’arte originali Salt Road, pubblicate su `assets/art/`, sono rilasciate sotto licenza **CC BY 4.0** (attribuzione: `mcp-tool-shop`).

---

<p align="center">
  Built by <a href="https://mcp-tool-shop.github.io/">MCP Tool Shop</a>
</p>
