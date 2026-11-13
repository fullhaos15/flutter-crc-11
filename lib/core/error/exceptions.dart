/// Исключения Data Layer. Бросаются в RestClient / DataSource
/// и превращаются в Failure внутри Repository (см. error_handler.dart).
abstract class AppException implements Exception {
  const AppException();
}

/// Нет интернета, таймаут, обрыв соединения.
class NetworkException extends AppException {
  const NetworkException();
}

/// Ответ сервера 5xx.
class ServerException extends AppException {
  const ServerException();
}

/// Ответ сервера 401 / 403.
class UnauthorizedException extends AppException {
  const UnauthorizedException();
}

/// Ответ сервера 400 (и другие 4xx, кроме 401/403).
class ValidationException extends AppException {
  const ValidationException();
}

/// Ошибка локального хранилища.
class CacheException extends AppException {
  const CacheException();
}

/// Всё остальное.
class UnknownException extends AppException {
  const UnknownException();
}
