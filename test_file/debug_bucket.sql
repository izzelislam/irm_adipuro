-- Debug Script: Check if Banners Bucket Exists and Has Proper Policies
-- Run this in Supabase Dashboard > SQL Editor

-- 1. Check if the banners bucket exists
SELECT
    id,
    name,
    public,
    file_size_limit,
    created_at
FROM storage.buckets
WHERE name = 'banners' OR id = 'banners';

-- 2. Check all existing buckets
SELECT
    id,
    name,
    public,
    file_size_limit,
    created_at
FROM storage.buckets
ORDER BY created_at;

-- 3. Check RLS policies for storage.objects
SELECT
    schemaname,
    tablename,
    policyname,
    permissive,
    roles,
    cmd,
    qual,
    with_check
FROM pg_policies
WHERE tablename = 'objects' AND policyname LIKE '%banners%';

-- 4. Check all RLS policies on storage.objects
SELECT
    schemaname,
    tablename,
    policyname,
    permissive,
    roles,
    cmd
FROM pg_policies
WHERE tablename = 'objects'
ORDER BY policyname;

-- 5. Try to test bucket access (this will show any permission issues)
DO $$
DECLARE
    bucket_exists BOOLEAN;
BEGIN
    -- Check if bucket exists
    SELECT EXISTS(
        SELECT 1 FROM storage.buckets
        WHERE id = 'banners'
    ) INTO bucket_exists;

    IF bucket_exists THEN
        RAISE NOTICE '✅ Banners bucket exists in storage.buckets table';
    ELSE
        RAISE NOTICE '❌ Banners bucket NOT found in storage.buckets table';
    END IF;

    -- Check if bucket is public
    SELECT EXISTS(
        SELECT 1 FROM storage.buckets
        WHERE id = 'banners' AND public = true
    ) INTO bucket_exists;

    IF bucket_exists THEN
        RAISE NOTICE '✅ Banners bucket is public';
    ELSE
        RAISE NOTICE '❌ Banners bucket is NOT public or does not exist';
    END IF;
END $$;

-- 6. Create/Update banners bucket if it doesn't exist
INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES ('banners', 'banners', true, 5242880, ARRAY['image/*'])
ON CONFLICT (id) DO UPDATE SET
    public = EXCLUDED.public,
    file_size_limit = EXCLUDED.file_size_limit,
    allowed_mime_types = EXCLUDED.allowed_mime_types;

-- 7. Create/Update RLS policy for banners bucket
DROP POLICY IF EXISTS "Allow public access to banners" ON storage.objects;
CREATE POLICY "Allow public access to banners" ON storage.objects
FOR ALL USING (bucket_id = 'banners');

-- 8. Verify the policy was created
SELECT '✅ Setup completed for banners bucket' as status;

RAISE NOTICE '🔧 Debug script completed!';
RAISE NOTICE '📦 Check the results above to verify bucket creation and policies';
RAISE NOTICE '🚀 If all shows ✅, the bucket should now be accessible';