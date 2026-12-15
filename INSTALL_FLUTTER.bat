@echo off
echo ========================================
echo   FLUTTER O'RNATISH QOLLLANMASI
echo ========================================
echo.
echo Flutter o'rnatish uchun:
echo.
echo 1. Browser ochish va quyidagi linkga kirish:
echo    https://docs.flutter.dev/get-started/install/windows
echo.
echo 2. "flutter_windows_3.16.0-stable.zip" yuklab olish
echo.
echo 3. Zip faylni C:\src\flutter ga ochish
echo.
echo 4. Environment Variables ochish:
echo    - Windows tugmasini bosing
echo    - "environment" deb qidiring
echo    - "Edit system environment variables" ni bosing
echo    - "Environment Variables" tugmasini bosing
echo.
echo 5. PATH ga qo'shish:
echo    - System variables qismida "Path" ni tanlang
echo    - "Edit" ni bosing
echo    - "New" ni bosing
echo    - C:\src\flutter\bin ni kiriting
echo    - OK ni bosing
echo.
echo 6. CMD ni yopib qayta oching va tekshiring:
echo    flutter --version
echo.
echo ========================================
echo.

choice /C YN /M "Brauzerda ochishni xohlaysizmi (Y/N)"
if errorlevel 2 goto end
if errorlevel 1 goto open

:open
start https://docs.flutter.dev/get-started/install/windows
echo.
echo Brauzer ochildi. Yuklab oling va o'rnating.
echo.

:end
pause
