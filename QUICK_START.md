# 🚀 Quick Start - Sistem Autentikasi

## Setup Awal

### 1. Install Dependencies
```bash
flutter pub get
```

Pastikan `pubspec.yaml` sudah memiliki:
```yaml
dependencies:
  shared_preferences: ^2.0.0
  http: ^0.13.0
```

### 2. Konfigurasi IP Server LAN
Edit file: `lib/services/lan_buzzer_service.dart`

Ubah IP server ke IP yang benar:
```dart
static const String _lanServerUrl = 'http://192.168.1.100:3000'; // Ganti dengan IP server
```

### 3. Run Backend Server
```bash
# Terminal 1
node server.js
# Output: LAN Server running on http://0.0.0.0:3000
```

### 4. Run Flutter App
```bash
# Terminal 2
flutter run -d chrome  # atau -d android/ios
```

## Testing Aplikasi

### Scenario 1: Login Admin & Create Team

#### Step 1: Login Admin
1. App buka, klik **"ADMIN"**
2. Input password: **`admin123`**
3. Klik **"MASUK"**
4. ✅ Masuk ke AdminView

#### Step 2: Create Team
1. Cari **"TEAM MANAGEMENT"** di admin view
2. Input:
   - **School Name**: `SMA Test 1`
   - **Team Name**: (kosongkan, akan auto jadi "Tim A")
   - **Color**: Pilih salah satu
3. Klik **"Tambah Team"**
4. ✅ Modal muncul dengan token (misal: **`1234`**)
5. **Copy token** untuk step selanjutnya

#### Step 3: Create Tim Lainnya (Optional)
Repeat Step 2 untuk create multiple teams. Setiap team akan dapat token unik.

---

### Scenario 2: Login Peserta & Press Buzzer

#### Step 1: Login Peserta
1. **Clear session** (buka tab baru atau fresh app)
2. App buka, klik **"PESERTA"**
3. Input:
   - **Team ID**: (lihat saat create team, format: `team_xxxxxxxxxx`)
   - **Token**: (4 digit dari modal, contoh: `1234`)
4. Klik **"MASUK"**
5. ✅ Masuk ke BuzzerView

#### Step 2: Press Buzzer
1. Di BuzzerView, lihat **"GIANT BUZZER BUTTON"**
2. Klik tombol buzzer
3. ✅ Button merespons (color change, status update)
4. ✅ Server mencatat team sebagai pemenang (jika belum lock)

#### Step 3: Validasi Token
Untuk test validasi token:
1. Ubah 1 digit token di login form (misal: `1234` → `1235`)
2. Login
3. Klik buzzer
4. ❌ Akan error "Invalid token"

---

### Scenario 3: Login Juri (Preparasi)

#### Step 1: Login Juri
1. Clear session
2. App buka, klik **"JURI"**
3. Input:
   - **Judge ID**: `judge1` (bisa apa saja)
   - **Token**: (belum ada di UI, untuk now gunakan placeholder)
4. Klik **"MASUK"**
5. ⏳ Status: JudgeView belum full auth (akan di-implement next)

---

## Testing dengan Postman/cURL (LAN Server)

### Register Buzzer
```bash
curl -X POST http://localhost:3000/auth/register-buzzer \
  -H "Content-Type: application/json" \
  -d '{"teamId":"team_123","token":"1234"}'
```

Response:
```json
{
  "success": true,
  "message": "Buzzer registered successfully",
  "teamId": "team_123"
}
```

### Press Buzzer
```bash
curl "http://localhost:3000/buzz?team=team_123&token=1234"
```

Response (First Buzz):
```json
{
  "success": true,
  "message": "Buzz registered successfully",
  "winner": "team_123"
}
```

Response (Already Locked):
```json
{
  "success": false,
  "message": "Buzzer already locked",
  "winner": "team_123"
}
```

### Invalid Token
```bash
curl "http://localhost:3000/buzz?team=team_123&token=9999"
```

