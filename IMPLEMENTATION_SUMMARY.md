# Changelog - Sistem Autentikasi

## Ringkasan Perubahan

Sistem autentikasi lengkap telah ditambahkan ke aplikasi untuk membatasi akses berdasarkan role/peran pengguna. Setiap role memiliki token/credential unik dan sistem validasi di backend.

## File-File Baru

### Models
- **`lib/models/auth_model.dart`** - AuthModel, TokenGenerator untuk generate token per role

### Providers
- **`lib/providers/auth_provider.dart`** - State management untuk autentikasi, session handling

### Services
- **`lib/services/lan_buzzer_service.dart`** - API client untuk komunikasi dengan LAN server dengan validasi token

### Views (Login Screens)
- **`lib/views/admin/admin_login_view.dart`** - Login screen untuk admin dengan password input
- **`lib/views/judge/judge_login_view.dart`** - Login screen untuk juri dengan judge ID + token
- **`lib/views/buzzer/buzzer_login_view.dart`** - Login screen untuk peserta dengan team ID + 4-digit token

### Enums
- **`lib/core/enums/user_role.dart`** - Enum untuk user roles (admin, judge, team, guest)

### Documentation
- **`AUTHENTICATION.md`** - Dokumentasi lengkap sistem autentikasi

## File-File yang Dimodifikasi

### `lib/main.dart`
- Tambah `AuthProvider` ke MultiProvider
- Ganti `initialRoute` dengan custom home widget `_AppHome`
- Tambah `_AppHome` widget yang handle auth initialization
- Tambah `_LoginChooserView` untuk memilih role login
- Tambah `_LoginButton` widget untuk button di login chooser

### `lib/models/team_model.dart`
- Tambah field `authToken: String` untuk menyimpan token buzzer
- Update `TeamModel()` constructor
- Update `TeamModel.initial()`
- Update `TeamModel.fromMap()`

### `lib/services/team_service.dart`
- Import `TokenGenerator` dari `auth_model.dart`
- Update `createTeam()` method untuk:
  - Generate 4-digit token menggunakan `TokenGenerator.generateBuzzerToken()`
  - Return token dari method (sebelumnya `Future<void>`, sekarang `Future<String>`)
  - Simpan token ke Firebase saat create team

### `lib/providers/team_provider.dart`
- Update `createTeam()` method untuk:
  - Return `String?` (token) instead of `void`
  - Capture token dari `_service.createTeam()`

### `lib/views/admin/widgets/team_management_panel.dart`
- Update `_addTeam()` method menjadi `async`
- Capture token dari `teamProvider.createTeam()`
- Tambah call ke `_showTokenDialog()` setelah team berhasil dibuat
- Tambah method `_showTokenDialog()` untuk menampilkan modal dengan token

### `lib/core/routes/app_routes.dart`
- Tambah import untuk login views
- Tambah constant untuk login routes: `adminLogin`, `buzzerLogin`, `judgeLogin`
- Tambah route mapping di `routes` map
- Update `onGenerateRoute()` untuk handle login routes

### `server.js` (Backend)
- Tambah `activeBuzzers` map untuk simpan token yang registered
- Tambah `POST /auth/register-buzzer` endpoint
- Update `GET /buzz` endpoint untuk validasi token sebelum buzz
- Tambah `POST /auth/unregister-buzzer` endpoint
- Tambah error messages ke responses

## Alur Autentikasi

### Startup App
```
App Start
  ↓
AuthProvider.initialize()
  ├─ Load dari SharedPreferences
  ├─ Ada session → Route ke view sesuai role
  └─ Tidak ada → Show LoginChooserView
```

### Create Team & Bagikan Token
```
AdminView → Team Management
  ↓
Input team details & click "Tambah"
  ↓
TokenGenerator.generateBuzzerToken() → 4-digit token
  ↓
Save ke Firebase + return token
  ↓
Show modal dengan token untuk di-share ke peserta
```

### Buzzer Login
```
LoginChooserView → Click "PESERTA"
  ↓
BuzzerLoginView: Input Team ID + 4-digit Token
  ↓
AuthProvider.loginTeam()
  ↓
LANBuzzerService.registerBuzzer() → Daftar ke server
  ↓
Save session ke SharedPreferences
  ↓
Navigate ke BuzzerView
```

### Press Buzzer
```
BuzzerView: User press buzzer button
  ↓
LANBuzzerService.pressBuzzer(teamId, token)
  ↓
Server validasi token
  ├─ Valid → Lock buzzer & return success
  └─ Invalid → Return error
```

## Token System

