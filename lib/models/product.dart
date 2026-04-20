/// Product model sınıfı
/// Ürün verilerini temsil eder ve JSON serileştirmeyi yönetir.
class Product {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final double rate;

  /// Constructor
  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rate,
  });

  /// JSON'dan Product objesine dönüştürme
  /// API'den gelen JSON verisini karşılar ve model objesine çevirir
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      description: json['description'] as String? ?? '',
      category: json['category'] as String? ?? '',
      image: json['image'] as String? ?? '',
      rate: (json['rate'] as num?)?.toDouble() ?? 0.0,
    );
  }

  /// Product objesini JSON'a dönüştürme
  /// Veri gönderirken kullanılır
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'description': description,
      'category': category,
      'image': image,
      'rate': rate,
    };
  }

  /// Equality operator
  /// İki Product objesinin eşit olup olmadığını kontrol eder
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Product &&
        other.id == id &&
        other.title == title &&
        other.price == price &&
        other.description == description &&
        other.category == category &&
        other.image == image &&
        other.rate == rate;
  }

  /// Hash code
  /// Objeyi hash tablosunda kullanmak için
  @override
  int get hashCode {
    return id.hashCode ^
        title.hashCode ^
        price.hashCode ^
        description.hashCode ^
        category.hashCode ^
        image.hashCode ^
        rate.hashCode;
  }

  /// Copy with metodu
  /// Objenin bazı özellikleri değiştirilmiş bir kopyasını oluşturur
  Product copyWith({
    int? id,
    String? title,
    double? price,
    String? description,
    String? category,
    String? image,
    double? rate,
  }) {
    return Product(
      id: id ?? this.id,
      title: title ?? this.title,
      price: price ?? this.price,
      description: description ?? this.description,
      category: category ?? this.category,
      image: image ?? this.image,
      rate: rate ?? this.rate,
    );
  }

  @override
  String toString() {
    return 'Product(id: $id, title: $title, price: $price, '
        'description: $description, category: $category, '
        'image: $image, rate: $rate)';
  }
}