Response:
```json
{
  "success": false,
  "message": "Invalid token for team",
  "winner": ""
}
```

### Get Status
```bash
curl http://localhost:3000/status
```

Response:
```json
{
  "isLocked": true,
  "winner": "team_123"
}
```

### Reset Buzzer
```bash
curl http://localhost:3000/reset
```

Response:
```json
{
  "success": true
}
```

---

## Common Issues & Solutions

### ❌ "Connection refused" / "Failed to connect server"
**Penyebab**: Server tidak running atau IP salah

**Solusi**:
1. Verify server running: `node server.js`
2. Check IP di `lan_buzzer_service.dart`
3. Ping server: `ping 192.168.1.100`
4. Check firewall

### ❌ Token tidak muncul di modal
**Penyebab**: Firebase write failed atau TokenGenerator error

**Solusi**:
1. Check browser console untuk errors
2. Verify Firebase Realtime Database permissions
3. Check token generation di `TokenGenerator.generateBuzzerToken()`

### ❌ Admin password salah
**Default**: `admin123`

**Ubah**: Edit `lib/views/admin/admin_login_view.dart`
```dart
static const String _adminPassword = 'new_password_here';
```

### ❌ Session hilang saat app restart
**Penyebab**: SharedPreferences tidak terload

**Solusi**:
1. Clear app cache: `flutter clean`
2. Verify `shared_preferences` dependency
3. Check `AuthProvider.initialize()` di `main.dart`

### ❌ Team ID tidak cocok
**Solusi**:
1. Cek format Team ID saat create (biasanya: `team_xxxxxxxxxx`)
2. Jangan typo saat input di login form
3. ID case-sensitive

### ❌ Buzzer button tidak respond
**Penyebab**: LAN server tidak terhubung

**Solusi**:
1. Check server running
2. Check IP configuration
3. Try direct press dengan hardcoded token
4. Check network connection

---

## File Penting untuk Debugging

```
lib/
├── providers/auth_provider.dart          # Auth state & login logic
├── services/lan_buzzer_service.dart     # API calls ke server
├── models/auth_model.dart                # Token generation
├── views/
│   ├── admin/admin_login_view.dart
│   ├── judge/judge_login_view.dart
│   └── buzzer/buzzer_login_view.dart
└── main.dart                             # App initialization

server.js                                  # Backend token validation
```

## Logs & Monitoring

### Enable Debug Logs (Optional)
Edit `lan_buzzer_service.dart`:
```dart
Future<bool> pressBuzzer({...}) async {
  try {
    print('🔔 Pressing buzzer: $teamId, $token');
    final response = await http.get(
      Uri.parse('$_lanServerUrl/buzz?team=$teamId&token=$token'),
    );
    print('✅ Response: ${response.body}');
    return data['success'] ?? false;
  } catch (e) {
    print('❌ Error: $e');
    return false;
  }
}
```

### Firebase Console
Cek database changes:
1. Buka [Firebase Console](https://console.firebase.google.com)
2. Pilih project
3. Realtime Database → teams
4. Lihat team dan authToken

---

## Next Test Cases

- [ ] Create 5 teams dengan different colors
- [ ] Login dengan team 1, team 2, team 3 simultaneously
- [ ] Press buzzer dari team 1 (should success)
- [ ] Press buzzer dari team 2 (should fail - already locked)
- [ ] Reset buzzer dari admin
- [ ] Press buzzer lagi dari team 3 (should success)
- [ ] Login admin with wrong password (should fail)
- [ ] Login buzzer dengan wrong token (should fail)
- [ ] Logout dan login kembali (session should restore)

---

## Dokumentasi Lengkap

Untuk docs lebih lengkap, lihat:
- **`AUTHENTICATION.md`** - Dokumentasi sistem lengkap
- **`IMPLEMENTATION_SUMMARY.md`** - Ringkasan perubahan file
- **`README.md`** - Project overview

---

**Happy Testing! 🎉**

Need help? Check the docs atau lihat console logs untuk error details.
