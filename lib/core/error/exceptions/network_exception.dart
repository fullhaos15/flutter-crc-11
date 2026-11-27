import 'app_exception.dart';

/// Нет интернета, таймаут, обрыв соединения.
class NetworkException extends AppException {
  const NetworkException();
}
