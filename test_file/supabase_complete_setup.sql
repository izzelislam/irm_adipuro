-- Complete Supabase Setup Script
-- Run this in Supabase Dashboard > SQL Editor

-- ==========================================
-- 1. STORAGE BUCKETS SETUP
-- ==========================================

-- Enable RLS on storage.objects (usually enabled by default)
ALTER TABLE storage.objects ENABLE ROW LEVEL SECURITY;

-- Create storage buckets for the app
INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES
  ('banners', 'banners', true, 5242880, ARRAY['image/*']),
  ('taklim', 'taklim', true, 5242880, ARRAY['image/*']),
  ('announcements', 'announcements', true, 5242880, ARRAY['image/*']),
  ('uploads', 'uploads', true, 5242880, ARRAY['image/*'])
ON CONFLICT (id) DO NOTHING;

-- ==========================================
-- 2. ROW LEVEL SECURITY (RLS) POLICIES
-- ==========================================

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

-- Alternative: Single policy for all buckets (uncomment if preferred)
-- DROP POLICY IF EXISTS "Allow public access to banners" ON storage.objects;
-- DROP POLICY IF EXISTS "Allow public access to taklim" ON storage.objects;
-- DROP POLICY IF EXISTS "Allow public access to announcements" ON storage.objects;
-- DROP POLICY IF EXISTS "Allow public access to uploads" ON storage.objects;
-- CREATE POLICY "Allow public access to all app buckets" ON storage.objects
-- FOR ALL USING (bucket_id IN ('banners', 'taklim', 'announcements', 'uploads'));

-- ==========================================
-- 3. OPTIONAL: USERS TABLE (if needed for future use)
-- ==========================================

-- Note: Your app currently uses Firebase Firestore for user data
-- This table is optional and only needed if you want to store user data in Supabase too

/*
CREATE TABLE IF NOT EXISTS users (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  uid VARCHAR(255) UNIQUE NOT NULL,
  email VARCHAR(255),
  display_name VARCHAR(255),
  role VARCHAR(50) DEFAULT 'user',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Enable RLS on users table
ALTER TABLE users ENABLE ROW LEVEL SECURITY;

-- Create policy for users table
CREATE POLICY "Users can view own profile" ON users
FOR SELECT USING (auth.uid()::text = uid);

CREATE POLICY "Users can update own profile" ON users
FOR UPDATE USING (auth.uid()::text = uid);

CREATE POLICY "Users can insert own profile" ON users
FOR INSERT WITH CHECK (auth.uid()::text = uid);
*/

-- ==========================================
-- 4. VERIFICATION QUERIES
-- ==========================================

-- Check buckets were created successfully
SELECT id, name, public, file_size_limit
FROM storage.buckets
WHERE id IN ('banners', 'taklim', 'announcements', 'uploads');

-- Check RLS policies were created
SELECT schemaname, tablename, policyname, permissive, roles, cmd, qual
FROM pg_policies
WHERE tablename = 'objects';

-- Success message
DO $$
BEGIN
  RAISE NOTICE '✅ Supabase setup completed successfully!';
  RAISE NOTICE '📦 Created 4 storage buckets: banners, taklim, announcements, uploads';
  RAISE NOTICE '🔐 Applied RLS policies for public access';
  RAISE NOTICE '🚀 Your app should now be able to upload images to Supabase Storage';
END $$;