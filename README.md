# Zamonaviy Qarz Daftar

Professional qarz boshqaruv tizimi - Android ilova + Veb-panel

## 📋 Loyiha haqida

Do'konchi va savdogarlar uchun zamonaviy qarz hisobi tizimi. Asosiy xususiyatlar:

- 🎤 **Ovozli qarz kiritish** - 3-5 soniyada qarz yozish
- 📱 **Android mobile ilova** - sotuvchilar uchun
- 💻 **Veb admin panel** - to'liq boshqaruv
- 📨 **Avtomatik SMS xabarnomalar** - qarzdorlarga eslatma
- 💰 **Qisman to'lovlar** - to'liq yuritish
- 📊 **Hisobotlar va analitika**
- 🔒 **Xavfsizlik va offline rejim**

## 🏗️ Arxitektura

```
┌─────────────────────────────────────────────────────────┐
│                    Mobile App (Flutter)                  │
│              Android/iOS - Qarz kiritish                 │
└──────────────────────┬──────────────────────────────────┘
                       │
                       │ REST API
                       │
┌──────────────────────▼──────────────────────────────────┐
│              Backend (NestJS + PostgreSQL)               │
│          API, Auth, SMS, STT, Sinxronizatsiya           │
└──────────────────────┬──────────────────────────────────┘
                       │
                       │ REST API
                       │
┌──────────────────────▼──────────────────────────────────┐
│          Frontend Admin Panel (Next.js + React)          │
│        Mijozlar, Hisobotlar, Sozlamalar boshqaruvi      │
└─────────────────────────────────────────────────────────┘
```

## 📁 Loyiha strukturasi

```
qarz-doftar/
├── backend/              # NestJS backend API
│   ├── src/
│   │   ├── modules/
│   │   │   ├── auth/           # Autentifikatsiya
│   │   │   ├── users/          # Foydalanuvchilar
│   │   │   ├── shops/          # Do'konlar
│   │   │   ├── customers/      # Mijozlar
│   │   │   ├── debts/          # Qarzlar
│   │   │   ├── payments/       # To'lovlar
│   │   │   ├── sms/            # SMS xizmati
│   │   │   ├── voice/          # Ovoz tanish (STT)
│   │   │   └── reports/        # Hisobotlar
│   │   ├── common/
│   │   └── database/
│   ├── prisma/           # Database schema
│   └── test/
│
├── frontend-admin/       # Next.js admin panel
│   ├── src/
│   │   ├── app/
│   │   ├── components/
│   │   ├── lib/
│   │   └── styles/
│   └── public/
│
├── mobile-app/           # Flutter mobile app
│   ├── lib/
│   │   ├── screens/
│   │   ├── widgets/
│   │   ├── services/
│   │   ├── models/
│   │   └── utils/
│   └── assets/
│
└── docs/                 # Hujjatlar
    ├── api/              # API dokumentatsiya
    └── guides/           # Foydalanish qo'llanmalari
```

## 🛠️ Texnologiyalar

### Backend
- **NestJS** - Node.js framework
- **PostgreSQL** - Ma'lumotlar bazasi
- **Prisma ORM** - Database ORM
- **JWT** - Autentifikatsiya
- **Google Speech-to-Text** - Ovoz tanish
- **Eskiz.uz API** - SMS yuborish

### Frontend Admin
- **Next.js 14** - React framework
- **TypeScript** - Type safety
- **Tailwind CSS** - Styling
- **Shadcn/ui** - UI komponentlar
- **React Query** - Data fetching
- **Zustand** - State management

### Mobile App
- **Flutter** - Cross-platform framework
- **Dart** - Dasturlash tili
- **SQLite** - Lokal database (offline)
- **Provider/Riverpod** - State management
- **speech_to_text** - Ovoz kiritish

## 🚀 O'rnatish

### Backend

```bash
cd backend
npm install
cp .env.example .env
# .env faylni sozlang
npx prisma migrate dev
npm run start:dev
```

### Frontend Admin

