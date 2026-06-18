import 'package:crypto_tracker_app/domain/entity/response/coin_detail_entity.dart';
import 'package:dartz/dartz.dart';
import '../../domain/entity/request/coin/get_coin_detail_request.dart';
import '../../domain/entity/request/coin/get_coins_request.dart';
import '../../domain/entity/response/coin_entity.dart';
import '../../domain/entity/response/global_market_entity.dart';
import '../../domain/entity/response/trending_coin_entity.dart';
import '../../domain/repositories/coin_repository.dart';
import '../../domain/utils/enums/app_error.dart';
import '../../domain/utils/failure.dart';
import '../data_source/coin_local_data_source.dart';
import '../data_source/coin_remote_data_source.dart';
import '../dto/request/coin/get_coin_detail_request_dto.dart';
import '../dto/request/coin/get_coins_request_dto.dart';

class CoinRepositoryImpl implements CoinRepository {
  final CoinRemoteDataSource _remote;
  final CoinLocalDataSource _local;

  CoinRepositoryImpl(this._remote, this._local);

  @override
  Future<Either<Failure, List<CoinEntity>>> getCoins({
    required GetCoinsRequest request,
  }) async {
    try {
      final dtos = await _remote.getCoins(
        request: GetCoinsRequestDto(
          page: request.page,
          vsCurrency: request.vsCurrency,
        ),
      );
      await _local.cacheCoins(coins: dtos, page: request.page);
      final favoriteIds = await _local.getFavoriteIds();
      return Right(
        dtos.map((e) {
          final entity = e.toEntity();
          entity.isFavorite = favoriteIds.contains(e.id);
          return entity;
        }).toList(),
      );
    } catch (_) {
      final cached = await _local.getCachedCoins(page: request.page);
      if (cached.isNotEmpty) {
        final favoriteIds = await _local.getFavoriteIds();
        return Right(
          cached.map((e) {
            final entity = e.toEntity();
            entity.isFavorite = favoriteIds.contains(e.id);
            return entity;
          }).toList(),
        );
      }
      return Left(Failure(error: AppError.noInternetConnection));
    }
  }

  @override
  Future<Either<Failure, CoinDetailEntity>> getCoinDetail({
    required GetCoinDetailRequest request,
  }) async {
    try {
      final dto = await _remote.getCoinDetail(
        request: GetCoinDetailRequestDto(id: request.id),
      );
      final entity = dto.toEntity();
      entity.isFavorite = await _local.isFavorite(coinId: request.id);
      return Right(entity);
    } catch (_) {
      return Left(Failure(error: AppError.serverException));
    }
  }

  @override
  Future<Either<Failure, GlobalMarketEntity>> getGlobalMarket() async {
    try {
      return Right((await _remote.getGlobalMarket()).toEntity());
    } catch (_) {
      return Left(Failure(error: AppError.serverException));
    }
  }

  @override
  Future<Either<Failure, List<TrendingCoinEntity>>> getTrendingCoins() async {
    try {
      return Right(
        (await _remote.getTrendingCoins()).map((e) => e.toEntity()).toList(),
      );
    } catch (_) {
      return Left(Failure(error: AppError.serverException));
    }
  }
}
