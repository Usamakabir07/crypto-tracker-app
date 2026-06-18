import 'package:dartz/dartz.dart';
import '../../entity/response/trending_coin_entity.dart';
import '../../repositories/coin_repository.dart';
import '../../utils/failure.dart';

class GetTrendingCoinsUseCase {
  final CoinRepository _repository;
  GetTrendingCoinsUseCase(this._repository);

  Future<Either<Failure, List<TrendingCoinEntity>>> call() =>
      _repository.getTrendingCoins();
}
