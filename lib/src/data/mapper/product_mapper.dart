import 'package:clean_shop/models/product_model.dart';
import 'package:clean_shop/src/domain/entities/product.dart';

extension ProductModelMapper on ProductModel {
  Product toEntity({bool isFavorite = false}) {
    return Product(
      id: id,
      title: title,
      price: price,
      description: description,
      category: category,
      imageUrl: image,
      rating: rate,
      isFavorite: isFavorite,
    );
  }
}

extension ProductEntityMapper on Product {
  ProductModel toModel() {
    return ProductModel(
      id: id,
      title: title,
      price: price,
      description: description,
      category: category,
      image: imageUrl,
      rate: rating,
    );
  }
}
