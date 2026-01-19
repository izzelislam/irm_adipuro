# Banners Bucket Troubleshooting Guide

## 🔍 **Problem**: "Banners bucket not yet created" error persists

Even after creating the `banners` bucket, your app still shows this error. Here's how to fix it:

## 🛠️ **Immediate Solution**

### Step 1: Run the Debug Script
1. Go to your Supabase dashboard: https://oxahjskoyswmqacgirwg.supabase.co
2. Navigate to **SQL Editor**
3. Copy the contents of [`debug_bucket.sql`](debug_bucket.sql)
4. Click **Run**

This script will:
- ✅ Check if the `banners` bucket exists
- ✅ Verify it's set as public
- ✅ Create/update the bucket if missing
- ✅ Set up the correct RLS policies
- ✅ Show detailed status of each step

### Step 2: Verify the Results
Look for these messages in the SQL output:
- ✅ `✅ Banners bucket exists in storage.buckets table`
- ✅ `✅ Banners bucket is public`
- ✅ `✅ Setup completed for banners bucket`

### Step 3: Test Your App
1. Restart your Flutter app
2. Try uploading an image again
3. Check the console logs

## 🔧 **Common Issues & Solutions**

### Issue 1: Bucket exists but not accessible
**Symptom**: Bucket shows in dashboard but app can't access it
**Cause**: Missing or incorrect RLS policies
**Solution**: The debug script will recreate the RLS policy

### Issue 2: Case sensitivity
**Symptom**: Bucket exists with different case (e.g., "Banners" vs "banners")
**Solution**: The debug script ensures the bucket name is exactly `banners`

### Issue 3: Bucket not public
**Symptom**: Access denied when trying to upload
**Solution**: The debug script sets `public = true`

### Issue 4: RLS policies missing
**Symptom**: "permission-denied" errors
**Solution**: The debug script creates the policy:
```sql
CREATE POLICY "Allow public access to banners" ON storage.objects
FOR ALL USING (bucket_id = 'banners');
```

## 📋 **Manual Verification Steps**

After running the debug script, verify in Supabase Dashboard:

### Check Storage Buckets
1. Go to **Storage** section
2. Verify you see the `banners` bucket
3. Click the bucket and check:
   - ✅ **Public bucket** toggle is ON
   - ✅ **File size limit** is set to 5MB

### Check RLS Policies
1. Go to **Storage** > **Policies**
2. Look for policy named: "Allow public access to banners"
3. Verify it's for the `storage.objects` table
4. Check that it allows **ALL** operations for `bucket_id = 'banners'`

## 🧪 **Testing Without the App**

You can test bucket access using curl:

```bash
# Test bucket listing (replace with your actual key)
curl -X GET "https://oxahjskoyswmqacgirwg.supabase.co/storage/v1/object/banners/" \
  -H "apikey: YOUR_ANON_KEY" \
  -H "Authorization: Bearer YOUR_ANON_KEY"
```

Expected result: Empty array `[]` (means bucket is accessible but has no files)

## 🎯 **Expected Console Output**

After running the debug script and restarting your app, you should see:

```
✅ Supabase Storage is properly configured with all required buckets
✅ Bucket "banners" is accessible
🚀 Image upload should now work
```

## 🚨 **If It Still Doesn't Work**

1. **Check SQL output**: Make sure all ✅ messages appear
2. **Verify API keys**: Ensure your app is using the correct anon key
3. **Check app logs**: Look for specific error messages
4. **Refresh browser**: Sometimes the Supabase dashboard needs a refresh

## 📞 **Next Steps**

If the issue persists after running the debug script:
1. Check the SQL output for any error messages
2. Take a screenshot of the Storage section in your Supabase dashboard
3. Share the exact error message from your Flutter app console

The debug script should resolve 99% of bucket access issues by ensuring:
- ✅ Bucket exists with correct name
- ✅ Bucket is public
- ✅ RLS policies are properly configured
- ✅ All settings match what the app expects