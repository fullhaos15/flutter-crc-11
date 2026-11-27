import 'package:dartz/dartz.dart';

import 'package:clean_shop/core/error/error_handler.dart';
import 'package:clean_shop/core/error/failures.dart';
import 'package:clean_shop/src/data/datasources/favorites_local_datasource.dart';
import 'package:clean_shop/src/data/mapper/product_mapper.dart';
import 'package:clean_shop/src/domain/entities/product.dart';
import 'package:clean_shop/src/domain/repositories/favorites_repository.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  FavoritesRepositoryImpl(this.localDataSource);

  final FavoritesLocalDataSource localDataSource;

  @override
  Future<Either<Failure, List<Product>>> getFavorites() {
    return guardCall(() async {
      final models = await localDataSource.getFavorites();
      return models.map((m) => m.toEntity(isFavorite: true)).toList();
    });
  }

  @override
  Future<Either<Failure, Unit>> toggleFavorite(Product product) {
    return guardCall(() async {
      if (product.isFavorite) {
        await localDataSource.removeFavorite(product.id);
      } else {
        await localDataSource.addFavorite(product.toModel());
      }
      return unit;
    });
  }
}
