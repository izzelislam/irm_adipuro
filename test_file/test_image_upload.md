# Test Image Upload Steps

## After creating buckets and RLS policies, test your upload:

### Option 1: From your Flutter app
1. Run your Flutter app: `flutter run`
2. Navigate to admin panel
3. Try uploading an image
4. Check console logs for any errors

### Option 2: Manual API test (using curl)
```bash
# Test by creating a small test image file
echo "test image data" > test.txt

# Upload test file to banners bucket
curl -X POST "https://oxahjskoyswmqacgirwg.supabase.co/storage/v1/object/banners/test.txt" \
  -H "apikey: eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im94YWhqc2tveXN3bXFhY2dpcndnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTkzMzg4NDgsImV4cCI6MjA3NDkxNDg0OH0.N4erDK6RXXFhg8LePocflJtHgR9EWJtsZKnxzqfiHnc" \
  -H "Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im94YWhqc2tveXN3bXFhY2dpcndnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTkzMzg4NDgsImV4cCI6MjA3NDkxNDg0OH0.N4erDK6RXXFhg8LePocflJtHgR9EWJtsZKnxzqfiHnc" \
  -H "Content-Type: text/plain" \
  --data-binary @test.txt

# List files in bucket
curl -X GET "https://oxahjskoyswmqacgirwg.supabase.co/storage/v1/object/banners/" \
  -H "apikey: eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im94YWhqc2tveXN3bXFhY2dpcndnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTkzMzg4NDgsImV4cCI6MjA3NDkxNDg0OH0.N4erDK6RXXFhg8LePocflJtHgR9EWJtsZKnxzqfiHnc" \
  -H "Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im94YWhqc2tveXN3bXFhY2dpcndnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTkzMzg4NDgsImV4cCI6MjA3NDkxNDg0OH0.N4erDK6RXXFhg8LePocflJtHgR9EWJtsZKnxzqfiHnc"

# Clean up test file
rm test.txt
```

### Expected Results:
- Upload should return 200 OK status
- File should appear in Supabase Dashboard > Storage > [bucket name]
- Public URL should be accessible

### Common Errors & Solutions:
1. **"bucket-not-found"** → Create the missing bucket
2. **"permission-denied"** → Check RLS policies
3. **"unauthorized"** → Verify API key and authorization header
4. **"file-too-large"** → Check file size limits (5MB)