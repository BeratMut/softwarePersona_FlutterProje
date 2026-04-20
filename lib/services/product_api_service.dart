import 'package:http/http.dart' as http;
import 'dart:convert';
import '../constants/api_constants.dart';
import '../models/product.dart';

/// API servis sınıfı
/// HTTP isteklerini yönetir ve ürün verilerini getirir
class ProductApiService {
  // Singleton pattern
  static final ProductApiService _instance = ProductApiService._internal();

  factory ProductApiService() {
    return _instance;
  }

  ProductApiService._internal();

  /// Tüm ürünleri API'den getirir
  /// Hata durumunda fallback API'i kullanır
  Future<List<Product>> getProducts() async {
    try {
      final response = await http
          .get(Uri.parse(ApiConstants.productsEndpoint))
          .timeout(const Duration(seconds: ApiConstants.timeoutSeconds));

      if (response.statusCode == 200) {
        return _parseProducts(response.body);
      } else {
        // Fallback API'i dene
        return _getFallbackProducts();
      }
    } catch (e) {
      // Hata durumunda fallback API'i dene
      return _getFallbackProducts();
    }
  }

  /// Fallback API'den ürün verilerini getirir (FakeStore)
  Future<List<Product>> _getFallbackProducts() async {
    try {
      final response = await http
          .get(Uri.parse(ApiConstants.fakeStoreApi))
          .timeout(const Duration(seconds: ApiConstants.timeoutSeconds));

      if (response.statusCode == 200) {
        final products = _parseProducts(response.body);
        return products;
      }
      return [];
    } catch (e) {
      rethrow;
    }
  }

  /// JSON yanıtını Product listesine çevirir
  List<Product> _parseProducts(String responseBody) {
    try {
      final jsonData = jsonDecode(responseBody);

      // List formatı (FakeStore API)
      if (jsonData is List) {
        return jsonData
            .map((p) => Product.fromJson(p as Map<String, dynamic>))
            .toList();
      }

      // Map formatı (WantAPI ve benzeri)
      if (jsonData is Map) {
        // "data" key'ini kontrol et
        if (jsonData.containsKey('data')) {
          final data = jsonData['data'];
          if (data is List) {
            return data
                .map((p) => Product.fromJson(p as Map<String, dynamic>))
                .toList();
          }
        }

        // "products" key'ini kontrol et
        if (jsonData.containsKey('products')) {
          final products = jsonData['products'];
          if (products is List) {
            return products
                .map((p) => Product.fromJson(p as Map<String, dynamic>))
                .toList();
          }
        }
      }

      return [];
    } catch (e) {
      rethrow;
    }
  }
}
