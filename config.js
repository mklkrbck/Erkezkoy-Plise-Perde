// Supabase bağlantı ayarları
// Bu değerler Supabase Dashboard → Project Settings → API Keys bölümünden alınır.
// Not: Uygulama şu an bu değerleri doğrudan index.html içindeki CLOUD nesnesinde kullanır;
// bu dosya yalnızca referans / ileride modüler kullanım içindir.

const SUPABASE_URL = 'https://mjipmlhejonmevnutiev.supabase.co';

// Yeni nesil "publishable" (anon/public) anahtar — tarayıcıda kullanımı güvenlidir;
// veri erişimi Supabase RLS politikalarıyla sınırlıdır.
const SUPABASE_ANON_KEY = 'sb_publishable_ch7qy7YJlhYFf1_xmU7byQ_JdL75_H2';
