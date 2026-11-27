import 'package:dartz/dartz.dart';

import 'package:clean_shop/core/error/failures.dart';
import 'package:clean_shop/core/usecase/usecase.dart';
import 'package:clean_shop/src/domain/entities/product.dart';
import 'package:clean_shop/src/domain/repositories/favorites_repository.dart';
import 'package:clean_shop/src/domain/repositories/product_repository.dart';

/// Бизнес-правило: каталог показывается с отметками «в избранном».
/// UseCase объединяет два репозитория, поэтому Data Layer про это не знает.
class GetProductsUseCase implements UseCase<List<Product>, NoParams> {
  GetProductsUseCase({
    required this.productRepository,
    required this.favoritesRepository,
  });

  final ProductRepository productRepository;
  final FavoritesRepository favoritesRepository;

  @override
  Future<Either<Failure, List<Product>>> call([
    NoParams params = const NoParams(),
  ]) async {
    final productsResult = await productRepository.getProducts();
    if (productsResult.isLeft()) return productsResult;
    final products = productsResult.getOrElse(() => <Product>[]);

    // Ошибка чтения избранного не должна ломать загрузку каталога.
    final favoritesResult = await favoritesRepository.getFavorites();
    final favoriteIds = favoritesResult.fold(
      (_) => <int>{},
      (items) => items.map((e) => e.id).toSet(),
    );

    return Right(
      products
          .map((p) => p.copyWith(isFavorite: favoriteIds.contains(p.id)))
          .toList(),
    );
  }
}
