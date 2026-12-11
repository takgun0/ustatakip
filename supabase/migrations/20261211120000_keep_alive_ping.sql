-- Supabase keep-alive (.github/workflows/keep-alive.yml) için sağlık ucu.
-- Ücretsiz plandaki proje 7 gün istek almazsa duraklatılır. anon rolünün hiçbir tabloya erişimi
-- olmadığından zamanlanmış iş bu fonksiyonu çağırır: veritabanında çalışır, veri döndürmez.
create or replace function public.ping()
returns boolean
language sql
stable
set search_path = ''
as $$
  select true
$$;

revoke execute on function public.ping() from public;
grant execute on function public.ping() to anon, authenticated;
