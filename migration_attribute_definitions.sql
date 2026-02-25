-- Migration: Dynamic taxonomy - attribute_definitions table
-- Run this in Supabase SQL Editor after the base schema
-- NO hard delete - uses soft delete (is_active = false)

-- ============================================
-- 1. CREATE attribute_definitions TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS attribute_definitions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    attribute_type TEXT NOT NULL,
    value TEXT NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Index for attribute_type lookups
CREATE INDEX IF NOT EXISTS idx_attribute_definitions_type ON attribute_definitions(attribute_type);

-- Unique constraint: one value per type (no duplicates)
CREATE UNIQUE INDEX IF NOT EXISTS idx_attribute_definitions_type_value 
ON attribute_definitions(attribute_type, value);

-- ============================================
-- 2. DROP product_attributes CHECK (allow dynamic types)
-- ============================================
ALTER TABLE product_attributes 
DROP CONSTRAINT IF EXISTS product_attributes_attribute_type_check;

-- ============================================
-- 3. SEED INITIAL VALUES (from existing taxonomy)
-- ============================================
INSERT INTO attribute_definitions (attribute_type, value, is_active) VALUES
-- product_type
('product_type', 'cap', true),
('product_type', 'snapback', true),
('product_type', 'baseball_cap', true),
('product_type', 'beanie', true),
('product_type', 'hat', true),
('product_type', 'bucket_hat', true),
('product_type', 'balaclava', true),
('product_type', 'headband', true),
('product_type', 't_shirt', true),
('product_type', 'long_sleeve_t_shirt', true),
('product_type', 'tank_top', true),
('product_type', 'cropped_top', true),
('product_type', 'polo_shirt', true),
('product_type', 'shirt', true),
('product_type', 'overshirt', true),
('product_type', 'hoodie', true),
('product_type', 'zip_hoodie', true),
('product_type', 'sweatshirt', true),
('product_type', 'crewneck', true),
('product_type', 'knitwear', true),
('product_type', 'pullover', true),
('product_type', 'cardigan', true),
('product_type', 'vest', true),
('product_type', 'jacket', true),
('product_type', 'coat', true),
('product_type', 'puffer_jacket', true),
('product_type', 'parka', true),
('product_type', 'anorak', true),
('product_type', 'windbreaker', true),
('product_type', 'denim_jacket', true),
('product_type', 'leather_jacket', true),
('product_type', 'bomber_jacket', true),
('product_type', 'blazer', true),
('product_type', 'jeans', true),
('product_type', 'pants', true),
('product_type', 'trousers', true),
('product_type', 'cargo_pants', true),
('product_type', 'chinos', true),
('product_type', 'sweatpants', true),
('product_type', 'track_pants', true),
('product_type', 'shorts', true),
('product_type', 'denim_shorts', true),
('product_type', 'skirt', true),
('product_type', 'dress', true),
('product_type', 'jumpsuit', true),
('product_type', 'overall', true),
('product_type', 'sneakers', true),
('product_type', 'shoes', true),
('product_type', 'boots', true),
('product_type', 'sandals', true),
('product_type', 'slides', true),
('product_type', 'loafers', true),
('product_type', 'backpack', true),
('product_type', 'bag', true),
('product_type', 'tote_bag', true),
('product_type', 'shoulder_bag', true),
('product_type', 'crossbody_bag', true),
('product_type', 'duffle_bag', true),
('product_type', 'ring', true),
('product_type', 'necklace', true),
('product_type', 'bracelet', true),
('product_type', 'earrings', true),
('product_type', 'chain', true),
('product_type', 'pendant', true),
('product_type', 'belt', true),
('product_type', 'wallet', true),
('product_type', 'sunglasses', true),
('product_type', 'watch', true),
('product_type', 'scarf', true),
('product_type', 'gloves', true),
('product_type', 'socks', true),
('product_type', 'apron', true),
('product_type', 'workwear_pants', true),
('product_type', 'protective_jacket', true),
('product_type', 'raincoat', true),
('product_type', 'poncho', true),
('product_type', 'other', true),
-- color
('color', 'black', true),
('color', 'dark_black', true),
('color', 'charcoal', true),
('color', 'grey', true),
('color', 'light_grey', true),
('color', 'white', true),
('color', 'off_white', true),
('color', 'cream', true),
('color', 'blue', true),
('color', 'light_blue', true),
('color', 'dark_blue', true),
('color', 'navy', true),
('color', 'denim_blue', true),
('color', 'brown', true),
('color', 'light_brown', true),
('color', 'dark_brown', true),
('color', 'beige', true),
('color', 'tan', true),
('color', 'camel', true),
('color', 'khaki', true),
('color', 'green', true),
('color', 'light_green', true),
('color', 'dark_green', true),
('color', 'olive', true),
('color', 'army_green', true),
('color', 'sage', true),
('color', 'red', true),
('color', 'dark_red', true),
('color', 'burgundy', true),
('color', 'maroon', true),
('color', 'pink', true),
('color', 'light_pink', true),
('color', 'yellow', true),
('color', 'mustard', true),
('color', 'orange', true),
('color', 'rust', true),
('color', 'purple', true),
('color', 'lavender', true),
('color', 'violet', true),
('color', 'multicolor', true),
('color', 'washed', true),
('color', 'faded', true),
('color', 'tie_dye', true),
('color', 'unknown', true),
-- pattern
('pattern', 'plain', true),
('pattern', 'striped', true),
('pattern', 'pinstripe', true),
('pattern', 'checkered', true),
('pattern', 'plaid', true),
('pattern', 'grid', true),
('pattern', 'polka_dot', true),
('pattern', 'argyle', true),
('pattern', 'camouflage', true),
('pattern', 'tie_dye', true),
('pattern', 'marble', true),
('pattern', 'washed', true),
('pattern', 'acid_wash', true),
('pattern', 'faded', true),
('pattern', 'distressed', true),
('pattern', 'ribbed', true),
('pattern', 'waffle', true),
('pattern', 'cable_knit', true),
('pattern', 'mesh', true),
('pattern', 'quilted', true),
('pattern', 'animal_print', true),
('pattern', 'leopard', true),
('pattern', 'zebra', true),
('pattern', 'snake', true),
('pattern', 'floral', true),
('pattern', 'paisley', true),
('pattern', 'abstract', true),
('pattern', 'patchwork', true),
('pattern', 'multicolor', true),
('pattern', 'gradient', true),
('pattern', 'unknown', true),
-- graphic_type
('graphic_type', 'none', true),
('graphic_type', 'logo', true),
('graphic_type', 'wordmark', true),
('graphic_type', 'monogram', true),
('graphic_type', 'text', true),
('graphic_type', 'slogan', true),
('graphic_type', 'typography', true),
('graphic_type', 'illustration', true),
('graphic_type', 'drawing', true),
('graphic_type', 'artwork', true),
('graphic_type', 'character', true),
('graphic_type', 'photo_print', true),
('graphic_type', 'collage', true),
('graphic_type', 'embroidery', true),
('graphic_type', 'patch', true),
('graphic_type', 'applique', true),
('graphic_type', 'print_all_over', true),
('graphic_type', 'jacquard', true),
('graphic_type', 'woven_graphic', true),
('graphic_type', 'mixed', true),
('graphic_type', 'unknown', true)
ON CONFLICT (attribute_type, value) DO NOTHING;

-- ============================================
-- 4. NOTES
-- ============================================
-- After running this migration:
-- - attribute_definitions holds the taxonomy (source of truth)
-- - AI service fetches from this table before each classification
-- - New attribute types (fit, texture, etc.) can be added via Categories UI
-- - product_attributes.attribute_type CHECK removed - any type is allowed
