-- Quick Bucket Check & Fix Script
-- Run this in Supabase Dashboard > SQL Editor

-- Check what buckets currently exist
SELECT
    id,
    name,
    public,
    file_size_limit,
    created_at
FROM storage.buckets
ORDER BY created_at;

-- Create missing buckets if they don't exist
INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES
    ('banners', 'banners', true, 5242880, ARRAY['image/*']),
    ('taklim', 'taklim', true, 5242880, ARRAY['image/*']),
    ('announcements', 'announcements', true, 5242880, ARRAY['image/*']),
    ('uploads', 'uploads', true, 5242880, ARRAY['image/*'])
ON CONFLICT (id) DO UPDATE SET
    public = EXCLUDED.public,
    file_size_limit = EXCLUDED.file_size_limit,
    allowed_mime_types = EXCLUDED.allowed_mime_types;

-- Create RLS policies for all buckets
DROP POLICY IF EXISTS "Allow public access to banners" ON storage.objects;
DROP POLICY IF EXISTS "Allow public access to taklim" ON storage.objects;
DROP POLICY IF EXISTS "Allow public access to announcements" ON storage.objects;
DROP POLICY IF EXISTS "Allow public access to uploads" ON storage.objects;

CREATE POLICY "Allow public access to banners" ON storage.objects
FOR ALL USING (bucket_id = 'banners');

CREATE POLICY "Allow public access to taklim" ON storage.objects
FOR ALL USING (bucket_id = 'taklim');

CREATE POLICY "Allow public access to announcements" ON storage.objects
FOR ALL USING (bucket_id = 'announcements');

CREATE POLICY "Allow public access to uploads" ON storage.objects
FOR ALL USING (bucket_id = 'uploads');

-- Verify final state
SELECT
    'Final bucket count: ' || COUNT(*) || ' buckets created successfully' as status
FROM storage.buckets
WHERE id IN ('banners', 'taklim', 'announcements', 'uploads');

-- Show success message
DO $$
BEGIN
    RAISE NOTICE '✅ Bucket setup completed!';
    RAISE NOTICE '📦 All 4 buckets should now be available';
    RAISE NOTICE '🔐 RLS policies applied for public access';
    RAISE NOTICE '🚀 Your app should now pass the configuration check';
END $$;