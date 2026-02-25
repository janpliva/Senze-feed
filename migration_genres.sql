-- Migration: Genres system
-- Run this in Supabase SQL Editor

-- ============================================
-- 1. CREATE genres TABLE
-- ============================================
CREATE TABLE IF NOT EXISTS genres (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,
    slug TEXT NOT NULL UNIQUE,
    is_active BOOLEAN NOT NULL DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_genres_slug ON genres(slug);
CREATE INDEX IF NOT EXISTS idx_genres_is_active ON genres(is_active);

-- updated_at trigger
CREATE TRIGGER update_genres_updated_at
    BEFORE UPDATE ON genres
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- ============================================
-- 2. ADD GENRE COLUMNS TO brands
-- ============================================
ALTER TABLE brands 
ADD COLUMN IF NOT EXISTS primary_genre_id UUID REFERENCES genres(id),
ADD COLUMN IF NOT EXISTS secondary_genre_id UUID REFERENCES genres(id);

CREATE INDEX IF NOT EXISTS idx_brands_primary_genre ON brands(primary_genre_id);
CREATE INDEX IF NOT EXISTS idx_brands_secondary_genre ON brands(secondary_genre_id);

-- ============================================
-- 3. SEED DEFAULT GENRE (so first brand can be created)
-- ============================================
INSERT INTO genres (name, slug, is_active) 
VALUES ('Fashion', 'fashion', true)
ON CONFLICT (slug) DO NOTHING;
