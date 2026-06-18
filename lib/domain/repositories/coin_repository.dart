import 'package:crypto_tracker_app/domain/entity/response/coin_detail_entity.dart';
import 'package:dartz/dartz.dart';
import '../entity/request/coin/get_coin_detail_request.dart';
import '../entity/request/coin/get_coins_request.dart';
import '../entity/response/coin_entity.dart';
import '../entity/response/global_market_entity.dart';
import '../entity/response/trending_coin_entity.dart';
import '../utils/failure.dart';

abstract class CoinRepository {
  Future<Either<Failure, List<CoinEntity>>> getCoins({
    required GetCoinsRequest request,
  });
  Future<Either<Failure, CoinDetailEntity>> getCoinDetail({
    required GetCoinDetailRequest request,
  });
  Future<Either<Failure, GlobalMarketEntity>> getGlobalMarket();
  Future<Either<Failure, List<TrendingCoinEntity>>> getTrendingCoins();
}
