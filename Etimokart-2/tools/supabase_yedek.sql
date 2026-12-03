-- Etimokart yedekleri için Supabase tablosu. Supabase > SQL Editor'e yapıştırıp bir kez çalıştır.
-- Yedekler 2 gün sonra otomatik silinir (pg_cron ile her saat başı).

create table if not exists public.yedekler (
  id          bigint generated always as identity primary key,
  ad          text        not null,                       -- etimokart-2026-12-01_1000.db
  boyut       bigint      not null default 0,             -- özgün .db dosyasının bayt boyutu
  veri        text        not null,                       -- gzip + base64
  olusturma   timestamptz not null default now()
);

create index if not exists yedekler_olusturma_idx on public.yedekler (olusturma);

-- Güvenlik: RLS açık ve HİÇ politika yok => "publishable/anon" anahtarla kimse okuyamaz/yazamaz.
-- Sunucu "secret" (service_role) anahtarıyla yazar; o anahtar RLS'i aşar.
alter table public.yedekler enable row level security;
revoke all on public.yedekler from anon, authenticated;

-- 2 günden eski yedekleri silen fonksiyon
create or replace function public.eski_yedekleri_sil()
returns void
language sql
as $$
  delete from public.yedekler where olusturma < now() - interval '2 days';
$$;

-- Zamanlama: önce Dashboard > Database > Extensions bölümünden "pg_cron" eklentisini aç.
create extension if not exists pg_cron;

select cron.unschedule('etimokart-eski-yedekleri-sil')
 where exists (select 1 from cron.job where jobname = 'etimokart-eski-yedekleri-sil');

select cron.schedule('etimokart-eski-yedekleri-sil', '0 * * * *', $$select public.eski_yedekleri_sil();$$);

-- Kontrol:
--   select ad, boyut, olusturma from public.yedekler order by olusturma desc;
--   select * from cron.job;
--
-- Yedeği geri almak (örnek, bilgisayarda):
--   1) Tablo editöründen ilgili satırın "veri" sütununu bir dosyaya kaydet (veri.txt)
--   2) base64 -d veri.txt | gunzip > etimokart.db
