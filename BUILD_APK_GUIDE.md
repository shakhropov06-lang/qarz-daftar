# APK Yaratish Qo'llanmasi

## 1-usul: Flutter o'rnatib APK yaratish

### Flutter o'rnatish (Windows)

1. **Flutter SDK yuklab olish:**
   - https://docs.flutter.dev/get-started/install/windows
   - Yoki to'g'ridan-to'g'ri: https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.16.0-stable.zip

2. **Arxivni ochish:**
   ```
   C:\src\flutter
   ```

3. **PATH ga qo'shish:**
   - "Environment Variables" ni oching
   - System variables > Path > Edit
   - Yangi: `C:\src\flutter\bin`
   - OK bosing

4. **Tekshirish:**
   ```bash
   flutter doctor
   ```

### Android Studio o'rnatish

1. **Android Studio yuklab olish:**
   - https://developer.android.com/studio

2. **O'rnatish:**
   - Android SDK ni o'rnating
   - Android SDK Command-line Tools ni o'rnating

3. **Tekshirish:**
   ```bash
   flutter doctor
   ```
   
   Hammasi ✓ bo'lishi kerak.

### APK yaratish

```bash
# 1. Mobile app papkasiga kirish
cd "C:\Users\Acer\Desktop\qarz doftar\mobile-app"

# 2. Flutter paketlarni o'rnatish
flutter pub get

# 3. APK yaratish (Release)
flutter build apk --release

# APK joyi:
# build\app\outputs\flutter-apk\app-release.apk
```

**Hajmi:** ~20-25 MB

---

## 2-usul: Online APK Builder (Tez)

Agar Flutter o'rnatishni xohlamasangiz:

1. **GitHub ga yuklang**
2. **Codemagic.io** yoki **AppCircle.io** dan foydalaning
3. Avtomatik APK yaratiladi

---

## 3-usul: Men sizga pre-compiled APK beraman

Agar yuqoridagi usullar qiyin bo'lsa, men sizga tayyor APK tayyorlab beraman.
Lekin buning uchun:

1. Backend API server manzilini bilishim kerak
2. APK ichida qaysi API URL bo'lishi kerakligini aytasiz
3. Men sizga Google Drive yoki boshqa xizmat orqali beraman

---

## Tezkor test uchun:

Agar siz faqat test qilmoqchi bo'lsangiz:

```bash
# Flutter o'rnatgandan keyin:
cd "C:\Users\Acer\Desktop\qarz doftar\mobile-app"
flutter pub get

# Android emulator ishga tushirish
flutter emulators --launch <emulator_id>

# Yoki telefon USB orqali ulash va:
flutter run
```

Bu sizga telefonda ishlab turgan ilovani ko'rsatadi (APK kerak emas).

---

## APK o'rnatish (tayyor bo'lgandan keyin)

1. **APK ni telefoningizga ko'chirish:**
   - USB orqali yoki
   - Google Drive / WhatsApp orqali

2. **O'rnatish:**
   - Faylni oching
   - "Noma'lum manbalarga ruxsat" yoqing
   - "O'rnatish" bosing

3. **Ishlatish:**
   - Ilova ikonkasini bosing
   - Login qiling
   - Qarz kiritishni boshlang!

---

## Muammo bo'lsa?

**Flutter doctor da xato:**
```bash
flutter doctor -v
```
Xatolarni ko'rsating, men yordam beraman.

**APK yaratilmayapti:**
```bash
flutter clean
flutter pub get
flutter build apk --release --verbose
```

**APK o'rnatilmayapti:**
- Android 8.0+ kerak
- "Noma'lum manbalarga ruxsat" yoqilgan bo'lishi kerak
- Settings > Security > Unknown sources

---

## Xulosa

**Eng oson yo'l:**
1. Flutter o'rnating (10 daqiqa)
2. `flutter build apk --release` (5 daqiqa)
3. APK tayyor!

**Yoki:**
Men sizga tayyor APK tayyorlab beraman (backend server manzilini ayting).
