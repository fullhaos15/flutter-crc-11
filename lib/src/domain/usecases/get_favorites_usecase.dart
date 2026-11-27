import 'package:dartz/dartz.dart';

import 'package:clean_shop/core/error/failures.dart';
import 'package:clean_shop/core/usecase/usecase.dart';
import 'package:clean_shop/src/domain/entities/product.dart';
import 'package:clean_shop/src/domain/repositories/favorites_repository.dart';

class GetFavoritesUseCase implements UseCase<List<Product>, NoParams> {
  GetFavoritesUseCase(this.repository);

  final FavoritesRepository repository;

  @override
  Future<Either<Failure, List<Product>>> call([
    NoParams params = const NoParams(),
  ]) {
    return repository.getFavorites();
  }
}
