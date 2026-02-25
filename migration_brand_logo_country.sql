-- Migration: Add logo_url and country to brands
-- Non-destructive: only adds nullable columns. No default values.
-- Run this in Supabase SQL Editor.

ALTER TABLE brands
  ADD COLUMN IF NOT EXISTS logo_url TEXT,
  ADD COLUMN IF NOT EXISTS country TEXT;

-- ============================================
-- STORAGE BUCKET (create in Dashboard, not SQL)
-- ============================================
-- In Supabase Dashboard: Storage → New bucket → Name: brand-logos → Public: ON
-- Path for files: brand-logos/{brand_id}.{ext}

-- ============================================
-- ČISTÝ SQL BLOK PRO RUČNÍ SPUŠTĚNÍ V SUPABASE (zkopíruj níže)
-- ============================================
-- ALTER TABLE brands
--   ADD COLUMN IF NOT EXISTS logo_url TEXT,
--   ADD COLUMN IF NOT EXISTS country TEXT;
