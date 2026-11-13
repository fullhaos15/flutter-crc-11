import 'package:dartz/dartz.dart';

import '../../../core/error/error_handler.dart';
import '../../../core/error/exceptions.dart';
import '../../../core/error/failures.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_local_datasource.dart';
import '../datasources/product_remote_datasource.dart';
import '../mapper/product_mapper.dart';

class ProductRepositoryImpl implements ProductRepository {
  ProductRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  final ProductRemoteDataSource remoteDataSource;
  final ProductLocalDataSource localDataSource;

  @override
  Future<Either<Failure, List<Product>>> getProducts() {
    return guardCall(() async {
      final models = await remoteDataSource.getProducts();
      final favoriteIds = await _favoriteIds();
      return models
          .map((m) => m.toEntity(isFavorite: favoriteIds.contains(m.id)))
          .toList();
    });
  }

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

  /// Ошибка чтения избранного не должна ломать загрузку каталога.
  Future<Set<int>> _favoriteIds() async {
    try {
      final items = await localDataSource.getFavorites();
      return items.map((e) => e.id).toSet();
    } on CacheException {
      return <int>{};
    }
  }
}
