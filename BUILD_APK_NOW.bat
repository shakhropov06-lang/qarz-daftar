@echo off
echo ========================================
echo   QARZ DAFTAR - APK YARATISH
echo ========================================
echo.

REM Flutter o'rnatilganini tekshirish
where flutter >nul 2>&1
if %errorlevel% neq 0 (
    echo [XATO] Flutter o'rnatilmagan!
    echo.
    echo Flutter o'rnatish:
    echo 1. https://docs.flutter.dev/get-started/install/windows ga kiring
    echo 2. Flutter SDK yuklab oling
    echo 3. PATH ga qo'shing
    echo.
    pause
    exit /b 1
)

echo [OK] Flutter topildi
flutter --version
echo.

echo [1/4] Mobile app papkasiga o'tish...
cd "%~dp0mobile-app"
if %errorlevel% neq 0 (
    echo [XATO] mobile-app papkasi topilmadi!
    pause
    exit /b 1
)

echo [2/4] Flutter paketlarni o'rnatish...
flutter pub get
if %errorlevel% neq 0 (
    echo [XATO] Paketlarni o'rnatishda xato!
    pause
    exit /b 1
)

echo [3/4] APK yaratish (Release)...
flutter build apk --release
if %errorlevel% neq 0 (
    echo [XATO] APK yaratishda xato!
    pause
    exit /b 1
)

echo.
echo ========================================
echo   APK TAYYOR!
echo ========================================
echo.
echo APK joyi:
echo build\app\outputs\flutter-apk\app-release.apk
echo.
echo Hajmi: ~20-25 MB
echo Min Android: 8.0 (API 26)
echo.
echo APK ni telefoningizga ko'chirib o'rnating!
echo.

REM APK faylni ochish
start "" "%~dp0mobile-app\build\app\outputs\flutter-apk"

pause
