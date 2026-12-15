@echo off
echo ========================================
echo   BACKEND NI TELEFON UCHUN ISHGA TUSHIRISH
echo ========================================
echo.

echo [1] Firewall portini ochish...
netsh advfirewall firewall delete rule name="Qarz Daftar Backend" >nul 2>&1
netsh advfirewall firewall add rule name="Qarz Daftar Backend" dir=in action=allow protocol=TCP localport=3000
if %errorlevel% equ 0 (
    echo [OK] Port 3000 ochildi
) else (
    echo [!] Administrator huquqi kerak bo'lishi mumkin
)
echo.

echo [2] Kompyuter IP manzili:
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /i "IPv4" ^| findstr /v "127.0.0.1"') do (
    set IP=%%a
    goto :found
)
:found
echo %IP%
echo.

echo [3] Backend ishga tushmoqda...
echo.
cd "%~dp0backend"
if not exist node_modules (
    echo [!] node_modules yo'q. npm install ishga tushirilmoqda...
    call npm install
)

echo.
echo ========================================
echo   BACKEND TAYYOR!
echo ========================================
echo.
echo Backend manzili (kompyuter):
echo   http://localhost:3000/api
echo.
echo Backend manzili (telefon):
echo   http:%IP%:3000/api
echo.
echo Swagger docs:
echo   http:%IP%:3000/api/docs
echo.
echo Telefondan tekshiring:
echo   1. Telefon va kompyuter bir Wi-Fi da bo'lsin
echo   2. Telefon brauzerida ochish: http:%IP%:3000/api/docs
echo   3. Agar ochilsa - Backend tayyor!
echo.
echo ========================================
echo.

call npm run start:dev
