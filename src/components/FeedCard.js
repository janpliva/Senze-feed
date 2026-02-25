/**
 * Jedna položka feedu – pouze obrázek, klik → product page.
 */

import { navigateTo } from '../router.js';

export function createFeedCard(item) {
  const a = document.createElement('a');
  a.href = `/product/${encodeURIComponent(item.id)}`;
  a.className = 'feed-card';
  a.setAttribute('data-product-id', item.id);

  const img = document.createElement('img');
  img.src = item.primary_image_url;
  img.alt = '';
  img.loading = 'lazy';

  a.appendChild(img);

  a.addEventListener('click', (e) => {
    e.preventDefault();
    navigateTo(a.getAttribute('href'));
  });

  return a;
}
