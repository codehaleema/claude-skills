const { chromium } = require('playwright');
const fs = require('fs');
const bokeh = fs.readFileSync(process.argv[2]);
const jobs = JSON.parse(process.argv[3]);
(async () => {
  const browser = await chromium.launch();
  for (const j of jobs) {
    const ctx = await browser.newContext({ viewport: { width: j.vw, height: 900 }, deviceScaleFactor: j.dsf });
    const page = await ctx.newPage();
    await page.route('https://cdn.bokeh.org/**', r => r.fulfill({ status: 200, contentType: 'application/javascript', body: bokeh }));
    const blocked = [];
    page.on('requestfailed', r => blocked.push(r.url()));
    await page.goto('file://' + j.src, { waitUntil: 'load' });
    await page.waitForSelector('canvas', { timeout: 20000 });
    await page.waitForTimeout(1500);
    const el = await page.$('.bk-root .bk');            // the whole Bokeh plot (canvas + toolbar + legend)
    const box = await el.boundingBox();
    await el.screenshot({ path: j.out });
    console.log(JSON.stringify({ out: j.out, css_box: box, dsf: j.dsf, failed_requests: blocked }));
    await ctx.close();
  }
  await browser.close();
})().catch(e => { console.error(e); process.exit(1); });
