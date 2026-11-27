import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:clean_shop/src/domain/entities/product.dart';
import 'package:clean_shop/src/domain/usecases/get_favorites_usecase.dart';
import 'package:clean_shop/src/domain/usecases/toggle_favorite_usecase.dart';
import 'package:clean_shop/src/presentation/bloc/failure_message.dart';

part 'favorites_state.dart';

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
