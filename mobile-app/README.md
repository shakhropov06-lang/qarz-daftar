# Qarz Daftar - Mobile App

Flutter bilan yaratilgan Android mobile ilovasi.

## Xususiyatlar

✅ **Offline rejim** - Internet bo'lmasa ham ishlaydi
✅ **Ovoz bilan kiritish** - Qarzni ovoz bilan yozish
✅ **Avtomatik sinxronizatsiya** - Internet qaytganda avtomatik yuboriladi
✅ **SQLite lokal database** - Ma'lumotlar telefonda saqlanadi
✅ **Biometrik kirish** - Barmoq izi bilan kirish

## O'rnatish

```bash
# Paketlarni o'rnatish
flutter pub get

# Ilovani ishga tushirish (Android)
flutter run

# APK yaratish (Release)
flutter build apk --release

# APK joylashuvi:
# build/app/outputs/flutter-apk/app-release.apk
```

## APK sozlamalari

### 1. Release APK yaratish

```bash
flutter build apk --release
```

APK fayl joyi: `build/app/outputs/flutter-apk/app-release.apk`

### 2. Split APK yaratish (kichikroq hajm)

```bash
flutter build apk --split-per-abi
```

Bu 3 ta alohida APK yaratadi:
- `app-armeabi-v7a-release.apk` (eski telefonlar)
- `app-arm64-v8a-release.apk` (yangi telefonlar)
- `app-x86_64-release.apk` (emulator)

### 3. App Bundle yaratish (Google Play uchun)

```bash
flutter build appbundle
```

## Offline ishlash

Ilova SQLite database ishlatadi. Internet bo'lmasa ham:
- ✅ Qarz kiritish mumkin
- ✅ Mijozlarni ko'rish mumkin
- ✅ To'lov kiritish mumkin

Internet qaytganda avtomatik sinxronlanadi.

## Ruxsatlar

- **INTERNET** - Server bilan aloqa
- **RECORD_AUDIO** - Ovoz tanish
- **USE_BIOMETRIC** - Barmoq izi
- **ACCESS_NETWORK_STATE** - Internet holatini tekshirish

## Minimum talablar

- Android 8.0 (API 26) va undan yuqori
- 50 MB bo'sh joy
- Mikrofon (ovoz uchun)

## APK hajmi

- Release APK: ~20-30 MB
- Split APK (arm64): ~15-20 MB

## Test qilish

```bash
# Debug rejimda
flutter run

# Release rejimda test
flutter run --release

# APK o'rnatish
adb install build/app/outputs/flutter-apk/app-release.apk
```

## Ma'lumotlar saqlanishi

**Lokal database (SQLite):**
- `customers` - Mijozlar
- `debts` - Qarzlar (sinxronlanmagan)
- `payments` - To'lovlar (sinxronlanmagan)

**SharedPreferences:**
- `token` - JWT token
- `user` - Foydalanuvchi ma'lumotlari

**Secure Storage:**
- PIN kod
- Biometrik sozlamalar

## Versiya

- **v1.0.0** - Birinchi versiya
- **Build number:** 1

## Muammolarni hal qilish

### APK install qilganda xato

```bash
# Oldingi versiyani o'chirish
adb uninstall uz.qarz.daftar

# Yangisini o'rnatish
adb install build/app/outputs/flutter-apk/app-release.apk
```

### Ovoz ishlamayapti

Ruxsatlarni tekshiring:
Settings > Apps > Qarz Daftar > Permissions > Microphone

### Offline sinxronizatsiya ishlamayapti

Internet holatini tekshiring va "Sinxronizatsiya" tugmasini bosing.

## Keyingi yangilanishlar

- [ ] Shtrix-kod skaneri
- [ ] OCR (qog'oz daftar)
- [ ] Push notifications
- [ ] Qarzdor uchun sahifa
- [ ] iOS versiyasi
