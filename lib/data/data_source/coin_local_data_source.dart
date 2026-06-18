import 'package:hive_flutter/hive_flutter.dart';
import '../dto/response/coin_dto.dart';

abstract class CoinLocalDataSource {
  Future<void> cacheCoins({required List<CoinDto> coins, required int page});
  Future<List<CoinDto>> getCachedCoins({required int page});
  Future<void> toggleFavorite({required String coinId});
  Future<List<String>> getFavoriteIds();
  Future<bool> isFavorite({required String coinId});
}

class CoinLocalDataSourceImpl implements CoinLocalDataSource {
  static const _coinsBox = 'coins_cache';
  static const _favoritesBox = 'favorites';

  Box get _coins => Hive.box(_coinsBox);
  Box get _favorites => Hive.box(_favoritesBox);

  static Future<void> init() async {
    await Hive.openBox(_coinsBox);
    await Hive.openBox(_favoritesBox);
  }

  @override
  Future<void> cacheCoins({
    required List<CoinDto> coins,
    required int page,
  }) async {
    final data =
        coins
            .map(
              (c) => {
                'id': c.id,
                'symbol': c.symbol,
                'name': c.name,
                'image': c.image,
                'current_price': c.currentPrice,
                'market_cap': c.marketCap,
                'price_change_percentage_24h': c.priceChangePercentage24h,
                'market_cap_rank': c.marketCapRank,
                'total_volume': c.totalVolume,
                'high_24h': c.high24h,
                'low_24h': c.low24h,
              },
            )
            .toList();
    await _coins.put('page_$page', data);
  }

  @override
  Future<List<CoinDto>> getCachedCoins({required int page}) async {
    final data = _coins.get('page_$page');
    if (data == null) return [];
    return (data as List)
        .map((e) => CoinDto.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  @override
  Future<void> toggleFavorite({required String coinId}) async {
    if (_favorites.containsKey(coinId)) {
      await _favorites.delete(coinId);
    } else {
      await _favorites.put(coinId, true);
    }
  }

  @override
  Future<List<String>> getFavoriteIds() async =>
      _favorites.keys.cast<String>().toList();

  @override
  Future<bool> isFavorite({required String coinId}) async =>
      _favorites.containsKey(coinId);
}
