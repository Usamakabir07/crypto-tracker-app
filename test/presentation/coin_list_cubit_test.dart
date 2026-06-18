import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:crypto_tracker_app/app/pages/coin_list_page/cubit/coin_list_cubit.dart';
import 'package:crypto_tracker_app/app/pages/coin_list_page/cubit/coin_list_state.dart';
import 'package:crypto_tracker_app/domain/entity/request/coin/get_coins_request.dart';
import 'package:crypto_tracker_app/domain/entity/response/coin_entity.dart';
import 'package:crypto_tracker_app/domain/entity/response/global_market_entity.dart';
import 'package:crypto_tracker_app/domain/use_case/coin/get_coins_use_case.dart';
import 'package:crypto_tracker_app/domain/use_case/coin/get_global_market_use_case.dart';
import 'package:crypto_tracker_app/domain/use_case/coin/get_trending_coins_use_case.dart';
import 'package:crypto_tracker_app/domain/use_case/favorites/toggle_favorite_use_case.dart';
import 'package:crypto_tracker_app/domain/utils/failure.dart';

class MockGetCoinsUseCase extends Mock implements GetCoinsUseCase {}

class MockGetGlobalMarketUseCase extends Mock
    implements GetGlobalMarketUseCase {}

class MockGetTrendingCoinsUseCase extends Mock
    implements GetTrendingCoinsUseCase {}

class MockToggleFavoriteUseCase extends Mock implements ToggleFavoriteUseCase {}

void main() {
  late MockGetCoinsUseCase getCoins;
  late MockGetGlobalMarketUseCase getGlobalMarket;
  late MockGetTrendingCoinsUseCase getTrendingCoins;
  late MockToggleFavoriteUseCase toggleFavorite;

  final coins = [CoinEntity(id: 'bitcoin', symbol: 'btc', name: 'Bitcoin')];

  setUpAll(() {
    registerFallbackValue(const GetCoinsRequest(page: 1));
  });

  setUp(() {
    getCoins = MockGetCoinsUseCase();
    getGlobalMarket = MockGetGlobalMarketUseCase();
    getTrendingCoins = MockGetTrendingCoinsUseCase();
    toggleFavorite = MockToggleFavoriteUseCase();
  });

  CoinListCubit buildCubit() => CoinListCubit(
    getCoins: getCoins,
    getGlobalMarket: getGlobalMarket,
    getTrendingCoins: getTrendingCoins,
    toggleFavorite: toggleFavorite,
  );

  void mockSuccess() {
    when(
      () => getGlobalMarket.call(),
    ).thenAnswer((_) async => const Right(GlobalMarketEntity()));
    when(
      () => getTrendingCoins.call(),
    ).thenAnswer((_) async => const Right([]));
    when(
      () => getCoins.call(request: any(named: 'request')),
    ).thenAnswer((_) async => Right(coins));
  }

  blocTest<CoinListCubit, CoinListState>(
    'emits success with coins on init',
    build: () {
      mockSuccess();
      return buildCubit();
    },
    act: (c) => c.init(),
    verify: (c) {
      expect(c.state.status, CoinListStatus.success);
      expect(c.state.coins, coins);
    },
  );

  blocTest<CoinListCubit, CoinListState>(
    'emits failure when coins fail',
    build: () {
      when(
        () => getGlobalMarket.call(),
      ).thenAnswer((_) async => const Right(GlobalMarketEntity()));
      when(
        () => getTrendingCoins.call(),
      ).thenAnswer((_) async => const Right([]));
      when(
        () => getCoins.call(request: any(named: 'request')),
      ).thenAnswer((_) async => Left(Failure()));
      return buildCubit();
    },
    act: (c) => c.init(),
    verify: (c) {
      expect(c.state.status, CoinListStatus.failure);
    },
  );

  blocTest<CoinListCubit, CoinListState>(
    'filters coins on search',
    build: () {
      mockSuccess();
      return buildCubit();
    },
    act: (c) async {
      await c.init();
      c.search('bit');
    },
    verify: (c) {
      expect(c.state.searchQuery, 'bit');
      expect(c.state.filteredCoins.length, 1);
    },
  );
}
