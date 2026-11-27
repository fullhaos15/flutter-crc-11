import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:clean_shop/constants/api_constants.dart';
import 'package:clean_shop/core/rest_client/rest_client.dart';
import 'package:clean_shop/src/data/datasources/favorites_local_datasource.dart';
import 'package:clean_shop/src/data/datasources/product_remote_datasource.dart';
import 'package:clean_shop/src/data/repositories/favorites_repository_impl.dart';
import 'package:clean_shop/src/data/repositories/product_repository_impl.dart';
import 'package:clean_shop/src/domain/repositories/favorites_repository.dart';
import 'package:clean_shop/src/domain/repositories/product_repository.dart';
import 'package:clean_shop/src/domain/usecases/get_favorites_usecase.dart';
import 'package:clean_shop/src/domain/usecases/get_products_usecase.dart';
import 'package:clean_shop/src/domain/usecases/toggle_favorite_usecase.dart';
import 'package:clean_shop/src/presentation/bloc/favorites/favorites_cubit.dart';
import 'package:clean_shop/src/presentation/bloc/products/product_bloc.dart';

final getIt = GetIt.instance;

/// Порядок регистрации: внешние зависимости → core → data sources →
/// repositories → use cases → bloc/cubit.
Future<void> configureDependencies() async {
  // External
  final prefs = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(prefs);
  getIt.registerLazySingleton<Dio>(
    () => Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: ApiConstants.connectTimeout,
        receiveTimeout: ApiConstants.receiveTimeout,
      ),
    ),
  );

  // Core
  getIt.registerLazySingleton<RestClient>(() => RestClient(getIt<Dio>()));

  // Data sources
  getIt.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductRemoteDataSourceImpl(getIt<RestClient>()),
  );
  getIt.registerLazySingleton<FavoritesLocalDataSource>(
    () => FavoritesLocalDataSourceImpl(getIt<SharedPreferences>()),
  );

  // Repositories
  getIt.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(getIt<ProductRemoteDataSource>()),
  );
  getIt.registerLazySingleton<FavoritesRepository>(
    () => FavoritesRepositoryImpl(getIt<FavoritesLocalDataSource>()),
  );

  // Use cases
  getIt.registerFactory(
    () => GetProductsUseCase(
      productRepository: getIt<ProductRepository>(),
      favoritesRepository: getIt<FavoritesRepository>(),
    ),
  );
  getIt.registerFactory(
    () => GetFavoritesUseCase(getIt<FavoritesRepository>()),
  );
  getIt.registerFactory(
    () => ToggleFavoriteUseCase(getIt<FavoritesRepository>()),
  );

  // Presentation
  getIt.registerFactory(
    () => ProductBloc(
      getProducts: getIt<GetProductsUseCase>(),
      toggleFavorite: getIt<ToggleFavoriteUseCase>(),
    ),
  );
  getIt.registerFactory(
    () => FavoritesCubit(
      getFavorites: getIt<GetFavoritesUseCase>(),
      toggleFavorite: getIt<ToggleFavoriteUseCase>(),
    ),
  );
}
