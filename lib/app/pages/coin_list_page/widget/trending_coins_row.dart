import 'package:crypto_tracker_app/app/pages/coin_list_page/widget/trending_coin_card.dart';
import 'package:crypto_tracker_app/app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import '../../../../domain/entity/response/trending_coin_entity.dart';

class TrendingCoinsRow extends StatelessWidget {
  final List<TrendingCoinEntity> coins;
  const TrendingCoinsRow({required this.coins, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '🔥 TRENDING · 24H',
                style: Theme.of(
                  context,
                ).textTheme.labelSmall?.copyWith(color: AppColors.slateGray),
              ),
              Text(
                '${coins.length} COINS',
                style: Theme.of(
                  context,
                ).textTheme.labelSmall?.copyWith(color: AppColors.slateGray),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 90,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: coins.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (_, i) => TrendingCoinCard(coin: coins[i]),
          ),
        ),
      ],
    );
  }
}
