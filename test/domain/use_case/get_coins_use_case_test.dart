import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:crypto_tracker_app/domain/entity/request/coin/get_coins_request.dart';
import 'package:crypto_tracker_app/domain/entity/response/coin_entity.dart';
import 'package:crypto_tracker_app/domain/repositories/coin_repository.dart';
import 'package:crypto_tracker_app/domain/use_case/coin/get_coins_use_case.dart';
import 'package:crypto_tracker_app/domain/utils/failure.dart';

class MockCoinRepository extends Mock implements CoinRepository {}

void main() {
  late GetCoinsUseCase useCase;
  late MockCoinRepository repository;

  setUp(() {
    repository = MockCoinRepository();
    useCase = GetCoinsUseCase(repository);
  });

  final request = const GetCoinsRequest(page: 1);
  final coins = [CoinEntity(id: 'bitcoin', symbol: 'btc', name: 'Bitcoin')];

  test('returns coins on success', () async {
    when(
      () => repository.getCoins(request: request),
    ).thenAnswer((_) async => Right(coins));

    final result = await useCase(request: request);

    expect(result, Right(coins));
    verify(() => repository.getCoins(request: request)).called(1);
  });

  test('returns failure on error', () async {
    when(
      () => repository.getCoins(request: request),
    ).thenAnswer((_) async => Left(Failure()));

    final result = await useCase(request: request);

    expect(result, isA<Left>());
  });
}
