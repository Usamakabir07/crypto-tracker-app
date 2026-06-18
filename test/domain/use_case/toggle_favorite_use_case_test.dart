import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:crypto_tracker_app/domain/repositories/favorites_repository.dart';
import 'package:crypto_tracker_app/domain/use_case/favorites/toggle_favorite_use_case.dart';
import 'package:crypto_tracker_app/domain/utils/failure.dart';
import 'package:crypto_tracker_app/domain/utils/success.dart';

class MockFavoritesRepository extends Mock implements FavoritesRepository {}

void main() {
  late ToggleFavoriteUseCase useCase;
  late MockFavoritesRepository repository;

  setUp(() {
    repository = MockFavoritesRepository();
    useCase = ToggleFavoriteUseCase(repository);
  });

  test('returns success on toggle', () async {
    when(
      () => repository.toggleFavorite(coinId: 'bitcoin'),
    ).thenAnswer((_) async => Right(Success()));

    final result = await useCase(coinId: 'bitcoin');

    expect(result, isA<Right>());
    verify(() => repository.toggleFavorite(coinId: 'bitcoin')).called(1);
  });

  test('returns failure on error', () async {
    when(
      () => repository.toggleFavorite(coinId: 'bitcoin'),
    ).thenAnswer((_) async => Left(Failure()));

    final result = await useCase(coinId: 'bitcoin');

    expect(result, isA<Left>());
  });
}
