import 'failure.dart';

/// Неверный запрос (400 и другие 4xx).
class ValidationFailure extends Failure {
  const ValidationFailure();
}
