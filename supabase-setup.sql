-- ============================================================
-- TOP UP BY SHIZUKU — Supabase SQL Setup
-- Jalankan file ini di Supabase SQL Editor
-- ============================================================

-- 1. Products table
CREATE TABLE IF NOT EXISTS products (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  slug TEXT NOT NULL UNIQUE,
  category TEXT NOT NULL CHECK (category IN ('streaming', 'game', 'tools')),
  icon_url TEXT,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT now()
);

-- 2. Price options table
CREATE TABLE IF NOT EXISTS price_options (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  product_id UUID REFERENCES products(id) ON DELETE CASCADE,
  label TEXT NOT NULL,
  duration TEXT,
  plan_type TEXT,
  price INTEGER NOT NULL DEFAULT 0,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT now()
);

-- 3. Order logs table
CREATE TABLE IF NOT EXISTS order_logs (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  product_name TEXT,
  option_label TEXT,
  price INTEGER,
  customer_note TEXT,
  created_at TIMESTAMP DEFAULT now()
);

-- ============================================================
-- SEED DATA — Produk & Harga
-- ============================================================

-- NETFLIX
INSERT INTO products (name, slug, category, icon_url) VALUES ('Netflix', 'netflix', 'streaming', '🎬');
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Sharing 1p1u - 1 Hari', '1 hari', 'Sharing 1p1u', 5000 FROM products WHERE slug='netflix';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Sharing 1p1u - 3 Hari', '3 hari', 'Sharing 1p1u', 10000 FROM products WHERE slug='netflix';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Sharing 1p1u - 7 Hari', '7 hari', 'Sharing 1p1u', 14000 FROM products WHERE slug='netflix';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Sharing 1p1u - 1 Bulan', '1 bulan', 'Sharing 1p1u', 33000 FROM products WHERE slug='netflix';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Sharing 1p1u - 2 Bulan', '2 bulan', 'Sharing 1p1u', 54000 FROM products WHERE slug='netflix';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Sharing 1p1u - 3 Bulan', '3 bulan', 'Sharing 1p1u', 75000 FROM products WHERE slug='netflix';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Sharing 1p2u - 1 Hari', '1 hari', 'Sharing 1p2u', 4000 FROM products WHERE slug='netflix';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Sharing 1p2u - 3 Hari', '3 hari', 'Sharing 1p2u', 9000 FROM products WHERE slug='netflix';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Sharing 1p2u - 7 Hari', '7 hari', 'Sharing 1p2u', 13000 FROM products WHERE slug='netflix';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Sharing 1p2u - 1 Bulan', '1 bulan', 'Sharing 1p2u', 28000 FROM products WHERE slug='netflix';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Semiprivate - 1 Hari', '1 hari', 'Semiprivate', 7000 FROM products WHERE slug='netflix';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Semiprivate - 1 Bulan', '1 bulan', 'Semiprivate', 35000 FROM products WHERE slug='netflix';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Semiprivate - 2 Bulan', '2 bulan', 'Semiprivate', 60000 FROM products WHERE slug='netflix';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Semiprivate - 3 Bulan', '3 bulan', 'Semiprivate', 85000 FROM products WHERE slug='netflix';

-- SPOTIFY
INSERT INTO products (name, slug, category, icon_url) VALUES ('Spotify', 'spotify', 'streaming', '🎵');
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Famplan - 1 Bulan', '1 bulan', 'Famplan', 23000 FROM products WHERE slug='spotify';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Famplan - 2 Bulan', '2 bulan', 'Famplan', 35000 FROM products WHERE slug='spotify';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Indplan - 1 Bulan', '1 bulan', 'Indplan', 26000 FROM products WHERE slug='spotify';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Indplan - 2 Bulan', '2 bulan', 'Indplan', 41000 FROM products WHERE slug='spotify';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Indplan - 3 Bulan', '3 bulan', 'Indplan', 55000 FROM products WHERE slug='spotify';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Harian - 1 Hari', '1 hari', 'Harian', 5000 FROM products WHERE slug='spotify';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Harian - 3 Hari', '3 hari', 'Harian', 11000 FROM products WHERE slug='spotify';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Harian - 5 Hari', '5 hari', 'Harian', 15000 FROM products WHERE slug='spotify';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Harian - 7 Hari', '7 hari', 'Harian', 20000 FROM products WHERE slug='spotify';

