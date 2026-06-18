import 'package:dartz/dartz.dart';
import '../../repositories/favorites_repository.dart';
import '../../utils/failure.dart';
import '../../utils/success.dart';

class ToggleFavoriteUseCase {
  final FavoritesRepository _repository;
  ToggleFavoriteUseCase(this._repository);

  Future<Either<Failure, Success>> call({required String coinId}) =>
      _repository.toggleFavorite(coinId: coinId);
}
