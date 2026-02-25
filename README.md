# Senze MVP

Vizuální fashion discovery feed (Pinterest-like).  
Feed stránka + Product detail, bez auth a personalizace.

## Setup

```bash
npm install
cp .env.example .env
# Doplň VITE_SUPABASE_URL a VITE_SUPABASE_ANON_KEY
npm run dev
```

## Struktura projektu

```
src/
  components/     # UI komponenty (FeedCard)
  pages/          # Stránky (FeedPage, ProductPage)
  services/       # API – Supabase (getFeed, getProduct)
  state/          # Jednoduchý store (feed cursor, items, loading)
  styles/         # Globální CSS
  router.js       # Routing (History API)
  main.js         # Entry, render podle route
```

## Supabase

Očekávaná tabulka: `products`  
Sloupce: `id`, `title`, `primary_image_url`, `product_images` (pole URL), `brand_name`, `price`, `product_url`.  
Názvy sloupců lze upravit v `src/services/api.js`.
