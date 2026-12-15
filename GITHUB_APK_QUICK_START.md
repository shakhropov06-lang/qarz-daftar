# 🚀 10 DAQIQADA APK OLISH - GITHUB ACTIONS

## ✅ Nima kerak?
- GitHub akkaunt (bepul)
- Git o'rnatilgan (yoki GitHub Desktop)

---

## 📋 QADAM-BA-QADAM (10 daqiqa)

### 1-QADAM: Git o'rnatilganini tekshirish (1 daqiqa)

```bash
git --version
```

**Agar git yo'q bo'lsa:**
- Yuklab olish: https://git-scm.com/download/win
- Yoki GitHub Desktop: https://desktop.github.com/

---

### 2-QADAM: GitHub repository yaratish (2 daqiqa)

1. **GitHub.com ga kiring:** https://github.com/login
2. **Yangi repository yaratish:**
   - https://github.com/new bosing
   - Repository name: `qarz-daftar`
   - Public yoki Private (istalganini tanlang)
   - **"Create repository"** bosing

---

### 3-QADAM: Loyihani GitHub ga yuklash (5 daqiqa)

```bash
# 1. Loyiha papkasiga o'tish
cd "C:\Users\Acer\Desktop\qarz doftar"

# 2. Git repository yaratish
git init

# 3. .gitignore yaratish (node_modules va build fayllarni chiqarib tashlash)
echo node_modules/ > .gitignore
echo build/ >> .gitignore
echo .env >> .gitignore

# 4. Barcha fayllarni qo'shish
git add .

# 5. Commit qilish
git commit -m "Initial commit - Zamonaviy Qarz Daftar"

# 6. Main branch yaratish
git branch -M main

# 7. GitHub bilan ulash (O'zingizning username ni yozing!)
git remote add origin https://github.com/YOUR_USERNAME/qarz-daftar.git

# 8. GitHub ga yuklash
git push -u origin main
```

**USERNAME ni o'zgartiring!** Masalan:
```bash
git remote add origin https://github.com/akmaldev/qarz-daftar.git
```

---

### 4-QADAM: GitHub Actions ishga tushadi! (Avtomatik, 5-7 daqiqa)

GitHub ga yuklangandan keyin:

1. **GitHub repository sahifasiga kiring**
2. **"Actions" tab ni bosing**
3. **"Build Android APK" workflow ko'rinadi**
4. Workflow avtomatik ishga tushadi ✅
5. **5-7 daqiqa kutish** (GitHub serverlari APK yaratadi)

---

### 5-QADAM: APK yuklab olish (1 daqiqa)

Workflow tugagach:

1. **Actions > Build Android APK** ga kiring
2. **Yashil ✅ belgini ko'rasiz**
3. **Pastga scroll qiling > "Artifacts"**
4. **"app-release"** ni bosing va yuklab oling
5. **Zip faylni oching**
6. **app-release.apk** tayyor! 🎉

---

## 📱 APK O'RNATISH

1. **APK ni telefoningizga ko'chirish:**
   - USB orqali yoki
   - Google Drive / Telegram orqali yuboring

2. **Telefondan o'rnatish:**
   - APK faylni bosing
   - "Noma'lum manbalarga ruxsat" yoqing
   - "O'rnatish" bosing

3. **Backend ishga tushiring:**
   ```bash
   START_BACKEND_FOR_PHONE.bat
   ```
   Backend: http://10.83.52.176:3000/api

4. **Ilovani oching va kirish:**
   - Login qiling
   - Qarz kiritishni boshlang!

---

## ⚡ HAR SAFAR YANGILASH

Kod o'zgarganda qayta APK yaratish:

```bash
git add .
git commit -m "Yangilanish"
git push
```

GitHub avtomatik APK yaratadi! 🚀

---

## 🎯 XULOSA

**Vaqt:** 10 daqiqa
**Qiyinlik:** ⭐ Juda oson
**APK:** Avtomatik yaratiladi
**Narx:** Bepul

**GitHub Actions - ENG YAXSHI VARIANT!** ✅
