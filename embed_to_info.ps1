# Embedded images'ı info.ps1'e ekle
param(
    [string]$ScriptDir = "",
    [string]$EmbeddedFile = "",
    [string]$InfoFile = ""
)

# Script dizinini bul
if (-not $ScriptDir -or $ScriptDir -eq "") {
    if ($PSScriptRoot) {
        $ScriptDir = $PSScriptRoot
    } else {
        $ScriptDir = (Get-Location).Path
    }
}

# Eğer parametreler boşsa, varsayılan değerleri kullan
if (-not $EmbeddedFile -or $EmbeddedFile -eq "") {
    $EmbeddedFile = Join-Path $ScriptDir "embedded_images_code.ps1"
}
if (-not $InfoFile -or $InfoFile -eq "") {
    $InfoFile = Join-Path $ScriptDir "info.ps1"
}

if ((Test-Path $EmbeddedFile) -and (Test-Path $InfoFile)) {
    try {
        $embeddedContent = Get-Content $EmbeddedFile -Raw -Encoding UTF8
        $infoContent = Get-Content $InfoFile -Raw -Encoding UTF8
        $marker = '# Not: embedded_images_code.ps1 dosyası build sırasında buraya eklenecektir'
        
        if ($infoContent -match [regex]::Escape($marker)) {
            $replacement = $marker + "`n" + $embeddedContent
            $newContent = $infoContent -replace ([regex]::Escape($marker)), $replacement
            
            if ($newContent -ne $infoContent) {
                $newContent | Out-File -FilePath $InfoFile -Encoding UTF8 -NoNewline
                Write-Host 'Embedded images info.ps1 içine eklendi.' -ForegroundColor Green
                exit 0
            } else {
                Write-Host 'Embedded images eklenemedi (değişiklik yapılamadı).' -ForegroundColor Yellow
                exit 1
            }
        } else {
            Write-Host 'Marker bulunamadı, embedded images eklenemedi.' -ForegroundColor Yellow
            exit 1
        }
    } catch {
        Write-Host "Hata: $($_.Exception.Message)" -ForegroundColor Red
        exit 1
    }
} else {
    Write-Host 'Dosyalar bulunamadı.' -ForegroundColor Yellow
    exit 1
}

