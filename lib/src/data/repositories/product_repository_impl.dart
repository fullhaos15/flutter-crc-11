import 'package:dartz/dartz.dart';

import 'package:clean_shop/core/error/error_handler.dart';
import 'package:clean_shop/core/error/failures.dart';
import 'package:clean_shop/src/data/datasources/product_remote_datasource.dart';
import 'package:clean_shop/src/data/mapper/product_mapper.dart';
import 'package:clean_shop/src/domain/entities/product.dart';
import 'package:clean_shop/src/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  ProductRepositoryImpl(this.remoteDataSource);

  final ProductRemoteDataSource remoteDataSource;

  @override
  Future<Either<Failure, List<Product>>> getProducts() {
    return guardCall(() async {
      final models = await remoteDataSource.getProducts();
      // API Model наружу не выходит: только Entity.
      return models.map((m) => m.toEntity()).toList();
    });
  }
}
