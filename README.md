# Clean Shop: шаблон Clean Architecture для Flutter (СРС 11)

Пример интернет-магазина (API: https://fakestoreapi.com) с новой функцией «Избранное с локальным сохранением».

## Запуск в VS Code

```bash
flutter create .          # если папки android/ios ещё нет
flutter pub get
flutter run
```

Если переносите в свой проект: скопируйте содержимое `lib/`, объедините зависимости из `pubspec.yaml`, затем `flutter pub get`.

## Структура

```
lib/
├── components/              LoadingView, ErrorView, EmptyView
├── constants/               ApiConstants, StorageKeys
├── models/                  ProductModel (DTO)
├── core/
│   ├── di/                  GetIt, injection_container.dart
│   ├── error/               Failure, исключения, guardCall
│   ├── rest_client/         RestClient (обёртка над Dio)
│   └── usecase/             базовый UseCase, NoParams
├── src/
│   ├── data/                datasources, mapper, repositories
│   ├── domain/              entities, repositories, usecases
│   └── presentation/        pages, widgets, bloc
└── main.dart
```

Зависимости направлены внутрь: Presentation → Domain ← Data.

## Обработка ошибок

| Ситуация | Исключение (Data) | Failure |
|---|---|---|
| Нет интернета, таймаут | NetworkException | NetworkFailure |
| 500 и другие 5xx | ServerException | ServerFailure |
| 401 / 403 | UnauthorizedException | UnauthorizedFailure |
| 400 и другие 4xx | ValidationException | ValidationFailure |
| Пустой результат | | Empty State |
| Ошибка хранилища | CacheException | CacheFailure |
| Любая другая | | UnknownFailure |

Маппинг HTTP-кодов делает `RestClient`, исключения в Failure превращает `guardCall`, Failure в текст для пользователя: `failure_message.dart`.

## Как перенести на свой проект

1. Замените `Product` на свою сущность (`Product` → `News`, `Movie` и т. д.).
2. Поменяйте `ProductModel.fromJson` под поля вашего API и `ApiConstants`.
3. Для каждой функции создайте Entity, абстрактный Repository, UseCase, DataSource, Bloc.
4. Зарегистрируйте новые классы в `injection_container.dart`.
