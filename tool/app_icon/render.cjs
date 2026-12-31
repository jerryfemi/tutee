// Turns the SVG drawings in this folder into the PNGs that
// flutter_launcher_icons reads. Needs Node with Playwright:
//   node tool/app_icon/render.cjs
const fs = require('fs');
const path = require('path');
const { chromium } = require('playwright');

(async () => {
  const browser = await chromium.launch();
  const page = await browser.newPage({ viewport: { width: 1024, height: 1024 } });
  for (const file of fs.readdirSync(__dirname).filter((f) => f.endsWith('.svg'))) {
    const svg = fs.readFileSync(path.join(__dirname, file), 'utf8');
    await page.setContent(`<style>body{margin:0}svg{display:block}</style>${svg}`);
    await page.screenshot({
      path: path.join(__dirname, file.replace('.svg', '.png')),
      omitBackground: true,
    });
  }
  await browser.close();
})();
