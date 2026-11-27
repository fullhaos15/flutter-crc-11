import 'package:clean_shop/core/error/failures.dart';

/// Человекочитаемые сообщения. Технический текст исключений
/// пользователю никогда не показывается.
extension FailureMessage on Failure {
  String get message {
    if (this is NetworkFailure) {
      return 'Нет подключения к интернету. Проверьте соединение и попробуйте снова.';
    }
    if (this is ServerFailure) {
      return 'Ошибка сервера. Попробуйте позже.';
    }
    if (this is UnauthorizedFailure) {
      return 'Требуется авторизация. Войдите в аккаунт.';
    }
    if (this is ValidationFailure) {
      return 'Некорректный запрос. Обновите приложение или повторите попытку.';
    }
    if (this is CacheFailure) {
      return 'Не удалось прочитать или сохранить данные на устройстве.';
    }
    return 'Что-то пошло не так. Попробуйте ещё раз.';
  }
}
