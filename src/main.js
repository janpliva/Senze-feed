/**
 * Entry + render podle route.
 * Připraven na přidání dalších stránek a auth.
 */

import { getRoute } from './router.js';
import { renderFeedPage } from './pages/FeedPage.js';
import { renderProductPage } from './pages/ProductPage.js';

const appEl = document.getElementById('app');

function render() {
  const route = getRoute();
  appEl.innerHTML = '';

  if (route.name === 'feed') {
    renderFeedPage(appEl);
    return;
  }

  if (route.name === 'product' && route.id) {
    renderProductPage(appEl, route.id);
    return;
  }

  renderFeedPage(appEl);
}

window.addEventListener('popstate', render);

render();
