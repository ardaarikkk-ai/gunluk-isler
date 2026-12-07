// Supabase bağlantı bilgileri.
// Supabase panelinde: Project Settings → API Keys → "Publishable key".
// İkisi de boşken uygulama çalışır ama veriler sadece o cihazda kalır.
// Publishable anahtar herkese açık olacak şekilde tasarlanmıştır; verilerin
// supabase-kurulum.sql içindeki güvenlik kuralları (RLS) ile korunur.
// "Secret key" anahtarını buraya ASLA yazma.
window.GI_CONFIG = {
  supabaseUrl: "https://igzfagrzslnaqkpajbnm.supabase.co",
  supabaseAnonKey: "sb_publishable_cn3k10S4y9M0pxVogyHuUw_hOeA9mos"
};
