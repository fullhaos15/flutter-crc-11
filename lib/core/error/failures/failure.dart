import 'package:equatable/equatable.dart';

/// Базовая иерархия ошибок, которую видят Domain и Presentation.
/// Технические исключения наружу не выходят.
abstract class Failure extends Equatable {
  const Failure();

  @override
  List<Object?> get props => [];
}
