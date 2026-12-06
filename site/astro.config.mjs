// @ts-check
import { defineConfig } from 'astro/config';
import starlight from '@astrojs/starlight';
import tailwindcss from '@tailwindcss/vite';

// https://astro.build/config
export default defineConfig({
  site: 'https://mcp-tool-shop-org.github.io',
  base: '/portlight-horizons',
  integrations: [
    starlight({
      title: 'Portlight Horizons',
      description: 'Age-of-Sail 2.5D maritime trading, exploration, and naval combat RPG in Godot 4.7',
      disable404Route: true,
      logo: {
        src: './src/assets/logo.png',
        alt: 'Portlight Horizons',
        href: '/portlight-horizons/',
        replacesTitle: false,
      },
      social: [
        { icon: 'github', label: 'GitHub', href: 'https://github.com/mcp-tool-shop-org/portlight-horizons' },
      ],
      sidebar: [
        {
          label: 'Handbook',
          items: [
            'handbook',
            'handbook/getting-started',
            'handbook/captains-and-mates',
            'handbook/navigation-and-trade',
            'handbook/harbours-and-combat',
            'handbook/world-atlas',
            'handbook/trade-and-ships',
            'handbook/discoveries-and-corsairs',
            'handbook/architecture-and-security',
          ],
        },
      ],
      customCss: ['./src/styles/starlight-custom.css'],
    }),
  ],
  vite: {
    plugins: [tailwindcss()],
  },
});
