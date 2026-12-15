@echo off
chcp 65001 >nul
echo ========================================
echo   GITHUB GA YUKLASH
echo ========================================
echo.

REM Git o'rnatilganini tekshirish
where git >nul 2>&1
if %errorlevel% neq 0 (
    echo [XATO] Git o'rnatilmagan!
    echo.
    echo Git yuklab olish:
    echo https://git-scm.com/download/win
    echo.
    pause
    exit /b 1
)

echo [OK] Git topildi
git --version
echo.

echo ========================================
echo   SOZLAMALAR
echo ========================================
echo.
set /p USERNAME="GitHub username ni kiriting: "
echo.
echo Repository manzili:
echo https://github.com/%USERNAME%/qarz-daftar
echo.
set /p CONFIRM="To'g'rimi? (Y/N): "
if /i not "%CONFIRM%"=="Y" goto end
echo.

echo ========================================
echo   GIT REPOSITORY YARATISH
echo ========================================
echo.

REM Git repository yaratish
if not exist .git (
    echo [1/8] Git init...
    git init
    echo.
)

REM .gitignore yaratish
echo [2/8] .gitignore yaratish...
(
echo node_modules/
echo build/
echo .env
echo .DS_Store
echo *.log
echo dist/
echo coverage/
echo .vscode/
echo .idea/
echo *.apk
echo *.aab
) > .gitignore
echo.

REM Git config
echo [3/8] Git config...
git config user.name "%USERNAME%"
git config user.email "%USERNAME%@users.noreply.github.com"
echo.

REM Fayllarni qo'shish
echo [4/8] Git add...
git add .
echo.

REM Commit
echo [5/8] Git commit...
git commit -m "Initial commit - Zamonaviy Qarz Daftar"
echo.

REM Branch
echo [6/8] Branch main yaratish...
git branch -M main
echo.

REM Remote add
echo [7/8] GitHub bilan ulash...
git remote remove origin >nul 2>&1
git remote add origin https://github.com/%USERNAME%/qarz-daftar.git
echo.

REM Push
echo [8/8] GitHub ga yuklash...
echo.
echo GitHub parolini kiriting (yoki personal access token):
git push -u origin main
echo.

if %errorlevel% equ 0 (
    echo ========================================
    echo   MUVAFFAQIYATLI YUKLANDI!
    echo ========================================
    echo.
    echo GitHub repository:
    echo https://github.com/%USERNAME%/qarz-daftar
    echo.
    echo GitHub Actions:
    echo https://github.com/%USERNAME%/qarz-daftar/actions
    echo.
    echo 5-7 daqiqadan keyin APK tayyor bo'ladi!
    echo.
    
    choice /C YN /M "GitHub ni brauzerda ochishni xohlaysizmi (Y/N)"
    if errorlevel 2 goto end
    if errorlevel 1 start https://github.com/%USERNAME%/qarz-daftar/actions
) else (
    echo ========================================
    echo   XATO!
    echo ========================================
    echo.
    echo GitHub username yoki parol noto'g'ri bo'lishi mumkin.
    echo.
    echo Yechim:
    echo 1. GitHub ga kiring: https://github.com
    echo 2. Yangi repository yarating: qarz-daftar
    echo 3. Ushbu skriptni qayta ishga tushiring
    echo.
    echo Yoki Personal Access Token yarating:
    echo https://github.com/settings/tokens
    echo.
)

:end
echo.
pause
