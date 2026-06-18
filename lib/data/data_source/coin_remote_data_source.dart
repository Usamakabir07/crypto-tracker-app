import 'package:dio/dio.dart';
import '../dto/request/coin/get_coin_detail_request_dto.dart';
import '../dto/request/coin/get_coins_request_dto.dart';
import '../dto/response/coin_detail_dto.dart';
import '../dto/response/coin_dto.dart';
import '../dto/response/global_market_dto.dart';
import '../dto/response/trending_coin_dto.dart';

abstract class CoinRemoteDataSource {
  Future<List<CoinDto>> getCoins({required GetCoinsRequestDto request});
  Future<CoinDetailDto> getCoinDetail({
    required GetCoinDetailRequestDto request,
  });
  Future<GlobalMarketDto> getGlobalMarket();
  Future<List<TrendingCoinDto>> getTrendingCoins();
}

class CoinRemoteDataSourceImpl implements CoinRemoteDataSource {
  final Dio _dio;
  CoinRemoteDataSourceImpl(this._dio);

  @override
  Future<List<CoinDto>> getCoins({required GetCoinsRequestDto request}) async {
    final response = await _dio.get(
      '/coins/markets',
      queryParameters: request.toQueryParams(),
    );
    return (response.data as List).map((e) => CoinDto.fromJson(e)).toList();
  }

  @override
  Future<CoinDetailDto> getCoinDetail({
    required GetCoinDetailRequestDto request,
  }) async {
    final response = await _dio.get(
      '/coins/${request.id}',
      queryParameters: request.toQueryParams(),
    );
    return CoinDetailDto.fromJson(response.data);
  }

  @override
  Future<GlobalMarketDto> getGlobalMarket() async {
    final response = await _dio.get('/global');
    return GlobalMarketDto.fromJson(response.data);
  }

  @override
  Future<List<TrendingCoinDto>> getTrendingCoins() async {
    final response = await _dio.get('/search/trending');
    return (response.data['coins'] as List)
        .map((e) => TrendingCoinDto.fromJson(e))
        .toList();
  }
}
