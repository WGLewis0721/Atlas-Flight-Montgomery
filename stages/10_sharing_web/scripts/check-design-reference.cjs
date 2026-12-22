const assert = require('node:assert/strict');
const path = require('node:path');
const { pathToFileURL } = require('node:url');
const { chromium } = require(process.env.ATLAS_PLAYWRIGHT || 'playwright');

async function main() {
  const reference = path.resolve(__dirname, '../../../shared/design/golden_screens.html');
  const browser = await chromium.launch({
    executablePath: process.env.ATLAS_BROWSER || undefined,
  });
  try {
    const page = await browser.newPage({ viewport: { width: 1280, height: 800 } });
    const failedRequests = [];
    page.on('requestfailed', (request) => failedRequests.push(request.url()));
    await page.goto(pathToFileURL(reference).href);
    assert.match(await page.title(), /Atlas Flight/);
    assert.equal(
      await page.getByRole('heading', { level: 1 }).textContent(),
      'Every city has a story. Take flight.',
    );
    assert.deepEqual(failedRequests, []);
    console.log(`Atlas design reference rendered in Chromium ${browser.version()}`);
  } finally {
    await browser.close();
  }
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
