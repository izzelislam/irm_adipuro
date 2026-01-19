# Supabase Storage Setup Guide

This guide will help you set up Supabase Storage to store images for the IRM Adipuro app.

## 1. Create Supabase Project

1. Go to [https://supabase.com](https://supabase.com)
2. Sign up or log in to your account
3. Click "New Project"
4. Choose your organization or create a new one
5. Fill in project details:
   - **Project Name**: IRM Adipuro App (or your preferred name)
   - **Database Password**: Choose a strong password
   - **Region**: Choose the nearest region to your users
6. Click "Create new project"
7. Wait for the project to be created (2-3 minutes)

## 2. Get Project Credentials

1. From your Supabase dashboard, go to **Settings** > **API**
2. Copy the following values:
   - **Project URL**: `https://your-project-id.supabase.co`
   - **anon public** key: `eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...`

## 3. Configure Flutter App

1. Add Supabase dependency to `pubspec.yaml`:
```yaml
dependencies:
  supabase_flutter: ^2.3.4
```

2. Run `flutter pub get`

3. Update your `main.dart` to initialize Supabase:
```dart
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://your-project-id.supabase.co',
    anonKey: 'your-anon-key-here',
  );

  runApp(MyApp());
}
```

## 4. Create Storage Buckets

1. From Supabase dashboard, go to **Storage** section
2. Click "Create a new bucket" for each of these buckets:

### Bucket 1: banners
- **Name**: `banners`
- **Public bucket**: ✅ Check this option
- **File size limit**: 5MB

### Bucket 2: taklim
- **Name**: `taklim`
- **Public bucket**: ✅ Check this option
- **File size limit**: 5MB

### Bucket 3: announcements
- **Name**: `announcements`
- **Public bucket**: ✅ Check this option
- **File size limit**: 5MB

### Bucket 4: uploads
- **Name**: `uploads`
- **Public bucket**: ✅ Check this option
- **File size limit**: 5MB

## 5. Set up Row Level Security (RLS) Policies

1. Go to **Storage** > **Policies**
2. For each bucket, add these policies:

### Public Access Policy (for each bucket)
1. Click "New Policy"
2. Select "For full customization"
3. **Policy name**: `Allow public uploads and downloads`
4. **Using function**: `auth.role() = 'anon'`
5. **Policy definition**:
```sql
CREATE POLICY "Allow public uploads and downloads" ON storage.objects
FOR ALL USING (bucket_id = 'your-bucket-name');
```

### Alternative: Allow All Operations
```sql
-- Allow public access to all operations
CREATE POLICY "Allow public access" ON storage.objects
FOR ALL USING (bucket_id IN ('banners', 'taklim', 'announcements', 'uploads'));

-- Allow public uploads
CREATE POLICY "Allow public uploads" ON storage.objects
FOR INSERT WITH CHECK (bucket_id IN ('banners', 'taklim', 'announcements', 'uploads'));

-- Allow public downloads
CREATE POLICY "Allow public downloads" ON storage.objects
FOR SELECT USING (bucket_id IN ('banners', 'taklim', 'announcements', 'uploads'));

-- Allow public updates
CREATE POLICY "Allow public updates" ON storage.objects
FOR UPDATE USING (bucket_id IN ('banners', 'taklim', 'announcements', 'uploads'));

-- Allow public deletions
CREATE POLICY "Allow public deletions" ON storage.objects
FOR DELETE USING (bucket_id IN ('banners', 'taklim', 'announcements', 'uploads'));
```

## 6. Test the Setup

1. Run your Flutter app
2. Try uploading an image from the admin panel
3. Check the Supabase dashboard > Storage to see if the image appears
4. Check the Firestore database to see if the image URL is stored correctly

## 7. Switch to Supabase Storage

To use Supabase instead of Firebase Storage, update your storage configuration:

```dart
import 'package:your_app/data/config/storage_config.dart';

// Switch to Supabase Storage
StorageConfig.setProvider(StorageProvider.supabase);
```

Or temporarily in your code:
```dart
final universalService = UniversalImageUploadService();
await universalService.switchProvider(StorageProvider.supabase);
```

## 8. Troubleshooting

### Common Issues:

1. **"Bucket not found" error**
   - Make sure you created all required buckets
   - Check bucket names match exactly (case-sensitive)

2. **"Permission denied" error**
   - Ensure RLS policies are properly configured
   - Make sure buckets are set as public
   - Check that policies allow the required operations

3. **"Invalid API key" error**
   - Verify your Project URL and anon key are correct
   - Make sure you're using the anon key, not the service role key

4. **"File too large" error**
   - Check file size limits in bucket settings
   - Ensure images are being compressed before upload

5. **Images not displaying**
   - Verify buckets are public
   - Check that CORS is properly configured
   - Make sure image URLs are correctly formatted

### Debug Tips:

1. Enable debug logging in your app:
```dart
await Supabase.initialize(
  url: 'https://your-project-id.supabase.co',
  anonKey: 'your-anon-key',
  debug: true, // Enable debug mode
);
```

2. Check browser console for network errors
3. Use Supabase dashboard to view Storage logs
4. Test file operations directly in Supabase dashboard

## 9. CORS Configuration (Optional)

If you encounter CORS issues, you may need to configure CORS in Supabase:

1. Go to **Settings** > **API**
2. Under "CORS", add your app's domain or use `*` for development
3. Example: `http://localhost:3000`, `https://yourapp.com`

## 10. Environment Variables (Recommended)

For better security, store your Supabase credentials in environment variables:

Create `.env` file:
```
SUPABASE_URL=https://your-project-id.supabase.co
SUPABASE_ANON_KEY=your-anon-key-here
```

Use `flutter_dotenv` package to load them in your app.

## Security Notes

- Never expose your service role key in client-side code
- Use RLS policies to control access to storage buckets
- Consider implementing user authentication for production apps
- Regular bucket size and usage monitoring
- Set appropriate file size limits
- Validate file types before upload

## Need Help?

- [Supabase Documentation](https://supabase.com/docs)
- [Supabase Storage Guide](https://supabase.com/docs/guides/storage)
- [Flutter Supabase Package](https://pub.dev/packages/supabase_flutter)