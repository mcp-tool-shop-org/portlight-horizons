import type { SiteConfig } from '@mcptoolshop/site-theme';

export const config: SiteConfig = {
  title: 'Portlight Horizons',
  description: 'Age-of-Sail 2.5D maritime trading, exploration, and naval combat RPG in Godot 4.7, painted in the early-modern Salt Road gouache aesthetic.',
  logoBadge: 'PH',
  brandName: 'Portlight Horizons',
  repoUrl: 'https://github.com/mcp-tool-shop-org/portlight-horizons',
  footerText: 'MIT Licensed (Code) · CC BY 4.0 (Salt Road Art) — built by <a href="https://mcp-tool-shop.github.io/" style="color:var(--color-muted);text-decoration:underline">mcp-tool-shop</a>',

  hero: {
    badge: 'Godot 4.7 · v0.1.0.0.0',
    headline: 'Trade · Sail · Prosper',
    headlineAccent: 'across five painted oceans.',
    description: 'An Age-of-Sail 2.5D maritime RPG inspired by Uncharted Waters: New Horizons. Command six captains, trim canvas to trade winds and ocean currents across a 24,576 × 18,432 open sea, trade 18 reacting commodities in 20 painted Salt Road harbours, chart 15 uncharted wonders, and fight wind-aware broadside duels.',
    primaryCta: { href: 'https://github.com/mcp-tool-shop-org/portlight-horizons', label: 'View on GitHub' },
    secondaryCta: { href: 'handbook/', label: 'Read the Handbook' },
    previews: [
      { label: 'Clone', code: 'git clone https://github.com/mcp-tool-shop-org/portlight-horizons.git' },
      { label: 'Play (Godot 4.7+)', code: 'cd portlight-horizons && godot --path .' },
      { label: 'Verify', code: 'GODOT_BIN=godot bash scripts/verify.sh' },
    ],
  },

  sections: [
    {
      kind: 'features',
      id: 'features',
      title: 'Built Like a Classic Maritime Voyage RPG',
      subtitle: 'Real wind physics, reacting port markets, bespoke gouache harbours, and zero arbitrage exploits.',
      features: [
        {
          title: 'Six Playable Captains',
          desc: 'Sail as Lorenzo Conti (Porto Novo), Mateo Vale (Silva Bay), Henrik Lind (Stormwall), Tariq Al-Mansur (Al-Manar), Vasco Duarte (Palm Cove), or Ernst Vermeer (Jade Port).',
        },
        {
          title: '24,576 × 18,432 Living World Sea',
          desc: 'Polar point-of-sail speed curves, Hadley and monsoon wind belts, four ocean current highways, five moving cyclonic storms, and parchment Fog of War.',
        },
        {
          title: 'Fair 18-Good Market Economy',
          desc: 'Monotonic unit-by-unit quote_buy and quote_sell pricing eliminates same-port buy/sell arbitrage, paired with FIFO cargo lots and timed Guild charters.',
        },
        {
          title: '20 Bespoke Painted Harbours',
          desc: 'Walk calibrated 2.5D perspective stone quays across twenty unique Salt Road waterfront paintings — from Mediterranean hoist cranes to East Indies porcelain kilns.',
        },
        {
          title: '15 Uncharted Discoveries & 6 Mates',
          desc: 'Sweep remote coastlines with your Spyglass [Q] to sell discoveries to Guild cartographers, and recruit specialist shipboard officers in dockside taverns.',
        },
        {
          title: 'Wind-Aware 2.5D Naval Duels',
          desc: 'Maneuver for the weather gage against rival corsairs, unleash port and starboard broadside volleys, or close under 145 yards to grapple and board.',
        },
      ],
    },
    {
      kind: 'code-cards',
      id: 'usage',
      title: 'Quick Start & Verification',
      cards: [
        {
          title: 'Launch on Desktop (Godot 4.7+)',
          code: 'git clone https://github.com/mcp-tool-shop-org/portlight-horizons.git\ncd portlight-horizons\n# Windows shortcut:\n.\\play.cmd\n# Cross-platform CLI:\ngodot --path .',
        },
        {
          title: 'Headless World & Economy Gate',
          code: 'GODOT_BIN=godot bash scripts/verify.sh\n# HORIZONS_VERIFY_M2 world=24576x18432 ports=20/20 discoveries=15/15 goods=18 arb_safe=true contract=true save=true status=PASS',
        },
      ],
    },
  ],
};
