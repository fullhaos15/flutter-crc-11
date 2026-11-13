import 'package:dartz/dartz.dart';

import '../../../core/error/failures.dart';
import '../../../core/usecase/usecase.dart';
import '../entities/product.dart';
import '../repositories/product_repository.dart';

class GetProductsUseCase implements UseCase<List<Product>, NoParams> {
  GetProductsUseCase(this.repository);

  final ProductRepository repository;

  @override
  Future<Either<Failure, List<Product>>> call([
    NoParams params = const NoParams(),
  ]) {
    return repository.getProducts();
  }
}
