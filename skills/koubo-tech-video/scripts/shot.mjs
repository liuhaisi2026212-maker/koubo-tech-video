// Screenshot a public news page for an evidence card (3200x1800, cookie/ads stripped).
// Needs playwright-core and a local Chrome:  npm i playwright-core   (in any scratch folder)
// Usage: node shot.mjs <out.png> <url> [chrome-path]
import { createRequire } from 'node:module';
const require = createRequire(process.cwd() + '/package.json');
const { chromium } = require('playwright-core');
const [, , out, url, chromePath] = process.argv;
const exe = chromePath || (process.platform === 'darwin'
  ? '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'
  : process.platform === 'win32' ? 'C:/Program Files/Google/Chrome/Application/chrome.exe' : '/usr/bin/google-chrome');
const b = await chromium.launch({ executablePath: exe, headless: true });
const p = await b.newPage({ viewport: { width: 1600, height: 900 }, deviceScaleFactor: 2 });
await p.goto(url, { waitUntil: 'domcontentloaded', timeout: 30000 });
await p.waitForTimeout(4000);
await p.evaluate(() => {
  for (const e of document.querySelectorAll('iframe,[id*="onetrust"],[class*="cookie"],[class*="Cookie"],[aria-label*="cookie" i],[class*="ad-unit"],[class*="newsletter" i]')) e.remove();
  window.scrollTo(0, 0);
});
await p.waitForTimeout(800);
await p.screenshot({ path: out });
console.log('ok', out, await p.title());
await b.close();
