-- Azura schema: preserves existing data, adds safe access policies. Run after reviewing.
BEGIN;
-- Supabase Database Schema for Azura Portfolio
-- Run these migrations in the Supabase SQL Editor

-- 1. Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid";

-- 2. Contact messages table (for contact form)
CREATE TABLE IF NOT EXISTS contact_messages (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT NOT NULL,
  service TEXT,
  message TEXT NOT NULL,
  is_read BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now())
);

-- 3. Software table (for software categories/themes)
CREATE TABLE IF NOT EXISTS software (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  name TEXT NOT NULL,
  slug TEXT UNIQUE NOT NULL,
  description TEXT,
  theme_color TEXT NOT NULL,
  bg_gradient TEXT NOT NULL,
  icon_url TEXT,
  outfit_style TEXT,
  order_index INTEGER DEFAULT 0,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now())
);

-- 4. Categories table (organizing projects by software)
CREATE TABLE IF NOT EXISTS categories (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  software_id UUID REFERENCES software(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  slug TEXT NOT NULL,
  order_index INTEGER DEFAULT 0,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now())
);

-- 5. Projects table (main portfolio projects)
CREATE TABLE IF NOT EXISTS projects (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  title TEXT NOT NULL,
  slug TEXT UNIQUE NOT NULL,
  software_id UUID REFERENCES software(id) ON DELETE SET NULL,
  category_id UUID REFERENCES categories(id) ON DELETE SET NULL,
  description TEXT,
  cover_image TEXT NOT NULL,
  before_image TEXT,
  after_image TEXT,
  video_url TEXT,
  project_date TEXT,
  is_featured BOOLEAN DEFAULT FALSE,
  status TEXT DEFAULT 'published' CHECK (status IN ('published', 'draft')),
  order_index INTEGER DEFAULT 0,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now())
);

-- 6. Project images gallery table (additional images per project)
CREATE TABLE IF NOT EXISTS project_images (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  project_id UUID REFERENCES projects(id) ON DELETE CASCADE,
  url TEXT NOT NULL,
  is_primary BOOLEAN DEFAULT FALSE,
  order_index INTEGER DEFAULT 0,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now())
);

-- 7. Set up default software entries (matching defaultSoftware in data.ts)
INSERT INTO software (id, name, slug, description, theme_color, bg_gradient, icon_url, outfit_style, order_index) VALUES
  ('00000000-0000-0000-0000-000000000001'::uuid, 'Adobe Photoshop', 'photoshop', 'Electric blue and dark background for high-end photo manipulation and digital art.', '0085FF', 'from-slate-950 via-blue-950 to-black', '🎨', 'Creative Streetwear', 1),
  ('00000000-0000-0000-0000-000000000002'::uuid, 'Adobe Illustrator', 'illustrator', 'Orange and charcoal background for vector artwork, logos, and typography.', 'FF6b00', 'from-zinc-950 via-orange-950 to-black', '✏️', 'Modern Designer', 2),
  ('00000000-0000-0000-0000-000000000003'::uuid, 'CorelDRAW', 'coreldraw', 'Emerald green and black theme for precision print design and vector illustrations.', '10B981', 'from-zinc-950 via-emerald-950 to-black', '📐', 'Professional Creative', 3),
  ('00000000-0000-0000-0000-000000000004'::uuid, 'Adobe Premiere Pro', 'premiere-pro', 'Purple and cinematic black theme for commercial videos and cinematic editing.', '8B5CF6', 'from-zinc-950 via-purple-950 to-black', '🎬', 'Video Editor', 4),
  ('00000000-0000-0000-0000-000000000005'::uuid, 'Adobe After Effects', 'after-effects', 'Violet and indigo theme for motion graphics and visual effects.', '6366F1', 'from-zinc-950 via-indigo-950 to-black', '✨', 'Futuristic Tech', 5)
ON CONFLICT DO NOTHING;

