# Sistem Autentikasi Aplikasi Cerdas Cermat Pramuka

## Overview

Sistem autentikasi telah ditambahkan untuk membatasi akses ke aplikasi berdasarkan role/peran:
- **Admin**: Mengelola team, pertanyaan, dan kontrol buzzer
- **Judge (Juri)**: Memberikan score dan suara untuk team
- **Team (Peserta)**: Menggunakan buzzer untuk menjawab pertanyaan

## Komponen Sistem

### 1. Models & Enums

#### `lib/models/auth_model.dart`
- `AuthModel`: Menyimpan informasi autentikasi (userId, type, token, createdAt)
- `TokenGenerator`: Generate token untuk setiap role:
  - **Buzzer Token** (Team): 4 digit numeric (misal: `1234`)
  - **Judge Token**: 6 karakter alphanumeric (misal: `ABC123`)
  - **Admin Token**: 8 karakter (currently hardcoded: `admin123`)

#### `lib/core/enums/user_role.dart`
- `UserRole`: Enum untuk role pengguna (admin, judge, team, guest)

### 2. Provider & State Management

#### `lib/providers/auth_provider.dart`
Mengelola autentikasi dan session:
- `initialize()`: Load auth dari SharedPreferences saat startup
- `loginAdmin(password)`: Login sebagai admin
- `loginJudge(judgeId, token)`: Login sebagai juri
- `loginTeam(teamId, token)`: Login sebagai team/peserta
- `logout()`: Clear session

State yang disimpan:
- User ID
- User Type (role)
- Token
- Created At timestamp

### 3. Login Views

Tiga halaman login terpisah:

#### `lib/views/admin/admin_login_view.dart`
- Input: Password Admin
- Demo password: `admin123`
- Masuk ke AdminView setelah login

#### `lib/views/judge/judge_login_view.dart`
- Input: Judge ID + Token (6 karakter)
- Masuk ke JudgeView setelah login

#### `lib/views/buzzer/buzzer_login_view.dart`
- Input: Team ID + Token (4 digit)
- Masuk ke BuzzerView setelah login

#### Login Chooser (`_LoginChooserView` di main.dart)
- Halaman pertama yang muncul
- User memilih role: Admin, Juri, atau Peserta

### 4. Team Management dengan Token

#### `lib/models/team_model.dart`
- Tambahan field: `authToken` (4 digit untuk buzzer)

#### `lib/services/team_service.dart`
- `createTeam()` sekarang generate dan return token
- Token otomatis disimpan di Firebase Realtime Database

#### `lib/views/admin/widgets/team_management_panel.dart`
- Saat team dibuat, modal dialog menampilkan token
- Admin bisa copy token untuk dibagikan ke peserta

Dialog yang ditampilkan:
```
┌─────────────────────────────────┐
│  TEAM BERHASIL DIBUAT           │
│  Tim A                          │
│  Token untuk Peserta:           │
│  ┌───────────────────┐          │
│  │      1234         │  (contoh)│
│  └───────────────────┘          │
│  Bagikan token ini kepada       │
│  peserta untuk login            │
│  [          OK          ]        │
└─────────────────────────────────┘
```

### 5. Backend LAN Server

#### `server.js`
Validasi token untuk buzzer:

**Endpoints:**
1. `POST /auth/register-buzzer` - Register buzzer team
   ```json
   {
     "teamId": "team_123",
     "token": "1234"
   }
   ```

2. `POST /auth/unregister-buzzer` - Unregister buzzer
   ```json
   {
     "teamId": "team_123"
   }
   ```

3. `GET /buzz?team=team_123&token=1234` - Press buzzer dengan validasi
   - Memvalidasi token sebelum mencatat buzz
   - Return error jika token tidak sesuai

4. `GET /status` - Get status buzzer
5. `GET /reset` - Reset buzzer (admin)

### 6. LAN Buzzer Service

#### `lib/services/lan_buzzer_service.dart`
Service untuk komunikasi dengan LAN server:
- `registerBuzzer(teamId, token)`: Daftar buzzer ke server
- `pressBuzzer(teamId, token)`: Press buzzer dengan validasi token
- `unregisterBuzzer(teamId)`: Unregister saat logout
- `getStatus()`: Get current buzzer status
- `resetBuzzer()`: Reset buzzer

**Konfigurasi:**
```dart
static const String _lanServerUrl = 'http://192.168.1.100:3000';
```
Ubah IP (`192.168.1.100`) sesuai dengan IP server LAN yang sesungguhnya.

## Flow Autentikasi

### 1. Startup App
```
App Start
  ↓
AuthProvider.initialize()
  ↓
Check SharedPreferences untuk existing session
  ↓
├─ Ada Session → Route ke view sesuai role
└─ Tidak Ada → Show LoginChooserView
```

### 2. Login Admin
```
LoginChooserView
  ↓
Admin Login Page
  ↓
Input Password
  ↓
Validasi (admin123)
  ↓
AuthProvider.loginAdmin()
  ↓
Save ke SharedPreferences
  ↓
Navigate → AdminView
```

