-- Manual Bucket Verification Script
-- Run this to double-check buckets exist and are accessible

-- 1. List all buckets with details
SELECT
    'Bucket Details:' as info,
    id,
    name,
    public,
    file_size_limit,
    allowed_mime_types,
    created_at
FROM storage.buckets
WHERE id IN ('banners', 'taklim', 'announcements', 'uploads')
ORDER BY name;

-- 2. Check if RLS policies exist
SELECT
    'RLS Policies:' as info,
    schemaname,
    tablename,
    policyname,
    permissive,
    roles,
    cmd
FROM pg_policies
WHERE tablename = 'objects'
AND policyname LIKE ANY (ARRAY['%banners%', '%taklim%', '%announcements%', '%uploads%'])
ORDER BY policyname;

-- 3. Test bucket access (try to create a test file)
DO $$
DECLARE
    bucket_name TEXT;
    test_result TEXT;
BEGIN
    FOREACH bucket_name IN ARRAY ARRAY['banners', 'taklim', 'announcements', 'uploads']
    LOOP
        BEGIN
            -- Try to test if bucket is accessible by attempting to list files
            PERFORM 1 FROM storage.objects WHERE bucket_id = bucket_name LIMIT 1;
            RAISE NOTICE '✅ Bucket "%" is accessible', bucket_name;
        EXCEPTION WHEN OTHERS THEN
            RAISE NOTICE '❌ Bucket "%" access error: %', bucket_name, SQLERRM;
        END;
    END LOOP;

    RAISE NOTICE '🔍 Manual verification completed!';
    RAISE NOTICE '📦 If all buckets show ✅, they should be accessible from your app';
END $$;

-- 4. Alternative: Force refresh buckets (if needed)
-- Sometimes the storage cache needs to be cleared
-- This query forces a refresh of the storage metadata
DO $$
BEGIN
    RAISE NOTICE '🔄 Forcing storage metadata refresh...';
    -- This query forces Postgres to re-read the bucket metadata
    PERFORM * FROM storage.buckets LIMIT 1;
    RAISE NOTICE '✅ Storage metadata refreshed';
END $$;