-- 8. Set up default categories
INSERT INTO categories (id, software_id, name, slug, order_index) VALUES
  -- Photoshop categories
  ('00000000-0000-0000-0000-000000000006'::uuid, '00000000-0000-0000-0000-000000000001'::uuid, 'Social Media Posts', 'social-media-posts', 1),
  ('00000000-0000-0000-0000-000000000007'::uuid, '00000000-0000-0000-0000-000000000001'::uuid, 'Advertising Posters', 'advertising-posters', 2),
  ('00000000-0000-0000-0000-000000000008'::uuid, '00000000-0000-0000-0000-000000000001'::uuid, 'Festival Designs', 'festival-designs', 3),
  ('00000000-0000-0000-0000-000000000009'::uuid, '00000000-0000-0000-0000-000000000001'::uuid, 'Photo Manipulation', 'photo-manipulation', 4),
  ('00000000-0000-0000-0000-00000000000A'::uuid, '00000000-0000-0000-0000-000000000001'::uuid, 'Product Advertising', 'product-advertising', 5),
  ('00000000-0000-0000-0000-00000000000B'::uuid, '00000000-0000-0000-0000-000000000001'::uuid, 'Thumbnails', 'thumbnails', 6),
  -- Illustrator categories
  ('00000000-0000-0000-0000-00000000000C'::uuid, '00000000-0000-0000-0000-000000000002'::uuid, 'Logo Design', 'logo-design', 1),
  ('00000000-0000-0000-0000-00000000000D'::uuid, '00000000-0000-0000-0000-000000000002'::uuid, 'Brand Identity', 'brand-identity', 2),
  ('00000000-0000-0000-0000-00000000000E'::uuid, '00000000-0000-0000-0000-000000000002'::uuid, 'Vector Illustration', 'vector-illustration', 3),
  ('00000000-0000-0000-0000-00000000000F'::uuid, '00000000-0000-0000-0000-000000000002'::uuid, 'Typography', 'typography', 4),
  ('00000000-0000-0000-0000-000000000010'::uuid, '00000000-0000-0000-0000-000000000002'::uuid, 'Packaging Design', 'packaging-design', 5),
  -- CorelDRAW categories
  ('00000000-0000-0000-0000-000000000011'::uuid, '00000000-0000-0000-0000-000000000003'::uuid, 'Visiting Cards', 'visiting-cards', 1),
  ('00000000-0000-0000-0000-000000000012'::uuid, '00000000-0000-0000-0000-000000000003'::uuid, 'Brochures', 'brochures', 2),
  ('00000000-0000-0000-0000-000000000013'::uuid, '00000000-0000-0000-0000-000000000003'::uuid, 'Banners', 'banners', 3),
  ('00000000-0000-0000-0000-000000000014'::uuid, '00000000-0000-0000-0000-000000000003'::uuid, 'Business Stationery', 'business-stationery', 4),
  ('00000000-0000-0000-0000-000000000015'::uuid, '00000000-0000-0000-0000-000000000003'::uuid, 'Print Designs', 'print-designs', 5),
  -- Premiere Pro categories
  ('00000000-0000-0000-0000-000000000016'::uuid, '00000000-0000-0000-0000-000000000004'::uuid, 'Instagram Reels', 'instagram-reels', 1),
  ('00000000-0000-0000-0000-000000000017'::uuid, '00000000-0000-0000-0000-000000000004'::uuid, 'Commercial Videos', 'commercial-videos', 2),
  ('00000000-0000-0000-0000-000000000018'::uuid, '00000000-0000-0000-0000-000000000004'::uuid, 'Cinematic Editing', 'cinematic-editing', 3),
  ('00000000-0000-0000-0000-000000000019'::uuid, '00000000-0000-0000-0000-000000000004'::uuid, 'Promotional Videos', 'promotional-videos', 4),
  -- After Effects categories
  ('00000000-0000-0000-0000-00000000001A'::uuid, '00000000-0000-0000-0000-000000000005'::uuid, 'Motion Graphics', 'motion-graphics', 1),
  ('00000000-0000-0000-0000-00000000001B'::uuid, '00000000-0000-0000-0000-000000000005'::uuid, 'Logo Animation', 'logo-animation', 2),
  ('00000000-0000-0000-0000-00000000001C'::uuid, '00000000-0000-0000-0000-000000000005'::uuid, 'Text Animation', 'text-animation', 3),
  ('00000000-0000-0000-0000-00000000001D'::uuid, '00000000-0000-0000-0000-000000000005'::uuid, 'Visual Effects', 'visual-effects', 4)
ON CONFLICT DO NOTHING;


CREATE OR REPLACE FUNCTION handle_updated_at()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = timezone('utc'::text, now());
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS handle_updated_at_contact_messages ON contact_messages;
CREATE TRIGGER handle_updated_at_contact_messages
  BEFORE UPDATE ON contact_messages
  FOR EACH ROW EXECUTE PROCEDURE handle_updated_at();

DROP TRIGGER IF EXISTS handle_updated_at_software ON software;
CREATE TRIGGER handle_updated_at_software
  BEFORE UPDATE ON software
  FOR EACH ROW EXECUTE PROCEDURE handle_updated_at();

DROP TRIGGER IF EXISTS handle_updated_at_categories ON categories;
CREATE TRIGGER handle_updated_at_categories
  BEFORE UPDATE ON categories
  FOR EACH ROW EXECUTE PROCEDURE handle_updated_at();

