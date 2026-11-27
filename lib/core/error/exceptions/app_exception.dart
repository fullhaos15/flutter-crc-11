/// Базовое исключение Data Layer. Бросается в RestClient / DataSource
/// и превращается в Failure внутри Repository (см. error_handler.dart).
abstract class AppException implements Exception {
  const AppException();
}
