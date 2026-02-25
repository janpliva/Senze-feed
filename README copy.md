# Supabase Setup Instructions

## 1. Create Supabase Project

1. Go to [supabase.com](https://supabase.com)
2. Create a new project
3. Wait for the project to be fully provisioned

## 2. Run SQL Schema

1. Open Supabase Dashboard
2. Go to **SQL Editor**
3. Copy the contents of `schema.sql`
4. Paste into SQL Editor
5. Click **Run** (or press Cmd/Ctrl + Enter)

## 3. Get API Credentials

1. In Supabase Dashboard, go to **Settings** → **API**
2. Copy the following:
   - **Project URL** (e.g., `https://xxxxx.supabase.co`)
   - **anon/public key** (for client-side, if needed)
   - **service_role key** (for backend - KEEP SECRET!)

## 4. Configure Backend Environment

Add to your `.env` file:

```env
SUPABASE_URL=https://xxxxx.supabase.co
SUPABASE_SERVICE_ROLE_KEY=your_service_role_key_here
```

**Important:** 
- Use `SUPABASE_SERVICE_ROLE_KEY` (not anon key) for backend
- Service role key bypasses RLS - keep it secret!
- Never commit `.env` to git

## 5. Verify Setup

After running the schema, verify tables exist:

1. Go to **Table Editor** in Supabase Dashboard
2. You should see:
   - `brands`
   - `products`
   - `product_attributes`
   - `product_images`

## Notes

- RLS (Row Level Security) is prepared but disabled for now (internal tool)
- All tables have `updated_at` auto-update triggers
- Foreign keys have CASCADE DELETE for data integrity
- Indexes are optimized for common queries
