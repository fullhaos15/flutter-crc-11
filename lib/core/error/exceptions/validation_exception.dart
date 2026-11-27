import 'app_exception.dart';

/// Ответ сервера 400 (и другие 4xx, кроме 401/403).
class ValidationException extends AppException {
  const ValidationException();
}
