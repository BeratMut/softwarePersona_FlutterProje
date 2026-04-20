# 📱 Mini Katalog Uygulaması (Berat Store)

**Flutter ile yazılmış profesyonel, temiz ve ölçeklenebilir bir e-ticaret uygulaması.**

---

## 📋 İçindekiler

- [Proje Hakkında](#proje-hakkında)
- [Özellikler](#özellikler)
- [Teknik Gereksinimler](#teknik-gereksinimler)
- [Kurulum](#kurulum)
- [Proje Yapısı](#proje-yapısı)
- [Kullanılan Teknolojiler](#kullanılan-teknolojiler)
- [Kod Prensipleri](#kod-prensipleri)
- [Ekran Görüntüleri](#ekran-görüntüleri)
- [API Kaynakları](#api-kaynakları)
- [Geliştirme Roadmap](#geliştirme-roadmap)

---

## 🎯 Proje Hakkında

**Berat Store** 5 günlük akademik proje kapsamında geliştirilmiş, Flutter framework'ü kullanılarak yazılmış modern bir e-commerce uygulamasıdır.

---

## ✨ Özellikler

### Ana Sayfa (Home Screen)

- ✅ Profesyonel gradient banner
- ✅ "Berat Store" başlığı ve açıklama
- ✅ Ürünlere yönlendiren CTA butonu
- ✅ 3 adet özellik kartı (Geniş Ürün Yelpazesi, Hızlı Teslimat, Güvenilir Alışveriş)
- ✅ Sepet ikonu ve sayaç (AppBar)

### Ürün Listesi (Product List)

- ✅ API'den dinamik ürün çekme
- ✅ 2 sütunlu GridView layout
- ✅ Profesyonel ProductCard widget'ları
- ✅ Ürün resmi, başlık, kategori, fiyat, rating gösterimi
- ✅ Loading, Error, Empty state yönetimi
- ✅ FutureBuilder ile veri async işleme

### Ürün Detayı (Product Detail)

- ✅ Tam boyut ürün görseli
- ✅ Kategori etiketi
- ✅ Ürün başlığı, fiyatı, rating'i
- ✅ Ayrıntılı açıklama metni
- ✅ "Sepete Ekle" butonu (SnackBar feedback)
- ✅ Sepet sayacı güncelleme

### Sepet Sistemi

- ✅ Singleton pattern ile global sepet yönetimi
- ✅ AppBar'da sepet ikonu + sayaç
- ✅ Ürün ekleme işlemi simülasyonu
- ✅ SnackBar ile bildirim sistemi

### Design & UX

- ✅ Material 3 tasarım sistemi
- ✅ Konsistent renk paleti (Mavi/Mor tonları)
- ✅ Responsive layout
- ✅ Smooth transitions ve animasyonlar
- ✅ Professional typography

---

## 📦 Teknik Gereksinimler

### İşletim Sistemi

- Windows 10 ve üzeri (geliştirme makinesi)
- Android 5.0+ (hedef cihaz)

### Yazılım

- **Flutter SDK**: v3.11.5 ve üzeri
- **Dart SDK**: v3.11.5 ve üzeri
- **Java JDK**: 11 ve üzeri
- **Android SDK**: API 21 ve üzeri

### Donanım

- Minimum 4GB RAM
- 500MB disk alanı

---

## 🚀 Kurulum

### 1. Depo'yu Klonla

```bash
git clone https://github.com/username/flutter_project.git
cd flutter_project
```

### 2. Bağımlılıkları Al

```bash
flutter pub get
```

### 3. Android Emülatörü Başlat

```bash
flutter emulators --launch <emulator_id>
```

### 4. Uygulamayı Çalıştır

```bash
flutter run
```

### 5. Hot Reload / Hot Restart

- **Hot Reload** (Kod değişiklikleri): `r`
- **Hot Restart** (Tüm state'i sıfırla): `R`
- **Quit**: `q`

---

## 📁 Proje Yapısı

```
flutter_project/
│
├── lib/
│   ├── main.dart                      # Uygulamanın giriş noktası
│   │
│   ├── constants/                     # Sabit değerler
│   │   ├── api_constants.dart        # API endpoint'leri
│   │   ├── app_constants.dart        # Renkler, padding, radius
│   │   └── index.dart                # Export dosyası
│   │
│   ├── models/                        # Veri modelleri
│   │   ├── product.dart              # Product sınıfı
│   │   └── index.dart                # Export dosyası
│   │
│   ├── services/                      # API ve iş mantığı
│   │   ├── product_api_service.dart  # HTTP istekleri
│   │   └── index.dart                # Export dosyası
│   │
│   ├── screens/                       # Sayfa ekranları
│   │   ├── home_screen.dart          # Ana sayfa
│   │   ├── product_list_screen.dart  # Ürün listesi
│   │   ├── product_detail_screen.dart # Ürün detayı
│   │   └── index.dart                # Export dosyası
│   │
│   ├── widgets/                       # Reusable bileşenler
│   │   ├── product_card.dart         # Ürün kartı
│   │   └── index.dart                # Export dosyası
│   │
│   └── utils/                         # Yardımcı araçlar
│       ├── cart_manager.dart         # Sepet yönetimi
│       └── index.dart                # Export dosyası
│
├── pubspec.yaml                       # Proje konfigürasyonu
├── pubspec.lock                       # Dependency lock dosyası
├── analysis_options.yaml              # Lint kuralları
├── README.md                          # Bu dosya
└── assets/                            # (İsteğe bağlı) Görseller

```

---

## 🛠️ Kullanılan Teknolojiler

### Framework & Language

- **Flutter 3.11.5+** - Cross-platform mobile framework
- **Dart 3.11.5+** - Programming language

### Packages

- **http: ^1.1.0** - HTTP client for API calls

### Architectural Patterns

- **Singleton Pattern** - CartManager (global state)
- **MVC (Model-View-Controller)** - Uygulamanın genel yapısı
- **Builder Pattern** - ProductCard, UI components

### Design Patterns

- **Future + FutureBuilder** - Async data handling
- **Navigation + Routes** - Screen routing
- **Theme + Constants** - Centralized styling

---

## 💡 Kod Prensipleri

### Clean Code (Temiz Kod)

✅ Anlaşılır isimler (meaningful names)
✅ Fonksiyonlar tek bir işi yapar (Single Responsibility)
✅ DRY ilkesi (Don't Repeat Yourself)
✅ KISS ilkesi (Keep It Simple, Stupid)

### SOLID İlkeleri

✅ **S** - Single Responsibility Principle
✅ **O** - Open/Closed Principle
✅ **L** - Liskov Substitution Principle
✅ **I** - Interface Segregation Principle
✅ **D** - Dependency Inversion Principle

### Flutter Best Practices

✅ Widget dekompozisyonu (small widgets)
✅ Const constructors
✅ Proper state management (Stateful/Stateless)
✅ Error handling (try-catch, FutureBuilder)
✅ Responsive design

---

## 📸 Ekran Görüntüleri

### 🏠 Ana Sayfa (Home Screen)

- Gradient banner ile "Berat Store" başlığı
- Ürünleri keşfet CTA butonu
- 3 özellik kartı
- Sepet ikonu (AppBar)

### 📦 Ürün Listesi (Product List)

- 2 sütunlu GridView
- ProductCard widget'ları
- Loading/Error/Empty states
- Sepet ikonu

### 🔍 Ürün Detayı (Product Detail)

- Tam boyut ürün görseli
- Kategori etiketi
- Fiyat ve rating
- Sepete Ekle butonu
- SnackBar bildirimi

---

## 🌐 API Kaynakları

### Birincil API

- **WantAPI**: `https://wantapi.com/products.php`
- Detay: Mock data API, JSON response

### Fallback API (Yedek)

- **FakeStore API**: `https://fakestoreapi.com/products`
- Detay: 20 ürün, production-ready
- Ürün değeri: `category`, `id`, `image`, `price`, `title`, `rating`

### Product Model Mapping

```dart
{
  "id": 1,
  "title": "Ürün Adı",
  "price": 29.99,
  "description": "Açıklama metni",
  "category": "electronics",
  "image": "https://example.com/image.jpg",
  "rate": 4.5  // FakeStore: rating.rate
}
```

---

## 🚧 Geliştirme Roadmap

### ✅ Tamamlanan (v1.0)

- [x] Ana sayfa tasarımı
- [x] Ürün listesi ekranı
- [x] Ürün detay ekranı
- [x] API integrasyon
- [x] Navigation sistemi
- [x] Sepet sistemi (simülasyon)
- [x] Design & styling

### 🔄 Planlanan Geliştirmeler

- [ ] Provider state management
- [ ] SharedPreferences - Favoriler sistemi
- [ ] Search & filtering
- [ ] Cart management (full)
- [ ] Checkout flow
- [ ] User authentication
- [ ] Firebase integration
- [ ] Unit & Widget tests
- [ ] Performance optimization

---

## 🐛 Bilinen Sorunlar

Şu anda bilinen bir sorun yok. Eğer bug bulursan, lütfen issue açınız.

---

## 📝 Lisans

Bu proje akademik amaçlar için açık kaynaktır. Kişisel ve ticari projeler için kullanabilirsiniz.

---

## 👨‍💻 Geliştirici

**Berat** - Flutter & Dart Developer

---

## 📧 İletişim

Sorular, öneriler veya hata raporları için iletişime geçebilirsiniz.

---

## 🙏 Teşekkürler

- Flutter Team
- FakeStore API
- WantAPI
- Community

---

**Yapıldığı Tarih**: Nisan 2026  
**Son Güncelleme**: Nisan 2026  
**Versiyon**: 1.0.0  
**Durum**: Aktif Geliştirme

---

Made with ❤️ by Berat
