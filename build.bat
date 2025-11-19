@echo off
chcp 65001 >nul
title PC Bilgi Paneli - Derleme
color 0A

echo.
echo ========================================
echo   PC Bilgi Paneli - EXE Derleme
echo ========================================
echo.

REM Script dizinini bul
set "SCRIPT_DIR=%~dp0"
cd /d "%SCRIPT_DIR%"

echo [1/3] PS2EXE modülü kontrol ediliyor...
powershell -NoProfile -ExecutionPolicy Bypass -Command "if (-not (Get-Module -ListAvailable -Name ps2exe)) { Write-Host 'PS2EXE modülü yüklü değil. Yükleniyor...' -ForegroundColor Yellow; if (-not (Get-PackageProvider -Name NuGet -ListAvailable -ErrorAction SilentlyContinue)) { Install-PackageProvider -Name NuGet -MinimumVersion 2.8.5.201 -Force -Scope CurrentUser -ErrorAction SilentlyContinue | Out-Null }; Install-Module -Name ps2exe -Force -Scope CurrentUser -AllowClobber -SkipPublisherCheck -ErrorAction SilentlyContinue | Out-Null; Write-Host 'PS2EXE modülü yüklendi!' -ForegroundColor Green } else { Write-Host 'PS2EXE modülü zaten yüklü.' -ForegroundColor Green }"

if errorlevel 1 (
    echo.
    echo [HATA] PS2EXE modülü yüklenemedi!
    echo.
    pause
    exit /b 1
)

echo [1.5/3] Icon dosyası hazırlanıyor...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$scriptDir = '%SCRIPT_DIR%'; $pngPath = Join-Path $scriptDir 'app.png'; $icoPath = Join-Path $scriptDir 'app.ico'; if (Test-Path $pngPath) { try { Add-Type -AssemblyName System.Drawing; $bitmap = New-Object System.Drawing.Bitmap($pngPath); $iconHandle = $bitmap.GetHicon(); $tempIcon = [System.Drawing.Icon]::FromHandle($iconHandle); $iconStream = New-Object System.IO.MemoryStream; $tempIcon.Save($iconStream); $iconStream.Position = 0; $finalIcon = New-Object System.Drawing.Icon($iconStream); $fileStream = New-Object System.IO.FileStream($icoPath, [System.IO.FileMode]::Create); $finalIcon.Save($fileStream); $fileStream.Close(); $iconStream.Close(); $tempIcon.Dispose(); $finalIcon.Dispose(); $bitmap.Dispose(); Write-Host 'Icon dosyası oluşturuldu: app.ico' -ForegroundColor Green } catch { Write-Host 'Icon oluşturulamadı, devam ediliyor...' -ForegroundColor Yellow; Write-Host $_.Exception.Message -ForegroundColor Red } }"

echo [1.6/3] Embedded images dosyası kontrol ediliyor...
if exist "embedded_images_code.ps1" (
    echo [BILGI] embedded_images_code.ps1 dosyası bulundu. PNG dosyaları info.ps1 içine gömülüyor...
    cd /d "%SCRIPT_DIR%"
    powershell -NoProfile -ExecutionPolicy Bypass -File "embed_to_info.ps1"
    if errorlevel 1 (
        echo [UYARI] Embedded images eklenemedi, ancak build devam ediyor...
    )
) else (
    echo [UYARI] embedded_images_code.ps1 dosyası bulunamadı! PNG dosyaları exe içine gömülmeyecek.
)

echo.
echo [2/3] .exe dosyası oluşturuluyor...
echo.

powershell -NoProfile -ExecutionPolicy Bypass -Command "$scriptDir = '%SCRIPT_DIR%'; $scriptPath = Join-Path $scriptDir 'info.ps1'; $exePath = Join-Path $scriptDir 'TW INFO.exe'; $icoPath = Join-Path $scriptDir 'app.ico'; if (-not (Test-Path $scriptPath)) { Write-Host '[HATA] info.ps1 dosyası bulunamadı!' -ForegroundColor Red; exit 1 }; Import-Module ps2exe -ErrorAction SilentlyContinue; Write-Host 'Kaynak: ' -NoNewline; Write-Host $scriptPath -ForegroundColor Cyan; Write-Host 'Hedef: ' -NoNewline; Write-Host $exePath -ForegroundColor Cyan; if (Test-Path $icoPath) { Write-Host 'Icon: ' -NoNewline; Write-Host $icoPath -ForegroundColor Cyan }; Write-Host ''; $params = @{ inputFile = $scriptPath; outputFile = $exePath; title = 'TW INFO'; description = 'Sistem Bilgi Paneli Uygulaması'; company = 'Tailwind'; product = 'TW INFO'; copyright = 'Copyright © 2024 Tailwind'; version = '1.1.0.0'; noConsole = $true }; if (Test-Path $icoPath) { $params.iconFile = $icoPath }; try { Invoke-ps2exe @params -ErrorAction Stop; if (Test-Path $exePath) { $size = [math]::Round((Get-Item $exePath).Length / 1KB, 2); Write-Host '[BAŞARILI] .exe dosyası oluşturuldu!' -ForegroundColor Green; Write-Host 'Dosya boyutu: ' -NoNewline; Write-Host $size 'KB' -ForegroundColor Cyan; Write-Host 'Dosya konumu: ' -NoNewline; Write-Host $exePath -ForegroundColor Gray; exit 0 } else { Write-Host '[HATA] .exe dosyası oluşturulamadı!' -ForegroundColor Red; exit 1 } } catch { Write-Host '[HATA] ' -ForegroundColor Red -NoNewline; Write-Host $_.Exception.Message -ForegroundColor Yellow; exit 1 }"

if errorlevel 1 (
    echo.
    echo [HATA] Derleme başarısız oldu!
    echo.
    pause
    exit /b 1
)

echo.
echo [3/3] Tamamlandı!
echo.
echo ========================================
echo   Derleme başarıyla tamamlandı!
echo ========================================
echo.
echo .exe dosyası hazır: TW INFO.exe
echo.
echo [NOT] PNG dosyaları artık exe içine gömülü!
echo       Exe'yi istediğiniz klasöre taşıyabilirsiniz.
echo.
pause
