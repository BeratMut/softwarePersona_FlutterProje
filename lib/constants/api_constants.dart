/// API endpoint sabitleri
class ApiConstants {
  /// Temel URL
  static const String baseUrl = 'https://wantapi.com';

  /// Ürün listesi endpoint'i
  static const String productsEndpoint = '$baseUrl/products.php';

  /// Banner görseli URL
  static const String bannerUrl = '$baseUrl/assets/banner.png';

  /// Fallback API (FakeStore)
  static const String fakeStoreApi = 'https://fakestoreapi.com/products';

  /// API timeout süresi (saniye)
  static const int timeoutSeconds = 30;
}
