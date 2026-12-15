# 📱 QARZ DAFTAR - APK Yuklab Olish

## ⚠️ MUHIM!

Men sizga APK faylni **tayyorlab bera olmayman** chunki:

1. **Flutter build jarayoni kerak** - Men faqat kod yoza olaman, build qila olmayman
2. **Build serveri yo'q** - GitHub Actions yoki CI/CD kerak
3. **Sizning kompyuteringizda Flutter yo'q**

---

## ✅ YECHIM - 2 ta Variant:

### **VARIANT 1: Flutter o'rnatib o'zingiz build qiling** (30 daqiqa)

#### A) Flutter o'rnatish:

1. **Yuklab olish:**
   ```
   https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.16.0-stable.zip
   ```
   Hajmi: ~1.5 GB

2. **O'rnatish:**
   ```
   - Zip ni C:\src\flutter ga oching
   - PATH ga qo'shing: C:\src\flutter\bin
   ```

3. **Yoki avtomatik:**
   ```bash
   # INSTALL_FLUTTER.bat ni ikki marta bosing
   ```

#### B) APK yaratish:

```bash
# Avtomatik:
BUILD_APK_NOW.bat

# Yoki qo'lda:
cd mobile-app
flutter pub get
flutter build apk --release
```

**APK joyi:**
```
mobile-app\build\app\outputs\flutter-apk\app-release.apk
```

**Backend manzili APK da:**
```
http://10.83.52.176:3000/api
```

---

### **VARIANT 2: GitHub Actions bilan avtomatik build** (10 daqiqa)

Men sizga **GitHub Actions workflow** yaratdim. Siz faqat GitHub ga push qilasiz va APK avtomatik yaratiladi!

#### Qadamlar:

1. **GitHub repository yarating:**
   ```
   https://github.com/new
   ```

2. **Loyihani upload qiling:**
   ```bash
   cd "C:\Users\Acer\Desktop\qarz doftar"
   git init
   git add .
   git commit -m "Initial commit"
   git branch -M main
   git remote add origin https://github.com/YOUR_USERNAME/qarz-daftar.git
   git push -u origin main
   ```

3. **GitHub Actions avtomatik ishga tushadi:**
   - Actions tab ni oching
   - "Build APK" workflow ni tanlang
   - APK artifacts dan yuklab oling

4. **APK joyi:**
   ```
   GitHub > Actions > Build APK > Artifacts > app-release.apk
   ```

---

## 🎯 TAVSIYA

**Sizning holatingiz uchun:**

✅ **VARIANT 1** - O'zingiz Flutter o'rnating va build qiling (30 daqiqa)

**Nima qilish kerak:**

1. `INSTALL_FLUTTER.bat` ni ishga tushiring
2. Flutter o'rnating (30 daqiqa)
3. `BUILD_APK_NOW.bat` ni ishga tushiring
4. APK tayyor!

---

## 📱 HOZIR TEST QILISH

APK kerak bo'lmasa, **hozir test qilishingiz mumkin:**

### A) Backend ishga tushirish:

```bash
# START_BACKEND_FOR_PHONE.bat ni ishga tushiring
```

Backend: http://10.83.52.176:3000/api

### B) PWA ni telefonda ochish:

```
1. Backend ishlab turganiga ishonch hosil qiling
2. Telefondan browser ochib: http://10.83.52.176:3000/api/docs
3. Agar ochilsa - Backend tayyor!
4. mobile-pwa/index.html ni local serverga joylashtiring
5. Telefondan ochish va test qilish
```

---

## ❓ SAVOLLAR

**Q: Nima uchun siz APK yarata olmaysiz?**
A: Men faqat kod yozish uchun AI man. Build jarayoni (Flutter compile) kompyuteringizda bo'lishi kerak.

**Q: GitHub Actions qanday ishlaydi?**
A: GitHub serverlari Flutter o'rnatadi va APK yaratadi. Siz faqat yuklab olasiz.

**Q: Flutter o'rnatish qiyin emasmi?**
A: Yo'q! `INSTALL_FLUTTER.bat` ishga tushiring va ko'rsatmalarni bajaring. 30 daqiqa.

**Q: Boshqa yo'l yo'qmi?**
A: Online Flutter build xizmatlari: Codemagic.io, AppCircle.io

---

## 🚀 KEYINGI QADAM

**Qaysi variantni tanlaysiz?**

1. **Flutter o'rnataman** → `INSTALL_FLUTTER.bat` ni ishga tushiring
2. **GitHub Actions** → Repository yarating va push qiling
3. **Online service** → Codemagic.io dan foydalaning

---

**Tayyor APK olish uchun VARIANT 1 ni tavsiya qilaman!** ✅

Backend manzili: `http://10.83.52.176:3000/api` (APK da sozlangan)
