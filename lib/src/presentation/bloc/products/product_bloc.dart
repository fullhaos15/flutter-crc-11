import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:clean_shop/src/domain/entities/product.dart';
import 'package:clean_shop/src/domain/usecases/get_products_usecase.dart';
import 'package:clean_shop/src/domain/usecases/toggle_favorite_usecase.dart';
import 'package:clean_shop/src/presentation/bloc/failure_message.dart';

part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductBloc({
    required GetProductsUseCase getProducts,
    required ToggleFavoriteUseCase toggleFavorite,
  })  : _getProducts = getProducts,
        _toggleFavorite = toggleFavorite,
        super(const ProductInitial()) {
    on<ProductsRequested>(_onRequested);
    on<ProductFavoriteToggled>(_onFavoriteToggled);
    on<ProductFavoriteRemovedExternally>(_onFavoriteRemovedExternally);
  }

  final GetProductsUseCase _getProducts;
  final ToggleFavoriteUseCase _toggleFavorite;

  Future<void> _onRequested(
    ProductsRequested event,
    Emitter<ProductState> emit,
  ) async {
    // Защита от повторных запросов.
    if (state is ProductLoading) return;
    if (state is ProductLoaded && !event.force) return;
    if (state is ProductEmpty && !event.force) return;

    emit(const ProductLoading());

    final result = await _getProducts();
    result.fold(
      (failure) => emit(ProductError(failure.message)),
      (products) => emit(
        products.isEmpty ? const ProductEmpty() : ProductLoaded(products),
      ),
    );
  }

  Future<void> _onFavoriteToggled(
    ProductFavoriteToggled event,
    Emitter<ProductState> emit,
  ) async {
    final current = state;
    if (current is! ProductLoaded) return;

    final result = await _toggleFavorite(ToggleFavoriteParams(event.product));

    // Состояние могло измениться, пока шёл вызов.
    final latest = state;
    if (latest is! ProductLoaded) return;

    result.fold(
      (failure) {
        emit(latest.copyWith(actionError: failure.message));
        // Сбрасываем ошибку, чтобы такая же ошибка могла показаться снова.
        emit(latest.copyWith());
      },
      (_) {
        final updated = latest.products
            .map((p) => p.id == event.product.id
                ? p.copyWith(isFavorite: !event.product.isFavorite)
                : p)
            .toList();
        emit(latest.copyWith(products: updated));
      },
    );
  }

  void _onFavoriteRemovedExternally(
    ProductFavoriteRemovedExternally event,
    Emitter<ProductState> emit,
  ) {
    final current = state;
    if (current is! ProductLoaded) return;
    final updated = current.products
        .map((p) => p.id == event.productId ? p.copyWith(isFavorite: false) : p)
        .toList();
    emit(current.copyWith(products: updated));
  }
}
