import 'package:equatable/equatable.dart';

/// Иерархия ошибок, которую видят Domain и Presentation.
/// Технические исключения наружу не выходят.
abstract class Failure extends Equatable {
  const Failure();

  @override
  List<Object?> get props => [];
}

class NetworkFailure extends Failure {
  const NetworkFailure();
}

class ServerFailure extends Failure {
  const ServerFailure();
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure();
}

class ValidationFailure extends Failure {
  const ValidationFailure();
}

class CacheFailure extends Failure {
  const CacheFailure();
}

class UnknownFailure extends Failure {
  const UnknownFailure();
}
