import test from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const SITE_DIR = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');

test('landing page uses focusable CodeCardGrid and Starlight config wires keyboard-focusable scrollables', () => {
  const codeCard = fs.readFileSync(path.join(SITE_DIR, 'src/components/CodeCardGrid.astro'), 'utf8');
  assert.match(codeCard, /\bmin-w-0\b/);
  assert.match(codeCard, /<pre[\s\S]*?\btabindex="0"/);
  assert.match(codeCard, /focus-visible:ring-2/);

  const indexPage = fs.readFileSync(path.join(SITE_DIR, 'src/pages/index.astro'), 'utf8');
  assert.match(indexPage, /import CodeCardGrid from '\.\.\/components\/CodeCardGrid\.astro'/);

  const astroConfig = fs.readFileSync(path.join(SITE_DIR, 'astro.config.mjs'), 'utf8');
  assert.match(astroConfig, /\.sl-markdown-content table, \.sl-markdown-content pre/);
  assert.match(astroConfig, /setAttribute\('tabindex', '0'\)/);
  assert.doesNotMatch(astroConfig, /rehypePlugins/);

  const starlightCss = fs.readFileSync(path.join(SITE_DIR, 'src/styles/starlight-custom.css'), 'utf8');
  assert.match(starlightCss, /\.sl-markdown-content table:focus-visible/);
  assert.match(starlightCss, /\.sl-markdown-content pre:focus-visible/);
});
