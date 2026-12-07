# Günlük İşler – iPhone uygulaması kurulumu

Bu klasör, Günlük İşler sayfasının telefona kurulabilen uygulama (PWA) halidir. Kurulunca:

- Ana ekranda kendi simgesiyle durur, **tam ekran** açılır (adres çubuğu yok).
- İnternet yokken de açılır; değişiklikler bağlantı gelince gönderilir.
- Telefonla bilgisayar **aynı listeyi** gösterir (giriş yaptıktan sonra).

Toplam süre: yaklaşık 20–30 dakika. Hesapları **senin** açman gerekiyor; kod tarafını Claude hallediyor.

---

## 1. Supabase (verilerin saklandığı yer) – ücretsiz

1. **supabase.com** adresine git → **Start your project** → GitHub ya da e-postayla kaydol.
2. **New project** de:
   - **Name:** `gunluk-isler`
   - **Database Password:** güçlü bir şifre koy ve bir yere not et (uygulamada kullanılmıyor, ama kaybetme).
   - **Region:** Avrupa'da yakın bir bölge (ör. *Frankfurt*).
   - **Create new project** → kurulum 1–2 dakika sürer.
3. Soldaki menüden **SQL Editor** → **New query**.
   Bu klasördeki **`supabase-kurulum.sql`** dosyasının tamamını kopyalayıp yapıştır → **Run**.
   Altta *Success* yazmalı.
4. **Project Settings → API Keys** sayfasında iki bilgiyi bul:
   - **Project URL** (ör. `https://abcd1234.supabase.co`)
   - **Publishable key** (`sb_publishable_` ile başlar)

   Bu ikisini Claude'a gönder; `config.js` dosyasına o yerleştirecek.
   > Publishable anahtar herkese açık olacak şekilde tasarlanmıştır. Verilerini 3. adımdaki güvenlik kuralları korur: herkes sadece kendi kayıtlarını görebilir.
   > **Secret key** (`sb_secret_`) anahtarını ise kimseyle paylaşma ve hiçbir yere yapıştırma.
5. **Authentication → Sign In / Providers → Email**:
   - **Confirm email** açıksa, hesap oluşturunca e-postana onay bağlantısı gelir. Tek kullanıcı olduğun için bunu **kapatmak** işi kolaylaştırır (isteğe bağlı).
6. **Authentication → URL Configuration → Site URL**: 2. bölümde oluşacak GitHub adresini yaz (ör. `https://kullaniciadin.github.io/gunluk-isler/`). Onay e-postasındaki bağlantı buraya döner.

> Not: Bildiğim kadarıyla Supabase'in ücretsiz projeleri uzun süre (yaklaşık bir hafta) hiç kullanılmazsa duraklatılır; panelden tek tıkla yeniden açılır. Uygulamayı her gün kullanırsan sorun olmaz. Güncel kuralları Supabase'in sitesinden kontrol et.

## 2. GitHub Pages (uygulamanın yayınlandığı adres) – ücretsiz

1. **github.com** adresinde hesap aç (yoksa).
2. Sağ üstte **+ → New repository**:
   - **Repository name:** `gunluk-isler`
   - **Public** seç (ücretsiz hesapta Pages için gerekli).
   - Başka hiçbir kutuyu işaretleme → **Create repository**.
3. Kullanıcı adını Claude'a söyle. Claude dosyaları git ile gönderecek; ilk seferde ekranda **GitHub'a giriş** penceresi açılır, girişi **sen** yaparsın.
4. Gönderim bitince depoda **Settings → Pages**:
   - **Source:** *Deploy from a branch*
   - **Branch:** `main` ve `/ (root)` → **Save**
5. 1–2 dakika sonra adres hazır olur: `https://KULLANICIADIN.github.io/gunluk-isler/`

> Depo herkese açık olduğu için kod herkes tarafından görülebilir; **verilerin görülemez**, onlar Supabase'te ve sadece senin hesabınla açılır.

## 3. iPhone'a kurulum

1. Adresi **Safari**'de aç (Chrome değil; iPhone'da ana ekrana kurulum Safari'den yapılır).
2. Alttaki **Paylaş** düğmesi (yukarı oklu kare) → **Ana Ekrana Ekle** → **Ekle**.
3. Ana ekrandaki **Günlük İşler** simgesinden aç.
4. Sağ üstteki **⚙ → Hesap ve eşitleme**:
   - İlk kez: e-posta ve şifre yazıp **Hesap oluştur**.
   - Sonra (ve bilgisayarda): aynı bilgilerle **Giriş yap**.
5. Üstte **"Tüm cihazlarda eşitlendi"** ve yeşil nokta görünmeli.

## 4. Claude'daki sayfadan verileri taşıma

Claude'daki sayfa ile bu uygulama verilerini ayrı yerlerde tutar. Taşımak için:

1. Claude'daki sayfada **⚙ → Yedeği kopyala**.
2. Uygulamada **⚙ → Yedek** kutusuna yapıştır → **Yedekten yükle**.

## Güncelleme

Claude uygulamada bir şey değiştirdiğinde dosyaları GitHub'a yeniden gönderir. Telefonda uygulamayı kapatıp açmak yeterli; bazen iki kez açmak gerekebilir.

## Dosyalar

| Dosya | Ne işe yarar |
|---|---|
| `index.html` | Uygulamanın kendisi |
| `config.js` | Supabase adresi ve anon anahtarı |
| `manifest.webmanifest` | Ad, renk ve simge bilgisi (ana ekrana kurulum için) |
| `sw.js` | İnternetsiz açılabilmesi için önbellek |
| `icons/` | Uygulama simgeleri |
| `supabase-kurulum.sql` | Veritabanı tablosu ve güvenlik kuralları |
