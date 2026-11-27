import 'package:dartz/dartz.dart';

import 'package:clean_shop/core/error/failures.dart';
import 'package:clean_shop/src/domain/entities/product.dart';

/// Каталог товаров.
abstract class ProductRepository {
  Future<Either<Failure, List<Product>>> getProducts();
}
