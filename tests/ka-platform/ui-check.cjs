async page => {
  const {base, dir} = __QA_CONFIG__;
  const origin = new URL(base).origin;
  const errors = [], metrics = [];
  let width, stage, expectedFailure = false;
  const check = (ok, label) => { if (!ok) throw new Error(label); };
  const screenshot = name => page.screenshot({path: dir + '/' + width + '-' + name + '.png'});
  const focused = locator => locator.evaluate(el => el === document.activeElement);
  page.setDefaultTimeout(60000);
  const context = page.context();
  await context.routeWebSocket('**/*', socket => socket.close());
  await context.route('**/*', route => {
    const url = new URL(route.request().url());
    if (url.origin !== origin) return route.abort();
    if (expectedFailure && url.searchParams.get('action') === 'ioblog_live_search') {
      return route.fulfill({status: 503, body: ''});
    }
    return route.continue();
  });
  page.on('pageerror', e => errors.push(e.message));
  page.on('console', msg => {
    if (msg.type() === 'error' && !(expectedFailure && msg.text().includes('503'))) errors.push(msg.text());
  });
  page.on('response', r => {
    if (r.status() >= 400 && !(expectedFailure && r.status() === 503 &&
      new URL(r.url()).searchParams.get('action') === 'ioblog_live_search')) errors.push(r.status() + ' ' + new URL(r.url()).pathname);
  });
  const measure = async name => {
    const perf = await page.evaluate(() => {
      const nav = performance.getEntriesByType('navigation')[0];
      return {domMs: nav.domContentLoadedEventEnd, loadMs: nav.loadEventEnd,
        ttfbMs: nav.responseStart - nav.requestStart, resources: performance.getEntriesByType('resource').length,
        overflowPx: document.documentElement.scrollWidth - innerWidth};
    });
    metrics.push({width, name, ...perf});
    check(perf.loadMs > 0 && perf.overflowPx <= 1, name + ': ' + JSON.stringify(perf));
  };
  try {
    for (width of [360, 390, 768, 1440]) {
      stage = 'home';
      await page.setViewportSize({width, height: width < 768 ? 844 : 960});
      const response = await page.goto(base, {waitUntil: 'load'});
      check(response && response.ok() && new URL(page.url()).origin === origin, 'Home navigation');
      const consent = page.locator('[data-consent-notice]');
      if (await consent.isVisible()) {
        await screenshot('consent');
        await page.locator('[data-consent-save="essential"]').click();
        check(!await consent.isVisible(), 'Essential consent choice did not close notice');
      }
      const card = page.locator('.io-card__title a:visible').first();
      await card.waitFor();
      const title = (await card.innerText()).trim();
      const href = await card.evaluate(a => a.href);
      await measure(stage);
      await screenshot(stage);
      const toggle = page.locator('.io-menu-toggle');
      if (width <= 768) {
        stage = 'menu';
        await toggle.press('Enter');
        const menu = page.locator('#io-mobile-navigation');
        await menu.waitFor();
        check(await toggle.getAttribute('aria-expanded') === 'true', 'Menu aria-expanded');
        await screenshot(stage);
        await page.keyboard.press('Escape');
        check(!await menu.isVisible() && await focused(toggle) && await toggle.getAttribute('aria-expanded') === 'false', 'Menu close/focus');
      }
      stage = 'search';
      let opener = page.locator('.io-search-open:visible').first();
      let restore = opener;
      if (!await opener.count()) {
        await toggle.press('Enter');
        opener = page.locator('#io-mobile-navigation .io-search-open');
        restore = toggle;
      }
      await opener.press('Enter');
      const input = page.locator('.io-search-form__input');
      check(await focused(input), 'Search initial focus');
      await page.keyboard.press('Tab');
      check(await page.evaluate(() => !!document.activeElement.closest('.io-search-modal')), 'Focus escaped search');
      const start = Date.now();
      await input.fill(title);
      const result = page.locator('.io-search-results a').filter({hasText: title}).first();
      await result.waitFor();
      check(await result.evaluate(a => a.href) === href, 'Unexpected result URL');
      metrics.push({width, name: stage, resultMs: Date.now() - start});
      await screenshot(stage);
      if (width === 360) {
        stage = 'search-error';
        expectedFailure = true;
        await input.fill(title + ' QA');
        await page.waitForFunction(() => document.querySelector('.io-search-status').textContent === window.ioblogSearch.labels.error);
        await screenshot(stage);
        expectedFailure = false;
      }
      await page.keyboard.press('Escape');
      check(!await input.isVisible() && await focused(restore), 'Search close/focus');
      stage = 'article';
      await card.click();
      await page.waitForURL(href, {waitUntil: 'load'});
      await page.locator('.entry-content').waitFor();
      check((await page.locator('h1').first().innerText()).trim() === title, 'Article title');
      await measure(stage);
      await screenshot(stage);
      check(!errors.length, errors.join('; '));
    }
    return {status: 'IOBLOG_UI_PASS', metrics};
  } catch (error) {
    await screenshot('FAILED-' + stage).catch(() => {});
    throw new Error(JSON.stringify({width, stage, error: String(error), errors, metrics}));
  }
}
