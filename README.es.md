<p align="center">
  <a href="README.ja.md">日本語</a> | <a href="README.zh.md">中文</a> | <a href="README.md">English</a> | <a href="README.fr.md">Français</a> | <a href="README.hi.md">हिन्दी</a> | <a href="README.it.md">Italiano</a> | <a href="README.pt-BR.md">Português (BR)</a>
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

**Portlight Horizons** es un juego de rol marítimo de la era de la navegación a vela en 2.5D, que combina comercio, exploración y combates navales, y que ha sido creado con **Godot 4.7**. Se inspira en *Uncharted Waters: New Horizons* y presenta una estética de gouache de principios de la época moderna **Salt Road**.

Elige a uno de los seis capitanes marineros, ajusta tus velas para aprovechar los vientos y las corrientes oceánicas, y navega por un mar abierto de 24.576 por 18.432 unidades, comercia con dieciocho productos que reaccionan a las fluctuaciones del mercado en veinte puertos costeros pintados a mano, descubre quince lugares ocultos, recluta oficiales especializados en tabernas iluminadas con faroles y lucha en duelos de abordaje contra corsarios rivales, teniendo en cuenta la dirección del viento.

## Inicio rápido

### Requisitos
- **Godot Engine 4.7+** (versión estándar de GDScript: Windows, Linux o macOS)

### Ejecutar en Windows
Haz doble clic en `play.cmd` desde una copia clonada (utiliza la instalación estándar de WinGet Godot 4.7) o inícialo directamente con cualquier binario de Godot 4.7:

```powershell
godot --path .
```

### Ejecutar la verificación en modo "headless"
```bash
GODOT_BIN=godot bash scripts/verify.sh
```

## Características principales

- **Seis capitanes jugables:** Comienza el juego como **Lorenzo Conti** (*Porto Novo*, bergantín mercante), **Mateo Vale** (*Silva Bay*, goleta rápida), **Henrik Lind** (*Stormwall*, bergantín mercante), **Tariq Al-Mansur** (*Al-Manar*, galeón mercante), **Vasco Duarte** (*Palm Cove*, goleta costera) o **Ernst Vermeer** (*Jade Port*, goleta rápida); cada uno tiene sus propias aguas de origen, barco inicial, tesorería y modificadores de carrera.

- **Mar abierto de 24.576 por 18.432 unidades:** Cinco regiones oceánicas (Mediterráneo, Atlántico Norte, África Occidental, Indias Orientales, Mares del Sur), veinte puertos costeros verificados y accesibles mediante el método de relleno, curvas de velocidad polares según el punto de navegación, cinturones de vientos de Hadley y monzón, cuatro rutas de corrientes oceánicas, cinco células de tormentas ciclónicas en movimiento, rutas de navegación mercante, corsarios en busca de presas y un mapa del mundo con niebla que cubre la pantalla.

- **Economía con 18 productos y contratos de gremio:** Precios unitarios `quote_buy` y `quote_sell` por puerto (sin posibilidad de arbitraje de compra/venta), lotes de carga FIFO, contratos de entrega temporizados del Gremio Mercantil, cuatro clases de casco (goleta costera, goleta rápida, bergantín mercante, galeón mercante) con mejoras de astilleros en cuanto a capacidad de carga, cabinas y cañones, y pistas de comercio, descubrimiento y fama naval.

- **Descubrimientos en un mundo inexplorado:** Explora las costas inexploradas, las crestas volcánicas, los arrecifes y las ruinas con tu catalejo para registrar quince descubrimientos mundiales y vender tus hallazgos a los cartógrafos del gremio a cambio de plata y patrocinio.

- **20 puertos 2.5D pintados y oficiales especializados:** Desembarca en veinte panoramas Salt Road a medida con muelles de piedra en perspectiva calibrada, agua animada y iluminación crepuscular o nocturna para visitar el **Mercado**, la **Taberna del Puerto**, el **Gremio Mercantil** y el **Astillero Principal**.

- **Duelos navales tácticos en 2.5D:** Maniobra para obtener la ventaja contra los corsarios rivales (**Scarlet Ana**, **Sergeant Kruze**, **Typhoon Mei**, **Old Coral**), dispara con los cañones de babor y estribor, aborda y captura, y reclama la plata y la carga como premio.

- **Guardados atómicos en 3 ranuras:** Tres ranuras manuales más guardados automáticos al atracar en el puerto (`user://saves/`), respaldados por una rotación de `.tmp` a `.bak` y un estado de niebla comprimido con DEFLATE.

## Controles

| Modo | Controles |
|------|----------|
| **World Sea** | `WASD` / Flechas / Haz clic en el mar para dirigir · Rueda del ratón para hacer zoom · `Space` Arrecife / Ancla · `Q` Catalejos · `R` Raciones a la mitad · `Tab` `1x` / `2x` / `3x` velocidad · `E` Lanza el ancla en el puerto · `M` Atlas completo · `F5` Guardado rápido · `Esc` Registro de viaje y guardados |
| **Harbour Quay** | `A` / `D` o haz clic en el muelle / puerta para caminar · `E` Entra en el edificio / aborda el barco · `1` Mercado · `2` Taberna · `3` Gremio · `4` Astillero · `5` Guardados · `Esc` Levanta el ancla |
| **Naval Battle** | `A` / `D` Timón · `W` / `S` Velas completas / a la mitad · `Space` / Haz clic para disparar con los cañones · `B` Aborda (`< 145 yds`) · `F` / `Esc` Rompe el contacto |

## Diseño del proyecto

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

## Seguridad y alcance de los datos

**Portlight Horizons** se ejecuta **100% sin conexión** como una aplicación de escritorio local para un solo jugador:

- **Datos accedidos:** Lee los recursos del proyecto incluidos (`res://`) y escribe las ranuras de guardado JSON locales (`slot_1.json`–`slot_3.json`, `autosave.json` y `.bak`) exclusivamente dentro del directorio de la aplicación por usuario (`user://saves/`) de Godot.
- **Sin telemetría ni transferencia de datos a la red:** No realiza ninguna solicitud de red, no recopila ningún dato analítico y no gestiona ninguna credencial, billetera ni secreto externo.
- Informe completo y política de alcance: [SECURITY.md](SECURITY.md).

## Licencia

El código se distribuye bajo la licencia [MIT](LICENSE) (`Copyright (c) 2026 mcp-tool-shop`). La obra de arte original Salt Road, bajo `assets/art/`, se distribuye bajo la licencia **CC BY 4.0** (atribución: `mcp-tool-shop`).

---

<p align="center">
  Built by <a href="https://mcp-tool-shop.github.io/">MCP Tool Shop</a>
</p>
