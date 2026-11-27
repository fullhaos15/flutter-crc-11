import 'app_exception.dart';

/// Ответ сервера 401 / 403.
class UnauthorizedException extends AppException {
  const UnauthorizedException();
}
