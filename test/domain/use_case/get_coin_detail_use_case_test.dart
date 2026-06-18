import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:crypto_tracker_app/domain/entity/request/coin/get_coin_detail_request.dart';
import 'package:crypto_tracker_app/domain/entity/response/coin_detail_entity.dart';
import 'package:crypto_tracker_app/domain/repositories/coin_repository.dart';
import 'package:crypto_tracker_app/domain/use_case/coin/get_coin_detail_use_case.dart';
import 'package:crypto_tracker_app/domain/utils/failure.dart';

class MockCoinRepository extends Mock implements CoinRepository {}

void main() {
  late GetCoinDetailUseCase useCase;
  late MockCoinRepository repository;

  setUp(() {
    repository = MockCoinRepository();
    useCase = GetCoinDetailUseCase(repository);
  });

  final request = const GetCoinDetailRequest(id: 'bitcoin');
  final coin = CoinDetailEntity(id: 'bitcoin', symbol: 'btc', name: 'Bitcoin');

  test('returns coin detail on success', () async {
    when(
      () => repository.getCoinDetail(request: request),
    ).thenAnswer((_) async => Right(coin));

    final result = await useCase(request: request);

    expect(result, Right(coin));
    verify(() => repository.getCoinDetail(request: request)).called(1);
  });

  test('returns failure on error', () async {
    when(
      () => repository.getCoinDetail(request: request),
    ).thenAnswer((_) async => Left(Failure()));

    final result = await useCase(request: request);

    expect(result, isA<Left>());
  });
}
