import 'package:dartz/dartz.dart';
import '../../domain/entity/response/coin_entity.dart';
import '../../domain/repositories/favorites_repository.dart';
import '../../domain/utils/failure.dart';
import '../../domain/utils/success.dart';
import '../data_source/coin_local_data_source.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  final CoinLocalDataSource _local;
  FavoritesRepositoryImpl(this._local);

  @override
  Future<Either<Failure, List<CoinEntity>>> getFavorites() async {
    try {
      final ids = await _local.getFavoriteIds();
      return Right(
        ids
            .map(
              (id) =>
                  CoinEntity(id: id, symbol: '', name: '', isFavorite: true),
            )
            .toList(),
      );
    } catch (_) {
      return Left(Failure());
    }
  }

  @override
  Future<Either<Failure, Success>> toggleFavorite({
    required String coinId,
  }) async {
    try {
      await _local.toggleFavorite(coinId: coinId);
      return Right(Success());
    } catch (_) {
      return Left(Failure());
    }
  }

  @override
  Future<bool> isFavorite({required String coinId}) =>
      _local.isFavorite(coinId: coinId);
}
