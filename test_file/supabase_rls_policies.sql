-- RLS Policies for Supabase Storage Buckets
-- Run these in Supabase Dashboard > SQL Editor

-- 1. Enable RLS on storage.objects (usually enabled by default)
ALTER TABLE storage.objects ENABLE ROW LEVEL SECURITY;

-- 2. Create policies for each bucket

-- Policy for BANNERS bucket
CREATE POLICY "Allow public access to banners" ON storage.objects
FOR ALL USING (bucket_id = 'banners');

-- Policy for TAKLIM bucket
CREATE POLICY "Allow public access to taklim" ON storage.objects
FOR ALL USING (bucket_id = 'taklim');

-- Policy for ANNOUNCEMENTS bucket
CREATE POLICY "Allow public access to announcements" ON storage.objects
FOR ALL USING (bucket_id = 'announcements');

-- Policy for UPLOADS bucket
CREATE POLICY "Allow public access to uploads" ON storage.objects
FOR ALL USING (bucket_id = 'uploads');

-- Alternative: Single policy for all buckets
-- Uncomment and use this instead of individual policies if preferred
/*
CREATE POLICY "Allow public access to all app buckets" ON storage.objects
FOR ALL USING (bucket_id IN ('banners', 'taklim', 'announcements', 'uploads'));
*/

-- 3. Insert bucket records if they don't exist
INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES
  ('banners', 'banners', true, 5242880, ARRAY['image/*']),
  ('taklim', 'taklim', true, 5242880, ARRAY['image/*']),
  ('announcements', 'announcements', true, 5242880, ARRAY['image/*']),
  ('uploads', 'uploads', true, 5242880, ARRAY['image/*'])
ON CONFLICT (id) DO NOTHING;

-- Note: file_size_limit is in bytes (5242880 = 5MB)