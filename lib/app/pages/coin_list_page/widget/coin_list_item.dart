import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../../domain/entity/response/coin_entity.dart';

class CoinListItem extends StatelessWidget {
  final CoinEntity coin;
  final VoidCallback onTap;
  final VoidCallback onFavoriteTap;

  const CoinListItem({
    required this.coin,
    required this.onTap,
    required this.onFavoriteTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final isPositive = (coin.priceChangePercentage24h ?? 0) >= 0;
    return ListTile(
      onTap: onTap,
      leading: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 24,
            child: Text(
              '${coin.marketCapRank ?? ''}',
              style: Theme.of(context).textTheme.labelSmall,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(width: 8),
          coin.image != null
              ? CachedNetworkImage(
                imageUrl: coin.image!,
                width: 36,
                height: 36,
                errorWidget:
                    (_, __, ___) =>
                        const Icon(Icons.currency_bitcoin, size: 36),
              )
              : const Icon(Icons.currency_bitcoin, size: 36),
        ],
      ),
      title: Text(
        coin.name,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        '${coin.symbol.toUpperCase()} · \$${_formatLarge(coin.marketCap)}',
        style: Theme.of(context).textTheme.labelSmall,
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '\$${coin.currentPrice?.toStringAsFixed(2) ?? '--'}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                '${isPositive ? '+' : ''}${coin.priceChangePercentage24h?.toStringAsFixed(2) ?? '--'}%',
                style: TextStyle(
                  fontSize: 12,
                  color:
                      isPositive
                          ? const Color(0xFF00B894)
                          : const Color(0xFFE74C3C),
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: onFavoriteTap,
            child: Icon(
              coin.isFavorite ? Icons.star : Icons.star_border,
              color: coin.isFavorite ? Colors.amber : Colors.grey,
            ),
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