DROP TRIGGER IF EXISTS handle_updated_at_projects ON projects;
CREATE TRIGGER handle_updated_at_projects
  BEFORE UPDATE ON projects
  FOR EACH ROW EXECUTE PROCEDURE handle_updated_at();

DROP TRIGGER IF EXISTS handle_updated_at_project_images ON project_images;
CREATE TRIGGER handle_updated_at_project_images
  BEFORE UPDATE ON project_images
  FOR EACH ROW EXECUTE PROCEDURE handle_updated_at();

-- 11. Enable RLS (Row Level Security)
ALTER TABLE contact_messages ENABLE ROW LEVEL SECURITY;
ALTER TABLE software ENABLE ROW LEVEL SECURITY;
ALTER TABLE categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE projects ENABLE ROW LEVEL SECURITY;
ALTER TABLE project_images ENABLE ROW LEVEL SECURITY;


DROP POLICY IF EXISTS "Allow public read contact_messages" ON contact_messages;
DROP POLICY IF EXISTS "Allow authenticated admin contact_messages" ON contact_messages;
DROP POLICY IF EXISTS "azura_admin" ON contact_messages;
CREATE POLICY "azura_admin" ON contact_messages FOR ALL TO authenticated USING ((auth.jwt()->'app_metadata'->>'role') = 'admin') WITH CHECK ((auth.jwt()->'app_metadata'->>'role') = 'admin');

DROP POLICY IF EXISTS "Allow public read software" ON software;
DROP POLICY IF EXISTS "Allow authenticated admin software" ON software;
DROP POLICY IF EXISTS "azura_admin" ON software;
CREATE POLICY "azura_admin" ON software FOR ALL TO authenticated USING ((auth.jwt()->'app_metadata'->>'role') = 'admin') WITH CHECK ((auth.jwt()->'app_metadata'->>'role') = 'admin');

DROP POLICY IF EXISTS "Allow public read categories" ON categories;
DROP POLICY IF EXISTS "Allow authenticated admin categories" ON categories;
DROP POLICY IF EXISTS "azura_admin" ON categories;
CREATE POLICY "azura_admin" ON categories FOR ALL TO authenticated USING ((auth.jwt()->'app_metadata'->>'role') = 'admin') WITH CHECK ((auth.jwt()->'app_metadata'->>'role') = 'admin');

DROP POLICY IF EXISTS "Allow public read projects" ON projects;
DROP POLICY IF EXISTS "Allow authenticated admin projects" ON projects;
DROP POLICY IF EXISTS "azura_admin" ON projects;
CREATE POLICY "azura_admin" ON projects FOR ALL TO authenticated USING ((auth.jwt()->'app_metadata'->>'role') = 'admin') WITH CHECK ((auth.jwt()->'app_metadata'->>'role') = 'admin');

DROP POLICY IF EXISTS "Allow public read project_images" ON project_images;
DROP POLICY IF EXISTS "Allow authenticated admin project_images" ON project_images;
DROP POLICY IF EXISTS "azura_admin" ON project_images;
CREATE POLICY "azura_admin" ON project_images FOR ALL TO authenticated USING ((auth.jwt()->'app_metadata'->>'role') = 'admin') WITH CHECK ((auth.jwt()->'app_metadata'->>'role') = 'admin');
DROP POLICY IF EXISTS "azura_public_read" ON software;
CREATE POLICY "azura_public_read" ON software FOR SELECT TO anon, authenticated USING (true);
DROP POLICY IF EXISTS "azura_public_read" ON categories;
CREATE POLICY "azura_public_read" ON categories FOR SELECT TO anon, authenticated USING (true);
DROP POLICY IF EXISTS "azura_public_read" ON projects;
CREATE POLICY "azura_public_read" ON projects FOR SELECT TO anon, authenticated USING (status = 'published');
DROP POLICY IF EXISTS "azura_public_read" ON project_images;
CREATE POLICY "azura_public_read" ON project_images FOR SELECT TO anon, authenticated USING (EXISTS (SELECT 1 FROM projects p WHERE p.id = project_id AND p.status = 'published'));
DROP POLICY IF EXISTS "azura_contact_insert" ON contact_messages;
CREATE POLICY "azura_contact_insert" ON contact_messages FOR INSERT TO anon, authenticated
WITH CHECK (char_length(name) BETWEEN 1 AND 100 AND char_length(email) BETWEEN 3 AND 180 AND char_length(message) BETWEEN 1 AND 3000 AND (service IS NULL OR char_length(service) <= 120) AND is_read = FALSE);
-- Use a reviewed server-side rate limiter / CAPTCHA before a public contact form launch.
COMMIT;
