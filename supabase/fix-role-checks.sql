-- Fix: after the Captain -> ExComm rename, some row policies still check for the old role name 'Captain',
-- so nobody passes them ("You do not have permission to do that", e.g. deleting transactions).
-- Run in the Supabase SQL editor. Safe to re-run. Changes only the text 'Captain' inside policy rules to 'ExComm'.

-- 1) Rewrite every policy (public tables and storage) that still mentions 'Captain'.
do $$
declare p record; stmt text;
begin
  for p in
    select schemaname, tablename, policyname, qual, with_check from pg_policies
    where schemaname in ('public', 'storage')
      and (coalesce(qual, '') ilike '%''Captain''%' or coalesce(with_check, '') ilike '%''Captain''%')
  loop
    stmt := format('alter policy %I on %I.%I', p.policyname, p.schemaname, p.tablename);
    if p.qual is not null then
      stmt := stmt || ' using (' || replace(p.qual, '''Captain''', '''ExComm''') || ')';
    end if;
    if p.with_check is not null then
      stmt := stmt || ' with check (' || replace(p.with_check, '''Captain''', '''ExComm''') || ')';
    end if;
    execute stmt;
    raise notice 'fixed: %.% / %', p.schemaname, p.tablename, p.policyname;
  end loop;
end $$;

notify pgrst, 'reload schema';

-- 2) Check (run separately afterwards). Should return no rows.
-- select schemaname, tablename, policyname from pg_policies
-- where coalesce(qual, '') || coalesce(with_check, '') ilike '%''Captain''%';

-- 3) Optional: list functions that hard-code 'Captain' (plain functions only; aggregates like array_agg can't be read this way).
-- select n.nspname, p.proname from pg_proc p join pg_namespace n on n.oid = p.pronamespace
-- where n.nspname = 'public' and p.prokind in ('f', 'p') and p.prosrc ilike '%''Captain''%';
