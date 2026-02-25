/**
 * API vrstva – pouze komunikace s Supabase.
 * Feed vrací jen id + primary_image_url. Product detail vše potřebné bez AI/metadat.
 */

import { createClient } from '@supabase/supabase-js';

const supabaseUrl = import.meta.env.VITE_SUPABASE_URL;
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY;

if (!supabaseUrl || !supabaseAnonKey) {
  console.warn('Senze: chybí VITE_SUPABASE_URL nebo VITE_SUPABASE_ANON_KEY v .env');
}

export const supabase = createClient(supabaseUrl || '', supabaseAnonKey || '');

const FEED_PAGE_SIZE = 20;
const FEED_PAGE_SIZE_NEXT = 15;

/**
 * GET /api/feed (logický kontrakt)
 * Vrací pouze: id, primary_image_url.
 * Cursor-based pagination: cursor = id posledního produktu, další batch má id > cursor.
 * První load: 20 položek, další batche: 15.
 */
export async function getFeed(cursor = null) {
  const limit = cursor === null ? FEED_PAGE_SIZE : FEED_PAGE_SIZE_NEXT;
  let query = supabase
    .from('products')
    .select('id, primary_image_url')
    .not('primary_image_url', 'is', null)
    .order('id', { ascending: true })
    .limit(limit);

  if (cursor != null) {
    query = query.gt('id', cursor);
  }

  const { data, error } = await query;

  if (error) {
    console.error('getFeed error', error);
    throw error;
  }

  const items = data || [];
  const nextCursor = items.length === limit ? items[items.length - 1].id : null;

  return { items, nextCursor };
}

/**
 * Načte jeden produkt pro detail stránky.
 * products: id, title, primary_image_url, price, product_url.
 * brands: name (join přes products.brand_id).
 * product_images: image_url, position (tabulka product_images, join přes product_id).
 * Vrací sjednocený tvar: brand_name, product_images = pole URL seřazené podle position.
 */
export async function getProduct(id) {
  const { data, error } = await supabase
    .from('products')
    .select(
      'id, title, primary_image_url, price, product_url, brands(name), product_images(image_url, position)'
    )
    .eq('id', id)
    .order('position', { foreignTable: 'product_images', ascending: true })
    .single();

  if (error) {
    console.error('getProduct error', error);
    throw error;
  }

  const brandRow = data.brands;
  const brandName =
    brandRow == null
      ? null
      : Array.isArray(brandRow)
        ? brandRow[0]?.name ?? null
        : brandRow.name ?? null;
  const rawImages = Array.isArray(data.product_images) ? data.product_images : [];
  const productImages = rawImages
    .filter((row) => row?.image_url)
    .sort((a, b) => (a.position ?? 0) - (b.position ?? 0))
    .map((row) => row.image_url);

  return {
    id: data.id,
    title: data.title,
    primary_image_url: data.primary_image_url,
    price: data.price,
    product_url: data.product_url,
    brand_name: brandName,
    product_images: productImages,
  };
}
