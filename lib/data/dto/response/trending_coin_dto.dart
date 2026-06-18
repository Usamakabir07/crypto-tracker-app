import '../../../domain/entity/response/trending_coin_entity.dart';

class TrendingCoinDto {
  final String id;
  final String name;
  final String symbol;
  final String? thumb;
  final int? marketCapRank;
  final double? priceChangePercentage24h;
  final double? price;

  TrendingCoinDto({
    required this.id,
    required this.name,
    required this.symbol,
    this.thumb,
    this.marketCapRank,
    this.priceChangePercentage24h,
    this.price,
  });

  factory TrendingCoinDto.fromJson(Map<String, dynamic> json) {
    final item = json['item'] as Map<String, dynamic>? ?? json;
    final data = item['data'] as Map<String, dynamic>?;
    return TrendingCoinDto(
      id: item['id'] ?? '',
      name: item['name'] ?? '',
      symbol: item['symbol'] ?? '',
      thumb: item['thumb'],
      marketCapRank: item['market_cap_rank'],
      priceChangePercentage24h:
          (data?['price_change_percentage_24h']?['usd'] as num?)?.toDouble(),
      price: (data?['price'] as num?)?.toDouble(),
    );
  }

  TrendingCoinEntity toEntity() => TrendingCoinEntity(
    id: id,
    name: name,
    symbol: symbol,
    thumb: thumb,
    marketCapRank: marketCapRank,
    priceChangePercentage24h: priceChangePercentage24h,
    price: price,
  );
}
