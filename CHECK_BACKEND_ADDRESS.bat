@echo off
echo ========================================
echo   BACKEND MANZILINI ANIQLASH
echo ========================================
echo.

echo [1] Kompyuter IP manzilini topish...
echo.
ipconfig | findstr /i "IPv4"
echo.

echo ========================================
echo   BACKEND MANZILI:
echo ========================================
echo.
echo Agar backend LOCALHOST da ishlab tursa:
echo.
echo   Android emulator uchun:
echo   http://10.0.2.2:3000/api
echo.
echo   Haqiqiy telefon uchun (bir tarmoqda):
echo   http://[Yuqoridagi IP]:3000/api
echo   Masalan: http://192.168.1.100:3000/api
echo.
echo ========================================
echo.

echo Backend hozir ishlab turibmi?
echo.
choice /C YN /M "Backend ishga tushirilganmi (Y/N)"
if errorlevel 2 goto nobackend
if errorlevel 1 goto checkbackend

:checkbackend
echo.
echo [2] Backend tekshirish (http://localhost:3000/api)...
echo.
curl -s http://localhost:3000/api/docs >nul 2>&1
if %errorlevel% equ 0 (
    echo [OK] Backend ishlab turibdi!
    echo.
    echo Backend manzili: http://localhost:3000/api
    echo.
    echo Telefon uchun manzil:
    echo Yuqoridagi IPv4 manzilni ishlating.
    echo Masalan: http://192.168.1.100:3000/api
) else (
    echo [XATO] Backend ishlamayapti!
    echo.
    echo Backend ishga tushirish:
    echo   cd backend
    echo   npm run start:dev
)
goto end

:nobackend
echo.
echo Backend ishga tushiring:
echo   cd backend
echo   npm install
echo   npm run start:dev
echo.

:end
echo.
echo ========================================
echo   QAYSI MANZILNI YUBORISH KERAK?
echo ========================================
echo.
echo Men APK yaratishim uchun sizdan kerak:
echo.
echo Variant 1: Localhost (faqat sizning kompyuteringizda)
echo   http://localhost:3000/api
echo.
echo Variant 2: Lokal tarmoq IP (bir Wi-Fi da)
echo   http://[Yuqoridagi IPv4]:3000/api
echo   Masalan: http://192.168.1.100:3000/api
echo.
echo Variant 3: Internet server (agar bo'lsa)
echo   https://api.qarz-daftar.uz/api
echo.
echo ========================================
echo.
echo TAVSIYA: Variant 2 ni ishlating (lokal IP)
echo.
pause