```bash
cd frontend-admin
npm install
cp .env.example .env.local
# .env.local faylni sozlang
npm run dev
```

### Mobile App

```bash
cd mobile-app
flutter pub get
flutter run
```

## 📋 Asosiy funksiyalar

### 1️⃣ Mijozlar boshqaruvi
- Mijoz qo'shish/tahrirlash
- Excel orqali import
- Telefon raqami validatsiya
- Qarz limiti sozlash
- Mijoz kartochkasi va tarixi

### 2️⃣ Qarz kiritish
- **Ovozli kiritish**: "Akmal akaga 150 ming qarz"
- **Tezkor kiritish**: 3 bosishda qarz yozish
- **Qo'lda kiritish**: to'liq ma'lumot bilan
- Offline rejimda ishlash

### 3️⃣ Kun oxirida tasdiqlash
- Kun davomidagi qarzlarni ko'rish
- Xatolarni tuzatish
- Tasdiqlash va SMS yuborish
- Avtomatik tasdiqlash vaqti

### 4️⃣ SMS xabarnomalar
- Tasdiqlangandan keyin avtomatik SMS
- Shablonlarni sozlash
- To'lov eslatmalari
- SMS holati monitoring

### 5️⃣ To'lovlar
- Qisman to'lov
- To'liq to'lov
- Ovoz bilan to'lov kiritish
- To'lov tarixini yuritish

### 6️⃣ Hisobotlar
- Qarzdorlar ro'yxati
- Kunlik/haftalik/oylik hisobotlar
- Muddati o'tgan qarzlar
- Sotuvchi bo'yicha hisobotlar
- Excel/PDF eksport

### 7️⃣ Xavfsizlik
- PIN/barmoq izi bilan kirish
- Rol-based access control
- Avtomatik backup
- Ma'lumotlar shifrlash

## 👥 Foydalanuvchi rollari

- **Egasi (Admin)**: To'liq dostup
- **Sotuvchi**: Qarz/to'lov kiritish
- **Qarzdor**: SMS orqali ma'lumot olish

## 📊 Ma'lumotlar bazasi

Asosiy jadvallar:
- `shops` - Do'konlar
- `users` - Foydalanuvchilar
- `customers` - Mijozlar
- `debts` - Qarzlar
- `payments` - To'lovlar
- `sms_logs` - SMS jurnali
- `audit_logs` - O'zgarishlar tarixi

## 🔐 Xavfsizlik

- HTTPS majburiy
- JWT token autentifikatsiya
- Parol xeshlash (bcrypt)
- Role-based access control (RBAC)
- API rate limiting
- Audit logging

## 📱 Offline rejim

- Lokal SQLite database
- Avtomatik sinxronizatsiya
- Konfliktlarni hal qilish
- Navbatli yuborish

## 🌐 API Endpoints

```
Auth:
POST   /api/auth/login
POST   /api/auth/register
POST   /api/auth/refresh

Customers:
GET    /api/customers
POST   /api/customers
GET    /api/customers/:id
PUT    /api/customers/:id
DELETE /api/customers/:id
POST   /api/customers/import

Debts:
GET    /api/debts
POST   /api/debts
POST   /api/debts/voice
PUT    /api/debts/:id
POST   /api/debts/confirm
GET    /api/debts/pending

Payments:
GET    /api/payments
POST   /api/payments
PUT    /api/payments/:id

SMS:
POST   /api/sms/send
GET    /api/sms/logs
GET    /api/sms/balance

Reports:
GET    /api/reports/debts
GET    /api/reports/payments
GET    /api/reports/customers
```

## 🧪 Testing

```bash
# Backend tests
cd backend
npm run test
npm run test:e2e

# Frontend tests
cd frontend-admin
npm run test

# Mobile tests
cd mobile-app
flutter test
```

## 📝 Litsenziya

Proprietary - Barcha huquqlar himoyalangan

## 👨‍💻 Ishlab chiqish jamoasi

TBD

## 📞 Aloqa

TBD

---

**Version:** 1.0.0  
**Last Updated:** 15.12.2026
