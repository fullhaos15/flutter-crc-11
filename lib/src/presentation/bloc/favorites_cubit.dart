import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/product.dart';
import '../../domain/usecases/get_favorites_usecase.dart';
import '../../domain/usecases/toggle_favorite_usecase.dart';
import 'failure_message.dart';

sealed class FavoritesState extends Equatable {
  const FavoritesState();

  @override
  List<Object?> get props => [];
}

class FavoritesInitial extends FavoritesState {
  const FavoritesInitial();
}

class FavoritesLoading extends FavoritesState {
  const FavoritesLoading();
}

class FavoritesEmpty extends FavoritesState {
  const FavoritesEmpty();
}

class FavoritesLoaded extends FavoritesState {
  const FavoritesLoaded(this.products);

  final List<Product> products;

  @override
  List<Object?> get props => [products];
}

class FavoritesError extends FavoritesState {
  const FavoritesError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit({
    required GetFavoritesUseCase getFavorites,
    required ToggleFavoriteUseCase toggleFavorite,
  })  : _getFavorites = getFavorites,
        _toggleFavorite = toggleFavorite,
        super(const FavoritesInitial());

  final GetFavoritesUseCase _getFavorites;
  final ToggleFavoriteUseCase _toggleFavorite;

  Future<void> load() async {
    if (state is FavoritesLoading) return;
    emit(const FavoritesLoading());

    final result = await _getFavorites();
    result.fold(
      (failure) => emit(FavoritesError(failure.message)),
      (items) => emit(
        items.isEmpty ? const FavoritesEmpty() : FavoritesLoaded(items),
      ),
    );
  }

  /// Возвращает true, если товар успешно убран из избранного.
  Future<bool> remove(Product product) async {
    final result = await _toggleFavorite(ToggleFavoriteParams(product));
    final ok = result.isRight();
    await load();
    return ok;
  }
}
