import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:crypto_tracker_app/app/utils/router/app_router.dart';
import 'package:crypto_tracker_app/domain/entity/response/trending_coin_entity.dart';
import 'package:flutter/material.dart';

class TrendingCoinCard extends StatelessWidget {
  final TrendingCoinEntity coin;
  const TrendingCoinCard({super.key, required this.coin});

  @override
  Widget build(BuildContext context) {
    final isPositive = (coin.priceChangePercentage24h ?? 0) >= 0;
    return InkWell(
      onTap: () => context.pushRoute(CoinDetailRoute(coinId: coin.id)),
      child: Container(
        width: 150,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Theme.of(context).highlightColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                if (coin.thumb != null)
                  CachedNetworkImage(
                    imageUrl: coin.thumb!,
                    width: 20,
                    height: 20,
                  )
                else
                  const Icon(Icons.currency_bitcoin, size: 20),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    coin.symbol.toUpperCase(),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              coin.name,
              style: Theme.of(context).textTheme.labelSmall,
              overflow: TextOverflow.ellipsis,
            ),
            const Spacer(),
            Text(
              '${isPositive ? '+' : ''}${coin.priceChangePercentage24h?.toStringAsFixed(2) ?? '--'}%',
              style: TextStyle(
                fontSize: 11,
                color:
                    isPositive
                        ? const Color(0xFF00B894)
                        : const Color(0xFFE74C3C),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
