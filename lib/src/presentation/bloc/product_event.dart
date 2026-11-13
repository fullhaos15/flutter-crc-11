part of 'product_bloc.dart';

sealed class ProductEvent extends Equatable {
  const ProductEvent();

  @override
  List<Object?> get props => [];
}

/// Загрузка каталога. [force] = true игнорирует уже загруженные данные
/// (кнопка «Повторить» / «Обновить»).
class ProductsRequested extends ProductEvent {
  const ProductsRequested({this.force = false});

  final bool force;

  @override
  List<Object?> get props => [force];
}

class ProductFavoriteToggled extends ProductEvent {
  const ProductFavoriteToggled(this.product);

  final Product product;

  @override
  List<Object?> get props => [product];
}

/// Товар убрали из избранного на другом экране — синхронизируем каталог
/// без повторного запроса к серверу.
class ProductFavoriteRemovedExternally extends ProductEvent {
  const ProductFavoriteRemovedExternally(this.productId);

  final int productId;

  @override
  List<Object?> get props => [productId];
}
