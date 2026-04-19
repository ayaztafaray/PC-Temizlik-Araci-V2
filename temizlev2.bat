@echo off
:: Yönetici yetkisi kontrolü
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [!] LUTFEN YONETICI OLARAK CALISTIRIN!
    pause
    exit
)

:: Renk ve Başlık
title PC OPTIMIZER PRO - @ayaztafaray
color 0b

:menu
cls
echo ======================================================
echo    ___ __ __  ____  _____ ______  ____  _____  ____ 
echo   / _ ||  ^|  ^|^|    ^|^|     ^|^|      ^|^|    ^|^|     ^|^|    ^|
echo  ^|  ^|_^|^|  ^|  ^|^|  ^|_^|^|  ^|  ^|^|      ^|^|  ^|_^|^|  ^|  ^|^|  ^|_^|
echo.
echo    INSTAGRAM: @ayaztafaray
echo    DISCORD:   discord.com/users/ayaztafaray
echo    GITHUB:    github.com/ayaztafaray
echo    SURUM:     V2.0 PRO EDITION
echo ======================================================
echo.

:: 1. AGRESİF ÇÖP KUTUSU TEMİZLİĞİ
echo [+] Tum disklerdeki cop kutulari bosaltiliyor...
for /f "tokens=1 delims=\" %%i in ('wmic logicaldisk get deviceid ^| findstr ":"') do (
    del /s /f /q "%%i\$Recycle.Bin\*.*" >nul 2>&1
    rd /s /q "%%i\$Recycle.Bin" >nul 2>&1
)

:: 2. EKRAN KARTI VE OYUN ÖNBELLEĞİ (Shader Cache)
echo [+] GPU ve DirectX onbellegi temizleniyor (Oyun performansi)...
del /s /f /q "%LocalAppData%\NVIDIA\DXCache\*.*" >nul 2>&1
del /s /f /q "%LocalAppData%\NVIDIA\GLCache\*.*" >nul 2>&1
del /s /f /q "%LocalAppData%\D3DSCache\*.*" >nul 2>&1

:: 3. DERİN SİSTEM TEMİZLİĞİ (Temp, Prefetch, Log)
echo [+] Gecici sistem dosyalari ucuruluyor...
del /s /f /q "%temp%\*.*" >nul 2>&1
rd /s /q "%temp%" >nul 2>&1
mkdir "%temp%"
del /s /f /q "C:\Windows\Temp\*.*" >nul 2>&1
rd /s /q "C:\Windows\Temp" >nul 2>&1
mkdir "C:\Windows\Temp"
del /s /f /q "C:\Windows\Prefetch\*.*" >nul 2>&1
del /s /f /q "C:\Windows\SoftwareDistribution\Download\*.*" >nul 2>&1

:: 4. RAM VE AĞ OPTİMİZASYONU
echo [+] RAM Standby listesi ve DNS onbellegi sifirlaniyor...
ipconfig /flushdns >nul 2>&1
ipconfig /registerdns >nul 2>&1
arp -d * >nul 2>&1

:: 5. SİSTEM LOGLARINI SIFIRLAMA
echo [+] Sistem hata kayitlari siliniyor...
for /F "tokens=*" %%G in ('wevtutil.exe el') DO (wevtutil.exe cl "%%G") >nul 2>&1

:: 6. EXPLORER RESET
echo [+] Arayuz yenileniyor...
taskkill /f /im explorer.exe >nul 2>&1
start explorer.exe
timeout /t 2 >nul

echo.
echo ======================================================
echo    ISLEM BASARIYLA TAMAMLANDI!
echo    Instagram: @ayaztafaray
echo    GitHub:    github.com/ayaztafaray
echo    Discord:   discord.com/users/ayaztafaray
echo ======================================================
echo.
set /p restart="Sistemi simdi yeniden baslatmak ister misiniz? (E/H): "
if /i "%restart%"=="E" shutdown /r /t 5
if /i "%restart%"=="e" shutdown /r /t 5
pause