class CoinDetailEntity {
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
  bool isFavorite;

  CoinDetailEntity({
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
    this.isFavorite = false,
  });
}
