import '../../../domain/entity/response/coin_detail_entity.dart';

class CoinDetailDto {
  final String id;
  final String symbol;
  final String name;
  final String? image;
  final String? description;
  final double? currentPrice;
  final double? marketCap;
  final double? priceChangePercentage24h;
  final int? marketCapRank;
  final double? totalVolume;
  final double? high24h;
  final double? low24h;
  final double? ath;
  final double? atl;
  final double? circulatingSupply;
  final double? totalSupply;

  CoinDetailDto({
    required this.id,
    required this.symbol,
    required this.name,
    this.image,
    this.description,
    this.currentPrice,
    this.marketCap,
    this.priceChangePercentage24h,
    this.marketCapRank,
    this.totalVolume,
    this.high24h,
    this.low24h,
    this.ath,
    this.atl,
    this.circulatingSupply,
    this.totalSupply,
  });

  factory CoinDetailDto.fromJson(Map<String, dynamic> json) {
    final marketData = json['market_data'] as Map<String, dynamic>?;
    double? usd(String key) => (marketData?[key]?['usd'] as num?)?.toDouble();
    return CoinDetailDto(
      id: json['id'] ?? '',
      symbol: json['symbol'] ?? '',
      name: json['name'] ?? '',
      image: json['image']?['large'],
      description:
          (json['description']?['en'] as String?)?.isNotEmpty == true
              ? json['description']['en']
              : null,
      currentPrice: usd('current_price'),
      marketCap: usd('market_cap'),
      priceChangePercentage24h:
          (marketData?['price_change_percentage_24h'] as num?)?.toDouble(),
      marketCapRank: json['market_cap_rank'],
      totalVolume: usd('total_volume'),
      high24h: usd('high_24h'),
      low24h: usd('low_24h'),
      ath: usd('ath'),
      atl: usd('atl'),
      circulatingSupply:
          (marketData?['circulating_supply'] as num?)?.toDouble(),
      totalSupply: (marketData?['total_supply'] as num?)?.toDouble(),
    );
  }

  CoinDetailEntity toEntity() => CoinDetailEntity(
    id: id,
    symbol: symbol,
    name: name,
    image: image,
    description: description,
    currentPrice: currentPrice,
    marketCap: marketCap,
    priceChangePercentage24h: priceChangePercentage24h,
    marketCapRank: marketCapRank,
    totalVolume: totalVolume,
    high24h: high24h,
    low24h: low24h,
    ath: ath,
    atl: atl,
    circulatingSupply: circulatingSupply,
    totalSupply: totalSupply,
  );
}
