-- Migration: Add width, height, aspect_ratio to product_images
-- Run this in Supabase SQL Editor
-- Stores original image proportions for Product page and future feed

-- ============================================
-- 1. ADD DIMENSION COLUMNS TO product_images
-- ============================================
ALTER TABLE product_images 
ADD COLUMN IF NOT EXISTS width INTEGER,
ADD COLUMN IF NOT EXISTS height INTEGER,
ADD COLUMN IF NOT EXISTS aspect_ratio NUMERIC(6, 4);

-- Index for filtering by dimensions (future feed)
CREATE INDEX IF NOT EXISTS idx_product_images_width ON product_images(width);
CREATE INDEX IF NOT EXISTS idx_product_images_aspect_ratio ON product_images(aspect_ratio);

-- ============================================
-- 2. NOTES
-- ============================================
-- aspect_ratio = height / width (e.g. 1.5 for portrait, 0.667 for landscape)
-- NULL values allowed for existing images (will be populated on next ingest)
