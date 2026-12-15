# O'rnatish qo'llanmasi

## Tizim talablari

- Node.js 18+ 
- PostgreSQL 14+
- Flutter 3.16+ (Mobile app uchun)
- npm yoki yarn

## 1. Database o'rnatish

### PostgreSQL o'rnatish va sozlash

```bash
# Windows uchun: https://www.postgresql.org/download/windows/
# PostgreSQL o'rnating va superuser paroli o'rnating

# Database yaratish
psql -U postgres
CREATE DATABASE qarz_daftar;
\q
```

## 2. Backend o'rnatish

```bash
cd backend

# Paketlarni o'rnatish
npm install

# Environment faylni sozlash
copy .env.example .env

# .env faylni tahrirla:
# - DATABASE_URL ni to'g'ri sozlang
# - JWT_SECRET ni o'zgartiring
# - SMS provider ma'lumotlarini kiriting

# Prisma migration
npm run prisma:generate
npm run prisma:migrate

# Backend ishga tushirish
npm run start:dev
```

Backend http://localhost:3000 da ishga tushadi.

Swagger docs: http://localhost:3000/api/docs

## 3. Frontend Admin Panel o'rnatish

```bash
cd frontend-admin

# Paketlarni o'rnatish
npm install

# Environment faylni sozlash
copy .env.example .env.local

# .env.local da API URL ni sozlang:
NEXT_PUBLIC_API_URL=http://localhost:3000/api

# Frontend ishga tushirish
npm run dev
```

Frontend http://localhost:3001 da ishga tushadi.

## 4. Mobile App o'rnatish

```bash
cd mobile-app

# Flutter paketlarni o'rnatish
flutter pub get

# Android emulator ishga tushirish yoki telefon ulash

# Ilovani ishga tushirish
flutter run
```

## 5. SMS xizmati sozlash

### Eskiz.uz

1. https://eskiz.uz da ro'yxatdan o'ting
2. API login ma'lumotlarini oling
3. Backend .env fayliga kiriting:

```env
SMS_PROVIDER=eskiz
SMS_EMAIL=your-email@example.com
SMS_PASSWORD=your-password
SMS_FROM=4546
```

## 6. Google Speech-to-Text (Ovoz tanish) sozlash

1. Google Cloud Console da proyekt yarating
2. Speech-to-Text API ni yoqing
3. Service account yarating va JSON kalit oling
4. JSON faylni backend katalogiga nusxalang (google-credentials.json)
5. .env fayliga qo'shing:

```env
GOOGLE_APPLICATION_CREDENTIALS=./google-credentials.json
```

## 7. Birinchi foydalanuvchi yaratish

Backend ishga tushgandan keyin:

```bash
# Prisma Studio orqali
npm run prisma:studio

# Yoki API orqali:
POST http://localhost:3000/api/auth/register
{
  "name": "Admin",
  "phone": "+998901234567",
  "password": "password123",
  "shopName": "Mening do'konim"
}
```

## Muammolarni hal qilish

### Database ulanish xatosi

- PostgreSQL ishlab turganini tekshiring: `pg_ctl status`
- DATABASE_URL to'g'riligini tekshiring
- Firewall sozlamalarini tekshiring

### Port band

- Backend: PORT ni .env da o'zgartiring
- Frontend: package.json da dev scriptni o'zgartiring

### SMS yuborilmayapti

- SMS provider kredensiallarini tekshiring
- Balansni tekshiring
- Log fayllarni ko'ring: backend/logs

## Production deploy

Production deploy qo'llanmasi: [DEPLOYMENT.md](./DEPLOYMENT.md)

## Yordam

Muammo yuzaga kelsa: [Issues](../README.md#📞-aloqa) ga yozing
