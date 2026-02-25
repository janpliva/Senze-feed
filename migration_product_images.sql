-- Migration: Add product_images support and product_url
-- Run this in Supabase SQL Editor after the base schema

-- ============================================
-- 1. ADD product_url TO products TABLE
-- ============================================
ALTER TABLE products 
ADD COLUMN IF NOT EXISTS product_url TEXT;

-- Index for product_url lookups
CREATE INDEX IF NOT EXISTS idx_products_product_url ON products(product_url);

-- ============================================
-- 2. UPDATE product_images TABLE
-- ============================================
-- Drop old product_images if exists (it was just a placeholder)
DROP TABLE IF EXISTS product_images CASCADE;

-- Create new product_images table with proper structure
CREATE TABLE product_images (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    product_id UUID NOT NULL REFERENCES products(id) ON DELETE CASCADE,
    image_url TEXT NOT NULL,
    position INTEGER NOT NULL DEFAULT 0,
    is_primary BOOLEAN NOT NULL DEFAULT false,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    -- Ensure unique image per product
    UNIQUE(product_id, image_url)
);

-- Indexes for product_images
CREATE INDEX IF NOT EXISTS idx_product_images_product_id ON product_images(product_id);
CREATE INDEX IF NOT EXISTS idx_product_images_position ON product_images(position);
CREATE INDEX IF NOT EXISTS idx_product_images_is_primary ON product_images(is_primary);

-- Partial unique index to ensure only one primary image per product
CREATE UNIQUE INDEX IF NOT EXISTS idx_product_images_one_primary 
ON product_images(product_id) 
WHERE is_primary = true;

-- Trigger for updated_at
CREATE TRIGGER update_product_images_updated_at
    BEFORE UPDATE ON product_images
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- ============================================
-- 3. MIGRATION NOTES
-- ============================================
-- After running this migration:
-- - Existing products will have NULL product_url (can be updated manually or via ingest)
-- - Existing products will have no product_images (will be populated on next ingest)
-- - New ingests will populate both product_url and product_images