-- WETV
INSERT INTO products (name, slug, category, icon_url) VALUES ('WeTV', 'wetv', 'streaming', '📺');
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Sharing - 1 Bulan', '1 bulan', 'Sharing', 15000 FROM products WHERE slug='wetv';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Sharing - 3 Bulan', '3 bulan', 'Sharing', 25000 FROM products WHERE slug='wetv';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Sharing - 1 Tahun', '1 tahun', 'Sharing', 40000 FROM products WHERE slug='wetv';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Private - 1 Bulan', '1 bulan', 'Private', 35000 FROM products WHERE slug='wetv';

-- DISNEY+
INSERT INTO products (name, slug, category, icon_url) VALUES ('Disney+', 'disney-plus', 'streaming', '🏰');
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Sharing 10u - 1 Hari', '1 hari', 'Sharing 10u', 7000 FROM products WHERE slug='disney-plus';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Sharing 10u - 3 Hari', '3 hari', 'Sharing 10u', 11000 FROM products WHERE slug='disney-plus';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Sharing 10u - 5 Hari', '5 hari', 'Sharing 10u', 14000 FROM products WHERE slug='disney-plus';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Sharing 10u - 7 Hari', '7 hari', 'Sharing 10u', 15000 FROM products WHERE slug='disney-plus';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Sharing 10u - 1 Bulan', '1 bulan', 'Sharing 10u', 25000 FROM products WHERE slug='disney-plus';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Sharing 6u - 1 Hari', '1 hari', 'Sharing 6u', 8000 FROM products WHERE slug='disney-plus';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Sharing 6u - 3 Hari', '3 hari', 'Sharing 6u', 13000 FROM products WHERE slug='disney-plus';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Sharing 6u - 5 Hari', '5 hari', 'Sharing 6u', 15000 FROM products WHERE slug='disney-plus';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Sharing 6u - 7 Hari', '7 hari', 'Sharing 6u', 16000 FROM products WHERE slug='disney-plus';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Sharing 6u - 1 Bulan', '1 bulan', 'Sharing 6u', 28000 FROM products WHERE slug='disney-plus';

-- CAPCUT
INSERT INTO products (name, slug, category, icon_url) VALUES ('CapCut', 'capcut', 'tools', '✂️');
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Sharing - 7 Hari', '7 hari', 'Sharing', 7000 FROM products WHERE slug='capcut';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Sharing - 1 Bulan', '1 bulan', 'Sharing', 11000 FROM products WHERE slug='capcut';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Sharing - 6 Bulan', '6 bulan', 'Sharing', 33000 FROM products WHERE slug='capcut';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Sharing - 1 Tahun', '1 tahun', 'Sharing', 55000 FROM products WHERE slug='capcut';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Private - 7 Hari', '7 hari', 'Private', 10000 FROM products WHERE slug='capcut';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Private - 1 Bulan', '1 bulan', 'Private', 18000 FROM products WHERE slug='capcut';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Private - 6 Bulan', '6 bulan', 'Private', 43000 FROM products WHERE slug='capcut';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Private - 1 Tahun', '1 tahun', 'Private', 70000 FROM products WHERE slug='capcut';

