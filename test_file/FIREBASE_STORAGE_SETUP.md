# Firebase Storage Setup Guide

## 🚨 Error yang Muncul
```
/firebase_storage/object-not-found, not object exist at the desired reference
```

## 🔧 Solusi - Setup Firebase Storage

### 1. Buka Firebase Console
1. Buka [Firebase Console](https://console.firebase.google.com)
2. Pilih project Anda (`irm_adipuro`)
3. Di menu kiri, pilih **Storage**

### 2. Aktifkan Firebase Storage
1. Klik tombol **"Get Started"**
2. Pilih **"Start in test mode"** (untuk development)
3. Klik **"Next"**
4. Pilih lokasi server (disarankan `us-central1`)
5. Klik **"Done"**

### 3. Konfigurasi Security Rules
Setelah Storage aktif, klik tab **"Rules"** dan ganti dengan rules berikut:

```firebase
rules_version = '2';
service firebase.storage {
  match /{allPaths=**} {
    // Hanya authenticated users yang bisa read/write
    allow read, write: if request.auth != null;

    // Untuk development, bisa menggunakan:
    // allow read, write: if true;

    // Untuk production, gunakan:
    // allow read, write: if request.auth != null;
  }
}
```

### 4. Publish Rules
1. Klik tombol **"Publish"**
2. Konfirmasi dengan mengklik **"Publish"** lagi

### 5. Verifikasi Setup
Buka aplikasi Anda dan coba upload gambar. Jika masih error, periksa:

- ✅ Storage sudah aktif di Firebase Console
- ✅ Security rules sudah dipublish
- ✅ User sudah login (authenticated)
- ✅ Firebase project configuration benar

## 📱 Testing Firebase Storage Connection

Gunakan debug log untuk melihat detail error:

```dart
// Di ImageUploadService, check method akan menampilkan detail error
final result = await imageUploadService.checkStorageConfiguration();
print(result);
```

## 🛠️ Common Issues & Solutions

### Issue 1: "no-default-bucket"
**Error**: Firebase Storage tidak dikonfigurasi
**Solution**: Ikuti langkah 1-2 di atas

### Issue 2: "permission-denied"
**Error**: User tidak memiliki akses
**Solution**:
- Pastikan user sudah login
- Periksa security rules
- Pastikan rules sudah dipublish

### Issue 3: "unauthorized"
**Error**: Configuration Firebase salah
**Solution**:
- Periksa `google-services.json` (Android)
- Periksa `GoogleService-Info.plist` (iOS)
- Jalankan `flutterfire configure`

### Issue 4: "object-not-found"
**Error**: Storage path tidak valid
**Solution**:
- Pastikan folder path tidak ada karakter spesial
- Gunakan folder yang sudah ada (`banner_images`, `taklim_images`)

## 📁 Folder Structure yang Digunakan

```
firebase_storage/
├── banner_images/
│   ├── 1234567890_banner1.jpg
│   └── 1234567891_banner2.jpg
└── taklim_images/
    ├── 1234567892_kajian1.jpg
    └── 1234567893_kajian2.jpg
```

## 🎯 Quick Test

Setelah setup selesai, test dengan:

1. **Buka Admin Panel**
2. **Klik Tab Banner** atau **Taklim**
3. **Klik "Tambah Banner"** atau "Tambah Jadwal Taklim"
4. **Klik area "Tambah Gambar"**
5. **Pilih gambar dari galeri/kamera**
6. **Tunggu hingga upload selesai**

Jika berhasil, Anda akan melihat:
- ✅ Preview gambar muncul
- ✅ Progress indicator selama upload
- ✅ "Gambar berhasil diupload!" message
- ✅ Gambar tersimpan di Firestore dan Firebase Storage

## 🆘 Jika Masih Error

Jika masih mengalami error:

1. **Check debug console** untuk detail error
2. **Restart aplikasi** setelah setup Firebase Storage
3. **Pastikan user sudah login** sebelum mencoba upload
4. **Check Firebase Console** untuk Storage status

## 📞 Bantuan Tambahan

Jika semua langkah di atas sudah dilakukan tapi masih error, screenshot error message dan Firebase Console Storage tab, lalu share untuk bantuan lebih lanjut.