### Buzzer Token (Team)
- **Format**: 4 digit numeric (0000-9999)
- **Generator**: `TokenGenerator.generateBuzzerToken()`
- **Penyimpanan**: Firebase `teams/{teamId}/authToken`
- **Contoh**: `1234`

### Judge Token
- **Format**: 6 karakter alphanumeric
- **Generator**: `TokenGenerator.generateJudgeToken()`
- **Status**: Ready untuk di-implement
- **Contoh**: `ABC123`

### Admin Password
- **Current**: Hardcoded `admin123` (untuk demo)
- **Lokasi**: `lib/views/admin/admin_login_view.dart`
- **Rekomendasi**: Ubah sebelum production

## Konfigurasi

### 1. Update IP LAN Server
File: `lib/services/lan_buzzer_service.dart`
```dart
static const String _lanServerUrl = 'http://192.168.1.100:3000'; // UBAH INI
```
Sesuaikan dengan IP server LAN yang sesungguhnya.

### 2. Update Admin Password (Optional)
File: `lib/views/admin/admin_login_view.dart`
```dart
static const String _adminPassword = 'admin123'; // UBAH INI
```

### 3. Dependencies (pastikan sudah ada di pubspec.yaml)
```yaml
shared_preferences: ^2.0.0
http: ^0.13.0
```

## Testing Flow

### 1. Login Admin
1. App buka → Click "ADMIN"
2. Input password: `admin123`
3. Click "MASUK"
4. Masuk AdminView

### 2. Create Team & Get Token
1. Di AdminView → Scroll ke Team Management
2. Input School Name, Team Name, Color
3. Click "Tambah Team"
4. Modal muncul dengan token (misal: `1234`)
5. Copy token untuk di-share ke peserta

### 3. Login Peserta
1. Logout dari admin (clear session)
2. App buka → Click "PESERTA"
3. Input Team ID: (sesuai saat create team)
4. Input Token: (sesuai di modal, contoh: `1234`)
5. Click "MASUK"
6. Masuk BuzzerView

### 4. Press Buzzer
1. Di BuzzerView → Click buzzer button
2. Buzzer terekam di server dengan validasi token

## Keamanan

✅ **Implemented:**
- Token per-request ke server
- Server-side token validation
- Session storage di SharedPreferences
- Role-based access control

⚠️ **Improvements Direkomendasikan:**
- Replace hardcoded admin password dengan Firebase Auth
- Implement JWT token
- Add session expiry/timeout
- Use flutter_secure_storage untuk sensitive data
- Add rate limiting untuk login attempts
- Add audit logging

## Database Schema (Firebase Realtime)

```json
{
  "teams": {
    "team_123": {
      "name": "Tim A",
      "schoolName": "SMA Negeri 1",
      "authToken": "1234",
      "score": 10,
      "buzzerStatus": "waiting",
      "colorHex": "#F7B999",
      "isActive": true
    }
  }
}
```

## API Endpoints (LAN Server)

```javascript
// Register buzzer untuk validasi
POST /auth/register-buzzer
Body: { teamId, token }
Response: { success, message, teamId }

// Press buzzer dengan token
GET /buzz?team=team_123&token=1234
Response: { success, message, winner }

// Unregister buzzer saat logout
POST /auth/unregister-buzzer
Body: { teamId }
Response: { success, message }

// Get status
GET /status
Response: { isLocked, winner }

// Reset buzzer
GET /reset
Response: { success }
```

## Troubleshooting

### ❌ Token tidak muncul di modal
- Check console untuk errors
- Verify Firebase Realtime Database write permission
- Check TokenGenerator.generateBuzzerToken() di-call

### ❌ Buzzer login gagal
- Verify Team ID benar
- Verify token 4 digit sesuai (case-sensitive)
- Check network connection

### ❌ LAN Server not responding
- Verify IP di lan_buzzer_service.dart
- Check server.js running
- Ping server dari device
- Check firewall settings

### ❌ Session hilang saat restart
- Check shared_preferences dependency
- Verify AuthProvider.initialize() di-call
- Check logs untuk SharedPreferences errors

## Next Steps

1. **Firebase Authentication**: Replace hardcoded dengan Firebase Auth
2. **Judge Token Management**: Implement management untuk judge tokens
3. **JWT Implementation**: Use JWT untuk stateless authentication
4. **Security Audit**: Review dan harden security rules
5. **Monitoring**: Add analytics untuk track login attempts
6. **Admin UI**: Add admin panel untuk manage users & tokens

---

**Status**: ✅ Ready untuk testing  
**Version**: 1.0  
**Last Updated**: 2026-05-28
