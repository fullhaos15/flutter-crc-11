part of 'product_bloc.dart';

sealed class ProductState extends Equatable {
  const ProductState();

  @override
  List<Object?> get props => [];
}

class ProductInitial extends ProductState {
  const ProductInitial();
}

class ProductLoading extends ProductState {
  const ProductLoading();
}

class ProductEmpty extends ProductState {
  const ProductEmpty();
}

class ProductLoaded extends ProductState {
  const ProductLoaded(this.products, {this.actionError});

  final List<Product> products;

  /// Одноразовая ошибка действия (например, не удалось сохранить избранное).
  /// Показывается в SnackBar, список при этом остаётся на экране.
  final String? actionError;

  ProductLoaded copyWith({List<Product>? products, String? actionError}) {
    return ProductLoaded(
      products ?? this.products,
      actionError: actionError,
    );
  }

  @override
  List<Object?> get props => [products, actionError];
}

class ProductError extends ProductState {
  const ProductError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
