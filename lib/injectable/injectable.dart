import 'package:crypto_tracker_app/app/common_widgets/app_language_drop_down/cubit/language_cubit.dart';
import 'package:crypto_tracker_app/app/common_widgets/app_theme_switcher/cubit/theme_cubit.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import '../data/data_source/coin_local_data_source.dart';
import '../data/data_source/coin_remote_data_source.dart';
import '../data/repositories/coin_repository_impl.dart';
import '../data/repositories/favorites_repository_impl.dart';
import '../domain/repositories/coin_repository.dart';
import '../domain/repositories/favorites_repository.dart';
import '../domain/use_case/coin/get_coin_detail_use_case.dart';
import '../domain/use_case/coin/get_coins_use_case.dart';
import '../domain/use_case/coin/get_global_market_use_case.dart';
import '../domain/use_case/coin/get_trending_coins_use_case.dart';
import '../domain/use_case/favorites/toggle_favorite_use_case.dart';

final getIt = GetIt.instance;

Future<void> injectDependencies() async {
  await Hive.initFlutter();
  await CoinLocalDataSourceImpl.init();

  final prefsBox = await Hive.openBox('prefs');

  getIt.registerLazySingleton<Dio>(() => _buildDio());

  getIt.registerLazySingleton<CoinRemoteDataSource>(
    () => CoinRemoteDataSourceImpl(getIt()),
  );
  getIt.registerLazySingleton<CoinLocalDataSource>(
    () => CoinLocalDataSourceImpl(),
  );

  getIt.registerLazySingleton<CoinRepository>(
    () => CoinRepositoryImpl(getIt(), getIt()),
  );
  getIt.registerLazySingleton<FavoritesRepository>(
    () => FavoritesRepositoryImpl(getIt()),
  );

  getIt.registerFactory(() => GetCoinsUseCase(getIt()));
  getIt.registerFactory(() => GetCoinDetailUseCase(getIt()));
  getIt.registerFactory(() => GetGlobalMarketUseCase(getIt()));
  getIt.registerFactory(() => GetTrendingCoinsUseCase(getIt()));
  getIt.registerFactory(() => ToggleFavoriteUseCase(getIt()));
  getIt.registerLazySingleton(() => ThemeCubit(prefsBox));
  getIt.registerLazySingleton(() => LanguageCubit());
}

Dio _buildDio() {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.coingecko.com/api/v3',
      receiveTimeout: const Duration(seconds: 10),
      connectTimeout: const Duration(seconds: 10),
    ),
  );
  dio.interceptors.addAll([
    InterceptorsWrapper(
      onRequest: (options, handler) {
        options.headers['Content-Type'] = 'application/json';
        options.headers['Accept'] = 'application/json';
        handler.next(options);
      },
    ),
    PrettyDioLogger(
      requestHeader: false,
      requestBody: false,
      responseBody: true,
      error: true,
      compact: true,
    ),
  ]);
  return dio;
}
