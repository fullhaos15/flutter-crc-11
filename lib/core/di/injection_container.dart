import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../constants/api_constants.dart';
import '../../src/data/datasources/product_local_datasource.dart';
import '../../src/data/datasources/product_remote_datasource.dart';
import '../../src/data/repositories/product_repository_impl.dart';
import '../../src/domain/repositories/product_repository.dart';
import '../../src/domain/usecases/get_favorites_usecase.dart';
import '../../src/domain/usecases/get_products_usecase.dart';
import '../../src/domain/usecases/toggle_favorite_usecase.dart';
import '../../src/presentation/bloc/favorites_cubit.dart';
import '../../src/presentation/bloc/product_bloc.dart';
import '../rest_client/rest_client.dart';

final getIt = GetIt.instance;

/// Порядок регистрации: внешние зависимости → core → data sources →
/// repository → use cases → bloc/cubit.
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
  getIt.registerLazySingleton<ProductLocalDataSource>(
    () => ProductLocalDataSourceImpl(getIt<SharedPreferences>()),
  );

  // Repository
  getIt.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(
      remoteDataSource: getIt<ProductRemoteDataSource>(),
      localDataSource: getIt<ProductLocalDataSource>(),
    ),
  );

  // Use cases
  getIt.registerFactory(() => GetProductsUseCase(getIt<ProductRepository>()));
  getIt.registerFactory(() => GetFavoritesUseCase(getIt<ProductRepository>()));
  getIt.registerFactory(() => ToggleFavoriteUseCase(getIt<ProductRepository>()));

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
