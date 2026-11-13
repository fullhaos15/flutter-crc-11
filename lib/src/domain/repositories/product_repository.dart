import 'package:dartz/dartz.dart';

import '../../../core/error/failures.dart';
import '../entities/product.dart';

abstract class ProductRepository {
  /// Список товаров с проставленным признаком избранного.
  Future<Either<Failure, List<Product>>> getProducts();

  /// Избранные товары из локального хранилища.
  Future<Either<Failure, List<Product>>> getFavorites();

  /// Переключает избранное: если [product.isFavorite] == true, убирает
  /// товар из избранного, иначе добавляет.
  Future<Either<Failure, Unit>> toggleFavorite(Product product);
}
