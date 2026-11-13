import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../core/error/failures.dart';
import '../../../core/usecase/usecase.dart';
import '../entities/product.dart';
import '../repositories/product_repository.dart';

class ToggleFavoriteParams extends Equatable {
  const ToggleFavoriteParams(this.product);

  /// Товар в состоянии ДО переключения.
  final Product product;

  @override
  List<Object?> get props => [product];
}

class ToggleFavoriteUseCase implements UseCase<Unit, ToggleFavoriteParams> {
  ToggleFavoriteUseCase(this.repository);

  final ProductRepository repository;

  @override
  Future<Either<Failure, Unit>> call(ToggleFavoriteParams params) {
    return repository.toggleFavorite(params.product);
  }
}
