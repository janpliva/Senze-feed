/**
 * Product page – hlavní obrázek, galerie, název, značka, cena, Buy.
 */

import './ProductPage.css';
import { getProduct } from '../services/api.js';
import { navigateTo } from '../router.js';

function formatPrice(price) {
  if (price == null || price === '') return '';
  const n = Number(price);
  if (Number.isNaN(n)) return String(price);
  return new Intl.NumberFormat('cs-CZ', {
    style: 'currency',
    currency: 'CZK',
    maximumFractionDigits: 0,
  }).format(n);
}

export function renderProductPage(container, productId) {
  container.innerHTML = '';
  container.className = 'product-page';

  const wrap = document.createElement('div');
  wrap.className = 'product-page-wrap';
  container.appendChild(wrap);

  const back = document.createElement('button');
  back.type = 'button';
  back.className = 'product-back';
  back.textContent = '← Zpět na feed';
  back.addEventListener('click', () => navigateTo('/'));
  wrap.appendChild(back);

  const content = document.createElement('div');
  content.className = 'product-content';
  wrap.appendChild(content);

  const loading = document.createElement('p');
  loading.className = 'product-loading';
  loading.textContent = 'Načítám…';
  content.appendChild(loading);

  getProduct(productId)
    .then((product) => {
      loading.remove();

      const mainImgWrap = document.createElement('div');
      mainImgWrap.className = 'product-main-image';
      const mainImg = document.createElement('img');
      mainImg.src = product.primary_image_url || '';
      mainImg.alt = product.title || '';
      mainImg.loading = 'eager';
      mainImgWrap.appendChild(mainImg);
      content.appendChild(mainImgWrap);

      const extraUrls = Array.isArray(product.product_images) ? product.product_images.filter(Boolean) : [];
      if (extraUrls.length > 0) {
        const gallery = document.createElement('div');
        gallery.className = 'product-gallery';
        const scroll = document.createElement('div');
        scroll.className = 'product-gallery-scroll';
        extraUrls.forEach((url) => {
          const img = document.createElement('img');
          img.src = url;
          img.alt = '';
          img.loading = 'lazy';
          scroll.appendChild(img);
        });
        gallery.appendChild(scroll);
        content.appendChild(gallery);
      }

      const info = document.createElement('div');
      info.className = 'product-info';
      if (product.brand_name) {
        const brand = document.createElement('p');
        brand.className = 'product-brand';
        brand.textContent = product.brand_name;
        info.appendChild(brand);
      }
      if (product.title) {
        const title = document.createElement('h1');
        title.className = 'product-title';
        title.textContent = product.title;
        info.appendChild(title);
      }
      if (product.price != null && product.price !== '') {
        const priceEl = document.createElement('p');
        priceEl.className = 'product-price';
        priceEl.textContent = formatPrice(product.price);
        info.appendChild(priceEl);
      }

      if (product.product_url) {
        const buy = document.createElement('a');
        buy.href = product.product_url;
        buy.target = '_blank';
        buy.rel = 'noopener noreferrer';
        buy.className = 'product-buy';
        buy.textContent = 'Buy';
        buy.addEventListener('click', (e) => {
          e.preventDefault();
          window.open(product.product_url, '_blank', 'noopener,noreferrer');
        });
        info.appendChild(buy);
      }

      content.appendChild(info);
    })
    .catch((err) => {
      loading.remove();
      const errEl = document.createElement('p');
      errEl.className = 'product-error';
      errEl.textContent = 'Produkt se nepodařilo načíst.';
      content.appendChild(errEl);
      console.error(err);
    });
}
