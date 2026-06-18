import 'package:flutter/material.dart';
import '../../../../domain/entity/response/global_market_entity.dart';

class GlobalMarketHeader extends StatelessWidget {
  final GlobalMarketEntity market;
  const GlobalMarketHeader({required this.market, super.key});

  @override
  Widget build(BuildContext context) {
    final isPositive = (market.marketCapChangePercentage24h ?? 0) >= 0;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).highlightColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'TOP 20 · 24H',
                style: Theme.of(context).textTheme.labelSmall,
              ),
              const SizedBox(height: 4),
              Text(
                '\$${_formatLarge(market.totalMarketCap)}',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              Text(
                '${isPositive ? '+' : ''}${market.marketCapChangePercentage24h?.toStringAsFixed(2)}%',
                style: TextStyle(
                  color:
                      isPositive
                          ? const Color(0xFF00B894)
                          : const Color(0xFFE74C3C),
                  fontSize: 12,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('VOL 24H', style: Theme.of(context).textTheme.labelSmall),
              const SizedBox(height: 4),
              Text(
                '\$${_formatLarge(market.totalVolume)}',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatLarge(double? value) {
    if (value == null) return '--';
    if (value >= 1e12) return '${(value / 1e12).toStringAsFixed(2)}T';
    if (value >= 1e9) return '${(value / 1e9).toStringAsFixed(2)}B';
    if (value >= 1e6) return '${(value / 1e6).toStringAsFixed(2)}M';
    return value.toStringAsFixed(2);
  }
}
