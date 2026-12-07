-- Günlük İşler – Supabase veritabanı kurulumu
-- Supabase panelinde: SQL Editor → New query → bu dosyanın tamamını yapıştır → Run.
-- Birden fazla kez çalıştırmak güvenlidir.

-- Her kullanıcının kayıtları: bir gün, tekrarlayan işler, ayarlar ya da hedefler için birer satır.
create table if not exists public.kv (
  user_id    uuid        not null default auth.uid() references auth.users(id) on delete cascade,
  key        text        not null,
  data       jsonb       not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (user_id, key)
);

-- Güvenlik: herkes yalnızca kendi kayıtlarını görebilir ve değiştirebilir.
alter table public.kv enable row level security;

-- Giriş yapmış kullanıcılar tabloya erişebilsin (satırları yukarıdaki kurallar süzer).
-- Giriş yapmamış ziyaretçiye (anon) hiç izin verilmez.
grant select, insert, update, delete on public.kv to authenticated;
revoke all on public.kv from anon;

drop policy if exists "kendi kayitlarini oku"      on public.kv;
drop policy if exists "kendi kayitlarini ekle"     on public.kv;
drop policy if exists "kendi kayitlarini guncelle" on public.kv;
drop policy if exists "kendi kayitlarini sil"      on public.kv;

create policy "kendi kayitlarini oku"      on public.kv for select using (auth.uid() = user_id);
create policy "kendi kayitlarini ekle"     on public.kv for insert with check (auth.uid() = user_id);
create policy "kendi kayitlarini guncelle" on public.kv for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "kendi kayitlarini sil"      on public.kv for delete using (auth.uid() = user_id);

-- Canlı eşitleme: bir cihazdaki değişiklik diğerinde anında görünsün.
do $$
begin
  if not exists (
    select 1 from pg_publication_tables
    where pubname = 'supabase_realtime' and schemaname = 'public' and tablename = 'kv'
  ) then
    alter publication supabase_realtime add table public.kv;
  end if;
end $$;
