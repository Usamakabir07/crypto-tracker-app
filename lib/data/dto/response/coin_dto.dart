import '../../../domain/entity/response/coin_entity.dart';

class CoinDto {
  final String id;
  final String symbol;
  final String name;
  final String? image;
  final double? currentPrice;
  final double? marketCap;
  final double? priceChangePercentage24h;
  final int? marketCapRank;
  final double? totalVolume;
  final double? high24h;
  final double? low24h;

  CoinDto({
    required this.id,
    required this.symbol,
    required this.name,
    this.image,
    this.currentPrice,
    this.marketCap,
    this.priceChangePercentage24h,
    this.marketCapRank,
    this.totalVolume,
    this.high24h,
    this.low24h,
  });

  factory CoinDto.fromJson(Map<String, dynamic> json) => CoinDto(
    id: json['id'] ?? '',
    symbol: json['symbol'] ?? '',
    name: json['name'] ?? '',
    image: json['image'],
    currentPrice: (json['current_price'] as num?)?.toDouble(),
    marketCap: (json['market_cap'] as num?)?.toDouble(),
    priceChangePercentage24h:
        (json['price_change_percentage_24h'] as num?)?.toDouble(),
    marketCapRank: json['market_cap_rank'],
    totalVolume: (json['total_volume'] as num?)?.toDouble(),
    high24h: (json['high_24h'] as num?)?.toDouble(),
    low24h: (json['low_24h'] as num?)?.toDouble(),
  );

  CoinEntity toEntity() => CoinEntity(
    id: id,
    symbol: symbol,
    name: name,
    image: image,
    currentPrice: currentPrice,
    marketCap: marketCap,
    priceChangePercentage24h: priceChangePercentage24h,
    marketCapRank: marketCapRank,
    totalVolume: totalVolume,
    high24h: high24h,
    low24h: low24h,
  );
}
