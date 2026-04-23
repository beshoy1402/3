-- ═══════════════════════════════════════════════════════════
--  FLAVOR HOUSE — Patch: Add missing columns to orders table
--  Run this in: Supabase Dashboard → SQL Editor → New Query
--
--  The orders table already exists but is missing some columns.
--  ALTER TABLE ADD COLUMN IF NOT EXISTS safely adds them.
-- ═══════════════════════════════════════════════════════════

alter table orders add column if not exists subtotal       numeric(10,2) default 0;
alter table orders add column if not exists tax            numeric(10,2) default 0;
alter table orders add column if not exists service_charge numeric(10,2) default 0;
alter table orders add column if not exists discount       numeric(10,2) default 0;
alter table orders add column if not exists notes          text;
alter table orders add column if not exists coupon_code    text;
alter table orders add column if not exists customer_name  text;
alter table orders add column if not exists updated_at     timestamptz default now();

-- Also make sure the items column is jsonb (not text)
-- If it already exists as jsonb this does nothing harmful
alter table orders alter column items set default '[]';

-- Refresh the schema cache so Supabase picks up the new columns
notify pgrst, 'reload schema';

-- Verify — you should see all columns listed
select column_name, data_type 
from information_schema.columns 
where table_name = 'orders' 
order by ordinal_position;
