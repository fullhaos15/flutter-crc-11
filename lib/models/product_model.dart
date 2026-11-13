/// DTO: точное отражение JSON. Живёт только в Data Layer,
/// в Presentation попадает лишь после преобразования в Entity.
class ProductModel {
  const ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rate,
  });

  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final double rate;

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final rating = json['rating'];
    return ProductModel(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      price: (json['price'] as num).toDouble(),
      description: (json['description'] as String?) ?? '',
      category: (json['category'] as String?) ?? '',
      image: (json['image'] as String?) ?? '',
      rate: rating is Map<String, dynamic>
          ? ((rating['rate'] as num?)?.toDouble() ?? 0)
          : 0,
    );
  }

  /// Тот же формат, что и у API, чтобы fromJson читал и локальные данные.
  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'price': price,
        'description': description,
        'category': category,
        'image': image,
        'rating': {'rate': rate},
      };
}
