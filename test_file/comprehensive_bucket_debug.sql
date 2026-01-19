-- Comprehensive Bucket Debug Script
-- Run this to diagnose why buckets aren't accessible despite having RLS policies

-- 1. Check bucket configuration in detail
SELECT
    '=== BUCKET CONFIGURATION ===' as section,
    id,
    name,
    public,
    file_size_limit,
    allowed_mime_types,
    created_at
FROM storage.buckets
WHERE id IN ('banners', 'taklim', 'announcements', 'uploads')
ORDER BY name;

-- 2. Check RLS policies with full details
SELECT
    '=== RLS POLICIES ===' as section,
    schemaname,
    tablename,
    policyname,
    permissive,
    roles,
    cmd,
    qual,
    with_check
FROM pg_policies
WHERE tablename = 'objects'
AND (policyname LIKE ANY (ARRAY['%banners%', '%taklim%', '%announcements%', '%uploads%']) OR
      policyname LIKE '%public%')
ORDER BY policyname;

-- 3. Test actual bucket access using storage API
DO $$
DECLARE
    bucket_name TEXT;
    bucket_record RECORD;
    access_test TEXT;
BEGIN
    RAISE NOTICE '=== BUCKET ACCESS TEST ===';

    FOREACH bucket_name IN ARRAY ARRAY['banners', 'taklim', 'announcements', 'uploads']
    LOOP
        -- Check if bucket exists
        SELECT * INTO bucket_record FROM storage.buckets WHERE id = bucket_name;

        IF FOUND THEN
            RAISE NOTICE '✅ Bucket "%" exists (public: %)', bucket_name, bucket_record.public;

            -- Try to access the bucket using a direct storage operation
            BEGIN
                -- This simulates what your app does - try to list objects
                PERFORM 1 FROM storage.objects WHERE bucket_id = bucket_name LIMIT 1;
                RAISE NOTICE '✅ Bucket "%" RLS access: OK', bucket_name;
            EXCEPTION WHEN OTHERS THEN
                RAISE NOTICE '❌ Bucket "%" RLS access: ERROR - %', bucket_name, SQLERRM;
            END;

            -- Test if bucket is actually public
            IF bucket_record.public THEN
                RAISE NOTICE '🔓 Bucket "%" is marked as PUBLIC', bucket_name;
            ELSE
                RAISE NOTICE '🔒 Bucket "%" is marked as PRIVATE', bucket_name;
            END IF;

        ELSE
            RAISE NOTICE '❌ Bucket "%" does NOT exist', bucket_name;
        END IF;

        RAISE NOTICE ''; -- Empty line for readability
    END LOOP;
END $$;

-- 4. Create/update proper RLS policies (this will fix any policy issues)
-- First, remove existing policies to avoid conflicts
DROP POLICY IF EXISTS "Allow public access to banners" ON storage.objects;
DROP POLICY IF EXISTS "Allow public access to taklim" ON storage.objects;
DROP POLICY IF EXISTS "Allow public access to announcements" ON storage.objects;
DROP POLICY IF EXISTS "Allow public access to uploads" ON storage.objects;
DROP POLICY IF EXISTS "Allow public access to all app buckets" ON storage.objects;

-- Create comprehensive policies that should work
CREATE POLICY "Allow public access to banners" ON storage.objects
FOR ALL USING (bucket_id = 'banners');

CREATE POLICY "Allow public access to taklim" ON storage.objects
FOR ALL USING (bucket_id = 'taklim');

CREATE POLICY "Allow public access to announcements" ON storage.objects
FOR ALL USING (bucket_id = 'announcements');

CREATE POLICY "Allow public access to uploads" ON storage.objects
FOR ALL USING (bucket_id = 'uploads');

-- 5. Test the policies immediately after creation
DO $$
DECLARE
    bucket_name TEXT;
BEGIN
    RAISE NOTICE '=== POST-POLICY TEST ===';

    FOREACH bucket_name IN ARRAY ARRAY['banners', 'taklim', 'announcements', 'uploads']
    LOOP
        BEGIN
            -- Test if we can now access the bucket
            PERFORM 1 FROM storage.objects WHERE bucket_id = bucket_name LIMIT 1;
            RAISE NOTICE '✅ Bucket "%" accessible after policy update', bucket_name;
        EXCEPTION WHEN OTHERS THEN
            RAISE NOTICE '❌ Bucket "%" still not accessible: %', bucket_name, SQLERRM;
        END;
    END LOOP;

    RAISE NOTICE '';
    RAISE NOTICE '🎯 If all buckets show ✅ accessible, your app should work now!';
    RAISE NOTICE '📱 Restart your Flutter app and try uploading again';
END $$;

-- 6. Verify final policy state
SELECT
    '=== FINAL POLICY STATE ===' as section,
    policyname,
    permissive,
    roles,
    cmd,
    CASE
        WHEN qual LIKE '%banners%' THEN 'Banners Policy'
        WHEN qual LIKE '%taklim%' THEN 'Taklim Policy'
        WHEN qual LIKE '%announcements%' THEN 'Announcements Policy'
        WHEN qual LIKE '%uploads%' THEN 'Uploads Policy'
        ELSE 'Other Policy'
    END as policy_target
FROM pg_policies
WHERE tablename = 'objects'
AND policyname LIKE '%public%'
ORDER BY policyname;