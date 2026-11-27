part of 'favorites_cubit.dart';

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