### 3. Create Team & Share Token
```
AdminView
  ↓
Team Management Panel
  ↓
Input School Name, Team Name, Color
  ↓
Click "Tambah Team"
  ↓
TeamProvider.createTeam()
  ↓
TokenGenerator.generateBuzzerToken()
  ↓
Firebase save team + token
  ↓
Show Token Dialog
  ↓
Admin copy dan share token ke peserta
```

### 4. Login Peserta
```
LoginChooserView
  ↓
Buzzer Login Page
  ↓
Input Team ID + Token (4 digit)
  ↓
AuthProvider.loginTeam()
  ↓
LANBuzzerService.registerBuzzer()
  ↓
Register ke LAN Server
  ↓
Navigate → BuzzerView
```

### 5. Press Buzzer
```
BuzzerView
  ↓
User Press Buzzer Button
  ↓
LANBuzzerService.pressBuzzer(teamId, token)
  ↓
Server validate token
  ↓
├─ Token valid → Lock buzzer & return success
└─ Token invalid → Return error
```

## Penyimpanan Data

### Local (SharedPreferences)
- `auth_userId`
- `auth_type`
- `auth_token`
- `auth_createdAt`

### Cloud (Firebase Realtime Database)
```
teams/
  team_123/
    name: "Tim A"
    schoolName: "SMA Negeri 1"
    authToken: "1234"
    score: 0
    ...
```

### LAN Server (In Memory)
```javascript
activeBuzzers = {
  "team_123": "1234",
  "team_456": "5678",
}
```

## Keamanan

### Best Practices Implemented
1. ✅ Token disimpan di SharedPreferences (encrypted by OS)
2. ✅ Token dikirim per-request ke LAN server
3. ✅ Server validasi token sebelum execute action
4. ✅ Admin password hardcoded (bisa di-improve)
5. ✅ Session timeout bisa di-implement

### Improvements yang Bisa Dilakukan
1. **JWT Token**: Ganti dengan JWT untuk better security
2. **Password Hashing**: Hash admin password
3. **Session Expiry**: Implement timeout untuk session
4. **Rate Limiting**: Limit login attempts
5. **Firebase Auth**: Integrasi dengan Firebase Authentication
6. **Encrypted Storage**: Gunakan flutter_secure_storage

## Testing

### Admin Login
```
URL: http://localhost:5000/admin-login (atau /)
Username: N/A
Password: admin123
```

### Create Team & Get Token
```
1. Login sebagai Admin
2. Ke Admin View
3. Team Management Panel
4. Input School Name: "SMA Test"
5. Click "Tambah Team"
6. Modal akan show token (contoh: 1234)
```

### Buzzer Login
```
1. Ke Login Chooser (clear session atau open incognito)
2. Click "PESERTA"
3. Input Team ID: (sesuai saat create team)
4. Input Token: (sesuai yang ditampilkan di modal)
5. Login
6. Masuk ke BuzzerView
```

## Dependencies

Pastikan `pubspec.yaml` memiliki:
```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.0.0
  http: ^0.13.0
  shared_preferences: ^2.0.0
  firebase_database: ^9.0.0
  firebase_core: ^20.0.0
  # ... (dependencies lainnya)
```

## Konfigurasi

### IP LAN Server
File: `lib/services/lan_buzzer_service.dart`
```dart
static const String _lanServerUrl = 'http://192.168.1.100:3000'; // CHANGE THIS
```

### Firebase Configuration
File: `lib/firebase_options.dart`
- Pastikan sudah di-setup dengan project Firebase Anda
- Sesuaikan google-services.json untuk Android
- Sesuaikan GoogleService-Info.plist untuk iOS

### Admin Password
File: `lib/views/admin/admin_login_view.dart`
```dart
static const String _adminPassword = 'admin123'; // CHANGE THIS
```

## Troubleshooting

### Token tidak muncul saat create team
- Check bahwa TokenGenerator berhasil di-call
- Verify Firebase Realtime Database write permission
- Check browser console untuk error

### Buzzer login gagal
- Verify Team ID sesuai dengan yang dibuat
- Verify token 4 digit sesuai yang ditampilkan
- Pastikan token tidak typo

### LAN Server tidak terhubung
- Verify IP server di lan_buzzer_service.dart
- Pastikan server.js running di port 3000
- Check network connectivity
- Try ping server dari Flutter device

### Session hilang saat app restart
- Check SharedPreferences dependency terinstall
- Verify AppProvider.initialize() di-call di main.dart
- Check log untuk SharedPreferences errors

## Next Steps

1. **Integrasi Firebase Authentication**: Ganti dengan Firebase Auth untuk security lebih baik
2. **JWT Token**: Implement JWT untuk stateless auth
3. **Judge Token Management**: Buat management untuk judge tokens (mirip team)
4. **Security Rules**: Update Firebase Rules untuk auth validation
5. **Audit Logging**: Log semua login dan aksi penting
6. **Rate Limiting**: Implement untuk prevent brute force
