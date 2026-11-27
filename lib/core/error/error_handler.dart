import 'package:dartz/dartz.dart';

import 'package:clean_shop/core/error/exceptions.dart';
import 'package:clean_shop/core/error/failures.dart';

/// Единая точка превращения исключений Data Layer в Failure.
/// Все Repository оборачивают обращения к DataSource в этот метод.
Future<Either<Failure, T>> guardCall<T>(Future<T> Function() action) async {
  try {
    return Right(await action());
  } on NetworkException {
    return const Left(NetworkFailure());
  } on ServerException {
    return const Left(ServerFailure());
  } on UnauthorizedException {
    return const Left(UnauthorizedFailure());
  } on ValidationException {
    return const Left(ValidationFailure());
  } on CacheException {
    return const Left(CacheFailure());
  } catch (_) {
    // Любая непредвиденная ошибка (например, ошибка парсинга JSON).
    return const Left(UnknownFailure());
  }
}
