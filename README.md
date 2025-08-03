# Fitness App

Flutter ile geliştirilmiş, Android ve iOS platformlarında çalışan fitness uygulaması.

## Özellikler

- ✨ Animasyonlu splash ekranı
- 📱 Responsive tasarım (telefon ve tablet desteği)
- 🌙 Koyu tema
- 🎨 Modern Material 3 tasarım
- 📐 Figma tasarımına uygun implementasyon

## Kurulum

### Gereksinimler
- Flutter SDK (3.7.2 veya üzeri)
- Dart SDK
- Android Studio / Xcode (platform desteği için)

### Adımlar

1. Projeyi klonlayın:
```bash
git clone [repo-url]
cd fitness_app
```

2. Dependencies'leri yükleyin:
```bash
flutter pub get
```

3. Splash görselini ekleyin:
   - `assets/images/` klasörüne `splash_image.png` veya `splash_image.jpg` dosyasını kopyalayın
   - Figma tasarımındaki görseli kullanın

4. Uygulamayı çalıştırın:
```bash
flutter run
```

## Proje Yapısı

```
lib/
├── main.dart           # Ana uygulama ve routing
├── splash_screen.dart  # Splash ekranı widget'ı
└── home_screen.dart    # Ana ekran (placeholder)

assets/
└── images/
    └── splash_image.png # Splash ekranı görseli
```

## Splash Ekranı Özellikleri

- 🎭 Fade ve scale animasyonları
- ⏱️ 3 saniye otomatik geçiş
- 📱 Responsive boyutlandırma
- 🔄 Yükleme göstergesi
- 🖼️ Fallback görsel desteği

## Platform Desteği

- ✅ Android
- ✅ iOS
- ✅ Responsive tasarım (telefon/tablet)

## Geliştirme

```bash
# Analiz
flutter analyze

# Test
flutter test

# Build (Android)
flutter build apk

# Build (iOS)
flutter build ios
```

## Tasarım Referansı

Figma: [Fitness App UI Kit](https://www.figma.com/design/MzLOLjdIEMafVDT7lhGe1s/Fitness-App-UI-Kit--Community-)

## Lisans

Bu proje MIT lisansı altında lisanslanmıştır.
