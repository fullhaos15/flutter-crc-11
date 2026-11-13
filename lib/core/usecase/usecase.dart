import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../error/failures.dart';

/// Базовый контракт UseCase: одно бизнес-действие.
abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

/// Для UseCase без параметров.
class NoParams extends Equatable {
  const NoParams();

  @override
  List<Object?> get props => [];
}
