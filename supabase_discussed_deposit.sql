-- ============================================================
--  RentEase - add the "Discussed Deposit" column for tenants
--  Run this once in Supabase: SQL Editor -> New query -> paste -> Run
--  (supabase_setup.sql must have been run before this.)
--
--  Run it BEFORE the app version with "Discussed Deposit" goes live,
--  otherwise syncing tenants fails until the column exists.
--  Safe to run more than once.
-- ============================================================

alter table public.tenants add column if not exists discussed_deposit numeric;
