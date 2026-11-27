import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import 'package:clean_shop/core/error/failures.dart';
import 'package:clean_shop/core/usecase/usecase.dart';
import 'package:clean_shop/src/domain/entities/product.dart';
import 'package:clean_shop/src/domain/repositories/favorites_repository.dart';

class ToggleFavoriteParams extends Equatable {
  const ToggleFavoriteParams(this.product);

  /// Товар в состоянии ДО переключения.
  final Product product;

  @override
  List<Object?> get props => [product];
}

class ToggleFavoriteUseCase implements UseCase<Unit, ToggleFavoriteParams> {
  ToggleFavoriteUseCase(this.repository);

  final FavoritesRepository repository;

  @override
  Future<Either<Failure, Unit>> call(ToggleFavoriteParams params) {
    return repository.toggleFavorite(params.product);
  }
}
