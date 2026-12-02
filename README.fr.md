<p align="center">
  <a href="README.ja.md">日本語</a> | <a href="README.zh.md">中文</a> | <a href="README.es.md">Español</a> | <a href="README.md">English</a> | <a href="README.hi.md">हिन्दी</a> | <a href="README.it.md">Italiano</a> | <a href="README.pt-BR.md">Português (BR)</a>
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

**Portlight Horizons** est un jeu de rôle maritime en 2,5D, se déroulant à l’époque de la voile, axé sur le commerce, l’exploration et les combats navals, et développé avec **Godot 4.7**. Il s’inspire de *Uncharted Waters: New Horizons* et présente une esthétique de gouache typique du début de l’époque moderne **Salt Road**.

Choisissez parmi six capitaines expérimentés, ajustez vos voiles en fonction des vents et des courants réalistes sur une vaste étendue maritime de 24 576 x 18 432 unités, échangez dix-huit produits dans vingt ports côtiers peints à la main, cartographiez quinze découvertes cachées, recrutez des officiers spécialisés dans des tavernes éclairées aux lanternes et affrontez des corsaires rivaux dans des duels où la direction du vent est cruciale.

## Lancement rapide

### Configuration requise
- **Godot Engine 4.7+** (version standard GDScript — Windows, Linux ou macOS)

### Exécution sous Windows
Double-cliquez sur `play.cmd` à partir d’une copie clonée (utilise l’installation standard WinGet Godot 4.7), ou lancez-le directement avec n’importe quel exécutable Godot 4.7 :

```powershell
godot --path .
```

### Exécution en mode vérification sans interface graphique
```bash
GODOT_BIN=godot bash scripts/verify.sh
```

## Fonctionnalités principales

- **Six capitaines jouables :** Lancez-vous en tant que **Lorenzo Conti** (*Porto Novo*, brigantin commercial), **Mateo Vale** (*Silva Bay*, goélette rapide), **Henrik Lind** (*Stormwall*, brigantin commercial), **Tariq Al-Mansur** (*Al-Manar*, galion marchand), **Vasco Duarte** (*Palm Cove*, sloop côtier) ou **Ernst Vermeer** (*Jade Port*, goélette rapide) — chacun ayant des eaux territoriales, un navire de départ, un trésor et des modificateurs de carrière distincts.

- **Vaste étendue maritime de 24 576 x 18 432 unités :** Cinq régions océaniques (Méditerranée, Atlantique Nord, Afrique de l’Ouest, Indes orientales, mers du Sud), vingt ports côtiers dont l’accessibilité a été vérifiée par remplissage, courbes de vitesse polaires en fonction de l’angle de navigation, ceintures de vents d’alizé et de mousson, quatre principales routes de courants océaniques, cinq cellules de tempêtes cycloniques en mouvement, routes maritimes commerciales, corsaires à la recherche de proies et carte du brouillard avec un atlas en plein écran.

- **Économie dynamique avec 18 produits et contrats de guilde :** Prix unitaire `quote_buy` et `quote_sell` par port (absence d’opportunités d’arbitrage d’achat/vente), lots de marchandises FIFO, contrats de livraison à durée déterminée de la Guilde des marchands, quatre classes de navires (sloop côtier, goélette rapide, brigantin commercial, galion marchand) avec améliorations de la cale, des cabines et des canons dans les chantiers navals, et progression dans les domaines du commerce, de la découverte et de la renommée navale.

- **Découvertes dans un monde inexploré :** Explorez les côtes, les chaînes volcaniques, les récifs et les ruines inexplorés à l’aide de votre longue-vue pour enregistrer quinze découvertes et vendre vos résultats aux cartographes de la guilde en échange d’argent et de mécénat.

- **20 ports 2,5D peints et officiers spécialisés :** Débarquez dans vingt ports personnalisés Salt Road avec des quais en pierre à perspective calibrée, des animations de l’eau et un éclairage crépusculaire/nocturne pour visiter le **marché**, la **taverne du port**, le **siège de la guilde des marchands** et le **chantier naval principal**.

- **Duels navals tactiques en 2,5D :** Manœuvrez pour prendre l’avantage sur les corsaires rivaux (**Scarlet Ana**, **Sergeant Kruze**, **Typhoon Mei**, **Old Coral**), tirez des salves de canons sur les côtés tribord et bâbord, abordez et prenez le contrôle, et réclamez l’argent et les marchandises en guise de butin.

- **Sauvegardes atomiques dans 3 emplacements :** Trois emplacements manuels plus sauvegardes automatiques lors de l’accostage au port (`user://saves/`) sauvegardées par `.tmp` à `.bak` et état du brouillard compressé avec DEFLATE.

## Commandes

| Mode | Commandes |
|------|----------|
| **World Sea** | `WASD` / Flèches / Clic sur la mer pour diriger · Molette de la souris pour zoomer · `Space` Récif / Ancre · `Q` Longue-vue · `R` Rations réduites · `Tab` `1x` / `2x` / `3x` vitesse · `E` Lâcher l’ancre dans le port · `M` Carte complète · `F5` Sauvegarde rapide · `Esc` Journal de bord et sauvegardes |
| **Harbour Quay** | `A` / `D` ou clic sur le quai / la porte pour se déplacer · `E` Entrer dans le bâtiment / Monter à bord du navire · `1` Marché · `2` Taverne · `3` Guilde · `4` Chantier naval · `5` Sauvegardes · `Esc` Mettre les voiles |
| **Naval Battle** | `A` / `D` Barre · `W` / `S` Voiles complètes / à moitié · `Space` / Clic pour tirer une salve de canons · `B` Aborder et prendre le contrôle (`< 145 yds`) · `F` / `Esc` Rompre le contact |

## Structure du projet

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

## Sécurité et étendue des données

**Portlight Horizons** fonctionne **100 % hors ligne** en tant qu’application de bureau locale pour un seul joueur :

- **Données consultées :** Lit les ressources du projet inclus (`res://`) et écrit les emplacements de sauvegarde JSON locaux (`slot_1.json`–`slot_3.json`, `autosave.json` et `.bak` sauvegardes) exclusivement dans le répertoire d’application par utilisateur Godot (`user://saves/`).
- **Pas de télémétrie ni de transmission de données sur le réseau :** N’effectue aucune requête réseau, ne collecte aucune donnée analytique et ne gère aucun identifiant, portefeuille ou secret externe.
- Rapport complet et politique d’étendue : [SECURITY.md](SECURITY.md).

## Licence

Le code est publié sous licence [MIT](LICENSE) (`Copyright (c) 2026 mcp-tool-shop`). Les œuvres originales Salt Road, sous `assets/art/`, sont publiées sous licence **CC BY 4.0** (mention de la source : `mcp-tool-shop`).

---

<p align="center">
  Built by <a href="https://mcp-tool-shop.github.io/">MCP Tool Shop</a>
</p>
