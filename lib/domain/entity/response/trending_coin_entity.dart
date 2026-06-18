class TrendingCoinEntity {
  final String id;
  final String name;
  final String symbol;
  final String? thumb;
  final int? marketCapRank;
  final double? priceChangePercentage24h;
  final double? price;

  const TrendingCoinEntity({
    required this.id,
    required this.name,
    required this.symbol,
    this.thumb,
    this.marketCapRank,
    this.priceChangePercentage24h,
    this.price,
  });
}
