import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:crypto_tracker_app/app/pages/coin_detail_page/cubit/coin_detail_cubit.dart';
import 'package:crypto_tracker_app/app/pages/coin_detail_page/cubit/coin_detail_state.dart';
import 'package:crypto_tracker_app/domain/entity/request/coin/get_coin_detail_request.dart';
import 'package:crypto_tracker_app/domain/entity/response/coin_detail_entity.dart';
import 'package:crypto_tracker_app/domain/use_case/coin/get_coin_detail_use_case.dart';
import 'package:crypto_tracker_app/domain/use_case/favorites/toggle_favorite_use_case.dart';
import 'package:crypto_tracker_app/domain/utils/failure.dart';
import 'package:crypto_tracker_app/domain/utils/success.dart';

class MockGetCoinDetailUseCase extends Mock implements GetCoinDetailUseCase {}

class MockToggleFavoriteUseCase extends Mock implements ToggleFavoriteUseCase {}

void main() {
  late CoinDetailCubit cubit;
  late MockGetCoinDetailUseCase getCoinDetail;
  late MockToggleFavoriteUseCase toggleFavorite;

  final coin = CoinDetailEntity(id: 'bitcoin', symbol: 'btc', name: 'Bitcoin');

  setUpAll(() {
    registerFallbackValue(const GetCoinDetailRequest(id: ''));
  });

  setUp(() {
    getCoinDetail = MockGetCoinDetailUseCase();
    toggleFavorite = MockToggleFavoriteUseCase();
    cubit = CoinDetailCubit(
      getCoinDetail: getCoinDetail,
      toggleFavorite: toggleFavorite,
    );
  });

  tearDown(() => cubit.close());

  blocTest<CoinDetailCubit, CoinDetailState>(
    'emits success on load',
    build: () {
      when(
        () => getCoinDetail.call(request: any(named: 'request')),
      ).thenAnswer((_) async => Right(coin));
      return cubit;
    },
    act: (c) => c.load(coinId: 'bitcoin'),
    expect:
        () => [
          isA<CoinDetailState>().having(
            (s) => s.status,
            'status',
            CoinDetailStatus.loading,
          ),
          isA<CoinDetailState>().having(
            (s) => s.status,
            'status',
            CoinDetailStatus.success,
          ),
        ],
  );

  blocTest<CoinDetailCubit, CoinDetailState>(
    'emits failure on error',
    build: () {
      when(
        () => getCoinDetail.call(request: any(named: 'request')),
      ).thenAnswer((_) async => Left(Failure()));
      return cubit;
    },
    act: (c) => c.load(coinId: 'bitcoin'),
    expect:
        () => [
          isA<CoinDetailState>().having(
            (s) => s.status,
            'status',
            CoinDetailStatus.loading,
          ),
          isA<CoinDetailState>().having(
            (s) => s.status,
            'status',
            CoinDetailStatus.failure,
          ),
        ],
  );

  blocTest<CoinDetailCubit, CoinDetailState>(
    'toggles favorite',
    build: () {
      when(
        () => getCoinDetail.call(request: any(named: 'request')),
      ).thenAnswer((_) async => Right(coin));
      when(
        () => toggleFavorite.call(coinId: any(named: 'coinId')),
      ).thenAnswer((_) async => Right(Success()));
      return cubit;
    },
    act: (c) async {
      await c.load(coinId: 'bitcoin');
      await c.toggleFavorite();
    },
    expect:
        () => [
          isA<CoinDetailState>().having(
            (s) => s.status,
            'status',
            CoinDetailStatus.loading,
          ),
          isA<CoinDetailState>().having(
            (s) => s.status,
            'status',
            CoinDetailStatus.success,
          ),
          isA<CoinDetailState>().having(
            (s) => s.coin!.isFavorite,
            'isFavorite',
            true,
          ),
        ],
  );
}
