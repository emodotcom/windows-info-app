# PowerShell Script'i .exe'ye Dönüştürme Script'i
# Bu script'i çalıştırmak için: .\build.ps1

Write-Host "PowerShell Script'i .exe'ye dönüştürülüyor..." -ForegroundColor Cyan

# PS2EXE modülünü kontrol et ve yükle
if (-not (Get-Module -ListAvailable -Name ps2exe)) {
    Write-Host "PS2EXE modülü yüklü değil. Yükleniyor..." -ForegroundColor Yellow
    
    # NuGet provider'ı yükle
    if (-not (Get-PackageProvider -Name NuGet -ListAvailable -ErrorAction SilentlyContinue)) {
        Write-Host "NuGet provider yükleniyor..." -ForegroundColor Yellow
        Install-PackageProvider -Name NuGet -MinimumVersion 2.8.5.201 -Force -Scope CurrentUser
    }
    
    # PS2EXE modülünü yükle
    Install-Module -Name ps2exe -Force -Scope CurrentUser -AllowClobber -SkipPublisherCheck
    Write-Host "PS2EXE modülü yüklendi!" -ForegroundColor Green
} else {
    Write-Host "PS2EXE modülü zaten yüklü." -ForegroundColor Green
}

# PS2EXE modülünü import et
Import-Module ps2exe

# Script dosyası yolu
$scriptPath = Join-Path $PSScriptRoot "info.ps1"
$exePath = Join-Path $PSScriptRoot "PC_Bilgi_Paneli.exe"

# .exe oluştur
Write-Host "`n.exe dosyası oluşturuluyor..." -ForegroundColor Cyan
Write-Host "Kaynak: $scriptPath" -ForegroundColor Gray
Write-Host "Hedef: $exePath" -ForegroundColor Gray

try {
    Invoke-ps2exe -inputFile $scriptPath -outputFile $exePath -iconFile $null -title "PC Bilgi Paneli" -description "Sistem Bilgi Paneli Uygulaması" -company "Kurumsal" -product "PC Bilgi Paneli" -copyright "Copyright © 2024" -version "1.0.0.0" -noConsole
    
    if (Test-Path $exePath) {
        Write-Host "`n✓ Başarılı! .exe dosyası oluşturuldu: $exePath" -ForegroundColor Green
        Write-Host "`nDosya boyutu: $((Get-Item $exePath).Length / 1KB) KB" -ForegroundColor Cyan
    } else {
        Write-Host "`n✗ Hata: .exe dosyası oluşturulamadı!" -ForegroundColor Red
    }
} catch {
    Write-Host "`n✗ Hata oluştu: $_" -ForegroundColor Red
    Write-Host "`nAlternatif yöntem: Script'i doğrudan çalıştırabilirsiniz:" -ForegroundColor Yellow
    Write-Host "powershell -ExecutionPolicy Bypass -File `"$scriptPath`"" -ForegroundColor Gray
}

Write-Host "`nÇıkmak için bir tuşa basın..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

