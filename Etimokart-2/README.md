# Etimokart — Tam Paket

## Sunucuyu kurmak (Ubuntu/Debian) — tek komut
```bash
unzip Etimokart_Tam.zip && cd Etimokart
sudo bash install.sh
```
`install.sh` TEK BAŞINA yeter: sunucu, site, nginx, yedek, Supabase testi, yönetici, HTTPS ve Windows araçları içinde gömülüdür.
Sorular: alan adı, yönetici adı, Supabase **secret** anahtarı, HTTPS e-postası (boş = atla).
Diğer komutlar: `sudo bash install.sh tani` · `sudo bash install.sh supabase` · `sudo bash install.sh kaldir`.
Hata olursa rapor otomatik `/root/etimokart_hata.txt` dosyasına yazılır. Ayrıntılı kılavuz: `/opt/etimokart/OKU.md`.

## Supabase
SQL Editor'de `tools/supabase_yedek.sql` içeriğini bir kez çalıştır (install.sh gerekirse ekrana basar). Anahtar: Project Settings → API Keys → **Secret key** (`sb_secret_...`, publishable değil). Yedekler 2 gün tutulur.

## Windows EXE ve Kurulum.exe
Sunucu kurulunca `http://alanadin.com/indir/Etimokart_Windows_Araclari.zip` indir, aç, `OTO_EXE_YAP.bat`'a çift tıkla (kendi `Etimokart_Sistem` klasörünü açar; EXE'ler `cikti` içinde, hata olursa `kayitlar\hata.txt`).
Aynı araçlar bu pakette `istemciler/` klasöründedir. GitHub'da derlemek için `.github/workflows` (EXE ve APK) hazırdır.

## Klasörler
`server/` API (Python) · `site/` web sitesi + nginx · `tools/` yedek, SQL, tanı · `istemciler/` Android, PC, Masaüstü, EXE üretici · `install.sh` hepsini kuran tek dosya.
Testler: `python3 -I server/tests/test_server.py`
