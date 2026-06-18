import 'package:dartz/dartz.dart';
import '../entity/response/coin_entity.dart';
import '../utils/failure.dart';
import '../utils/success.dart';

abstract class FavoritesRepository {
  Future<Either<Failure, List<CoinEntity>>> getFavorites();
  Future<Either<Failure, Success>> toggleFavorite({required String coinId});
  Future<bool> isFavorite({required String coinId});
}
