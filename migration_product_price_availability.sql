-- Migration: Add price, availability and description to products
-- Non-destructive: only adds columns. Run in Supabase SQL Editor after schema.

ALTER TABLE products
  ADD COLUMN IF NOT EXISTS price NUMERIC,
  ADD COLUMN IF NOT EXISTS currency TEXT,
  ADD COLUMN IF NOT EXISTS compare_at_price NUMERIC,
  ADD COLUMN IF NOT EXISTS is_available BOOLEAN DEFAULT true,
  ADD COLUMN IF NOT EXISTS description TEXT;
