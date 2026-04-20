import 'dart:async';

/// Sepet yönetim sınıfı
/// Ürünleri sepete ekler ve sayısını tutar
/// StreamController ile reactive state management sağlar
class CartManager {
  static final CartManager _instance = CartManager._internal();

  int _cartCount = 0;
  final StreamController<int> _cartStreamController =
      StreamController<int>.broadcast();

  factory CartManager() {
    return _instance;
  }

  CartManager._internal();

  /// Sepetteki ürün sayısını döndürür
  int get cartCount => _cartCount;

  /// Sepet sayısı değişikliklerini stream olarak döndürür
  Stream<int> get cartStream => _cartStreamController.stream;

  /// Sepete ürün ekler ve stream'e emit eder
  void addToCart() {
    _cartCount++;
    _cartStreamController.add(_cartCount);
  }

  /// Sepeti temizler ve stream'e emit eder
  void clearCart() {
    _cartCount = 0;
    _cartStreamController.add(_cartCount);
  }

  /// Kaynakları temizle
  void dispose() {
    _cartStreamController.close();
  }
}
