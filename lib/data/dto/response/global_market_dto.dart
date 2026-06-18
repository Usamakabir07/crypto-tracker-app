import '../../../domain/entity/response/global_market_entity.dart';

class GlobalMarketDto {
  final double? totalMarketCap;
  final double? totalVolume;
  final double? marketCapChangePercentage24h;

  GlobalMarketDto({
    this.totalMarketCap,
    this.totalVolume,
    this.marketCapChangePercentage24h,
  });

  factory GlobalMarketDto.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>?;
    return GlobalMarketDto(
      totalMarketCap: (data?['total_market_cap']?['usd'] as num?)?.toDouble(),
      totalVolume: (data?['total_volume']?['usd'] as num?)?.toDouble(),
      marketCapChangePercentage24h:
          (data?['market_cap_change_percentage_24h_usd'] as num?)?.toDouble(),
    );
  }

  GlobalMarketEntity toEntity() => GlobalMarketEntity(
    totalMarketCap: totalMarketCap,
    totalVolume: totalVolume,
    marketCapChangePercentage24h: marketCapChangePercentage24h,
  );
}
