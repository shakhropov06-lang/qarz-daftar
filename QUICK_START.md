# 🚀 Tezkor Ishga Tushirish

## 1-qadam: Backend (5 daqiqa)

```bash
cd backend

# Paketlarni o'rnatish (agar Node.js ishlamasa, o'rnating)
npm install

# .env faylni yaratish
copy .env.example .env

# .env faylni tahrirla:
# DATABASE_URL="postgresql://postgres:password@localhost:5432/qarz_daftar"
# JWT_SECRET="o'zingizning-secret-kalitingiz"

# PostgreSQL database yaratish
# 1. PostgreSQL o'rnating: https://www.postgresql.org/download/
# 2. psql -U postgres
# 3. CREATE DATABASE qarz_daftar;
# 4. \q

# Prisma migration
npm run prisma:generate
npm run prisma:migrate

# Backend ishga tushirish
npm run start:dev
```

Backend http://localhost:3000 da ishga tushadi ✅

Swagger docs: http://localhost:3000/api/docs

## 2-qadam: Frontend Admin Panel (3 daqiqa)

```bash
cd frontend-admin

# Paketlarni o'rnatish
npm install

# .env faylni yaratish
copy .env.example .env.local

# Frontend ishga tushirish
npm run dev
```

Frontend http://localhost:3001 da ishga tushadi ✅

## 3-qadam: Mobile App (APK yaratish)

### Flutter o'rnatish

```bash
# 1. Flutter SDK yuklab oling: https://docs.flutter.dev/get-started/install/windows
# 2. PATH ga qo'shing
# 3. Tekshirish:
flutter doctor
```

### Android Studio sozlash

1. Android Studio o'rnating
2. Android SDK o'rnating
3. Android emulator yarating yoki telefon ulang

### APK yaratish

```bash
cd mobile-app

# Paketlarni o'rnatish
flutter pub get

# APK yaratish (Release)
flutter build apk --release

# APK joyi:
# build/app/outputs/flutter-apk/app-release.apk
```

**APK hajmi:** ~20-25 MB
**Min Android:** 8.0 (API 26)

### APK o'rnatish

1. `app-release.apk` ni telefoningizga nusxalang
2. Faylni oching va "O'rnatish" bosing
3. "Noma'lum manbalarga ruxsat" berish kerak bo'lishi mumkin

## 4-qadam: Birinchi foydalanuvchi yaratish

### API orqali ro'yxatdan o'tish

```bash
# PowerShell yoki CMD da
curl -X POST http://localhost:3000/api/auth/register `
-H "Content-Type: application/json" `
-d "{\"name\": \"Admin\", \"phone\": \"+998901234567\", \"password\": \"password123\", \"shopName\": \"Mening do'konim\"}"
```

### Yoki Swagger orqali

1. http://localhost:3000/api/docs ga kiring
2. `POST /auth/register` ni oching
3. Ma'lumotlarni kiriting va "Execute" bosing

## Tayyor! ✅

Endi sizda:
- ✅ Backend API (http://localhost:3000)
- ✅ Admin Panel (http://localhost:3001)
- ✅ Android APK (mobile-app/build/app/outputs/flutter-apk/)

## Keyingi qadamlar

### 1. Mijoz qo'shish (Admin Panel yoki API)

```bash
curl -X POST http://localhost:3000/api/customers `
-H "Authorization: Bearer YOUR_TOKEN" `
-H "Content-Type: application/json" `
-d "{\"name\": \"Akmal Karimov\", \"phone\": \"+998901112233\"}"
```

### 2. Mobile ilovada kirish

- Telefon: `+998901234567`
- Parol: `password123`

### 3. Ovoz bilan qarz kiritish

1. Mobile ilovada mikrofon tugmasini bosing
2. "Akmal akaga 150 ming qarz" deb gapiring
3. Tasdiqlang va saqlang

## Offline rejim

Mobile ilova SQLite ishlatadi. Internet bo'lmasa ham:
- Qarz kiritish ✅
- Mijozlarni ko'rish ✅
- To'lov kiritish ✅

Internet qaytganda avtomatik sinxronlanadi!

## Muammolar?

### Backend ishlamayapti

```bash
# PostgreSQL ishlab turganini tekshiring
pg_ctl status

# Port bandligini tekshiring
netstat -an | findstr 3000
```

### Database xatosi

```bash
# Migratsiyani qaytadan ishga tushiring
npm run prisma:migrate
```

### APK o'rnatilmayapti

- Oldingi versiyani o'chiring
- "Noma'lum manbalarga ruxsat" yoqing
- Android 8.0+ kerak

## Production Deploy

Production deploy uchun: [DEPLOYMENT.md](./docs/DEPLOYMENT.md)

## Yordam

Muammo bo'lsa:
- Backend logs: `backend/` papkasida
- Frontend console: Browser DevTools (F12)
- Mobile logs: `flutter run` da ko'rinadi

---

**Ishlab chiqish muhiti tayyor!** 🎉

Backend: ✅  
Frontend: ✅  
Mobile APK: ✅  
Offline: ✅  
SMS: ⏳ (Eskiz.uz API kerak)  
Voice STT: ⏳ (Google API kerak)