-- CANVA
INSERT INTO products (name, slug, category, icon_url) VALUES ('Canva', 'canva', 'tools', '🎨');
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Member - 1 Hari', '1 hari', 'Member', 2000 FROM products WHERE slug='canva';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Member - 7 Hari', '7 hari', 'Member', 5000 FROM products WHERE slug='canva';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Member - 1 Bulan', '1 bulan', 'Member', 8000 FROM products WHERE slug='canva';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Member - 2 Bulan', '2 bulan', 'Member', 10000 FROM products WHERE slug='canva';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Member - 3 Bulan', '3 bulan', 'Member', 12000 FROM products WHERE slug='canva';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Member - 6 Bulan', '6 bulan', 'Member', 15000 FROM products WHERE slug='canva';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Member - 1 Tahun', '1 tahun', 'Member', 18000 FROM products WHERE slug='canva';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Member+Design - 1 Hari', '1 hari', 'Member+Design', 4000 FROM products WHERE slug='canva';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Member+Design - 7 Hari', '7 hari', 'Member+Design', 7000 FROM products WHERE slug='canva';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Member+Design - 1 Bulan', '1 bulan', 'Member+Design', 10000 FROM products WHERE slug='canva';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Member+Design - 2 Bulan', '2 bulan', 'Member+Design', 12000 FROM products WHERE slug='canva';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Member+Design - 3 Bulan', '3 bulan', 'Member+Design', 14000 FROM products WHERE slug='canva';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Member+Design - 6 Bulan', '6 bulan', 'Member+Design', 17000 FROM products WHERE slug='canva';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Member+Design - 1 Tahun', '1 tahun', 'Member+Design', 20000 FROM products WHERE slug='canva';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Lifetime', NULL, 'Lifetime', 25000 FROM products WHERE slug='canva';

-- ZOOM
INSERT INTO products (name, slug, category, icon_url) VALUES ('Zoom', 'zoom', 'tools', '🎥');
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Private - 7 Hari', '7 hari', 'Private', 10000 FROM products WHERE slug='zoom';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Private - 14 Hari', '14 hari', 'Private', 14000 FROM products WHERE slug='zoom';
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Private (Link) - 1 Bulan', '1 bulan', 'Private (Link)', 50000 FROM products WHERE slug='zoom';

-- GAMES
INSERT INTO products (name, slug, category, icon_url) VALUES ('Robux', 'robux', 'game', '🎮');
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Via Login / Gamepass (custom)', NULL, 'Via Login', 0 FROM products WHERE slug='robux';

INSERT INTO products (name, slug, category, icon_url) VALUES ('Mobile Legends Diamond', 'mobile-legends', 'game', '💎');
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Via ID + Server (custom)', NULL, 'Via ID', 0 FROM products WHERE slug='mobile-legends';

INSERT INTO products (name, slug, category, icon_url) VALUES ('Free Fire Diamond', 'free-fire', 'game', '🔥');
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Via ID + Server (custom)', NULL, 'Via ID', 0 FROM products WHERE slug='free-fire';

INSERT INTO products (name, slug, category, icon_url) VALUES ('Heartopia', 'heartopia', 'game', '💝');
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Via Login (custom)', NULL, 'Via Login', 0 FROM products WHERE slug='heartopia';

INSERT INTO products (name, slug, category, icon_url) VALUES ('MCGG', 'mcgg', 'game', '🏆');
INSERT INTO price_options (product_id, label, duration, plan_type, price) SELECT id, 'Via ID + Server (custom)', NULL, 'Via ID', 0 FROM products WHERE slug='mcgg';

-- ============================================================
-- Row Level Security (RLS) — Allow public read, anon insert
-- ============================================================
ALTER TABLE products ENABLE ROW LEVEL SECURITY;
ALTER TABLE price_options ENABLE ROW LEVEL SECURITY;
ALTER TABLE order_logs ENABLE ROW LEVEL SECURITY;

-- Public can read active products & prices
CREATE POLICY "Public read products" ON products FOR SELECT USING (true);
CREATE POLICY "Public read price_options" ON price_options FOR SELECT USING (true);

-- Anon can insert order logs
CREATE POLICY "Anon insert order_logs" ON order_logs FOR INSERT WITH CHECK (true);
CREATE POLICY "Anon read order_logs" ON order_logs FOR SELECT USING (true);

-- Admin (service_role) can do everything — handled via Supabase dashboard or service key
