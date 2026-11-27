import 'package:dartz/dartz.dart';

import 'package:clean_shop/core/error/failures.dart';
import 'package:clean_shop/src/domain/entities/product.dart';

/// Избранное (локальное хранилище).
abstract class FavoritesRepository {
  Future<Either<Failure, List<Product>>> getFavorites();

  /// Переключает избранное: если [product.isFavorite] == true, убирает
  /// товар из избранного, иначе добавляет.
  Future<Either<Failure, Unit>> toggleFavorite(Product product);
}
