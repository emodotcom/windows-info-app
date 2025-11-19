# TW INFO

Windows için basit bir sistem bilgi paneli uygulaması. PowerShell ile yazıldı ve tek bir .exe dosyası olarak derlenebiliyor.

![Ekran Görüntüsü](ss.png)

## Özellikler

- Sistem bilgileri (CPU, RAM, Disk, GPU)
- Ağ bilgileri (IP, Gateway, DNS, WiFi adı)
- Ping izleme (3 saniyede bir otomatik ping)
- Tıklanabilir IP/Gateway/DNS (kopyala ve ping'e yapıştır)

## Kurulum

1. Projeyi indirin
2. `build.bat` dosyasını çalıştırın
3. `TW INFO.exe` dosyası oluşturulacak

## Kullanım

Oluşturulan `TW INFO.exe` dosyasını çalıştırın. Uygulama sistem bilgilerinizi gösterir ve ping izleme yapabilirsiniz.

## Gereksinimler

- Windows 10/11
- PowerShell 5.1 veya üzeri
- İnternet bağlantısı (ping için)

## Notlar

- İlk çalıştırmada PS2EXE modülü otomatik yüklenecektir
- PNG dosyaları exe içine gömülür, taşınabilir bir uygulama oluşturur

