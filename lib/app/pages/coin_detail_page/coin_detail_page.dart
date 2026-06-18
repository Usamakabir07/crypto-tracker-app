import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:crypto_tracker_app/app/common_widgets/failure_widget.dart';
import 'package:crypto_tracker_app/app/pages/coin_detail_page/widget/stat_card.dart';
import 'package:crypto_tracker_app/app/theme/app_colors.dart';
import 'package:crypto_tracker_app/domain/entity/response/coin_detail_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/use_case/coin/get_coin_detail_use_case.dart';
import '../../../domain/use_case/favorites/toggle_favorite_use_case.dart';
import '../../../injectable/injectable.dart';
import 'cubit/coin_detail_cubit.dart';
import 'cubit/coin_detail_state.dart';

@RoutePage()
class CoinDetailPage extends StatelessWidget {
  final String coinId;
  const CoinDetailPage({@PathParam('coinId') required this.coinId, super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (_) => CoinDetailCubit(
            getCoinDetail: getIt<GetCoinDetailUseCase>(),
            toggleFavorite: getIt<ToggleFavoriteUseCase>(),
          )..load(coinId: coinId),
      child: const _CoinDetailView(),
    );
  }
}

class _CoinDetailView extends StatelessWidget {
  const _CoinDetailView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CoinDetailCubit, CoinDetailState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title:
                state.coin != null
                    ? Text(
                      '${state.coin!.symbol.toUpperCase()} · RANK  #${state.coin!.marketCapRank ?? '--'}',
                      style: Theme.of(context).textTheme.titleSmall,
                    )
                    : const Text(''),
            actions: [
              if (state.coin != null)
                IconButton(
                  icon: Icon(
                    state.coin!.isFavorite ? Icons.star : Icons.star_border,
                    color: state.coin!.isFavorite ? Colors.amber : null,
                  ),
                  onPressed:
                      () => context.read<CoinDetailCubit>().toggleFavorite(),
                ),
            ],
          ),
          body: switch (state.status) {
            CoinDetailStatus.loading || CoinDetailStatus.initial =>
              const Center(child: CircularProgressIndicator()),
            CoinDetailStatus.failure => FailureWidget(
              message: state.errorMessage ?? 'Something went wrong',
              onRetry: () => context.read<CoinDetailCubit>().load(coinId: ''),
            ),
            CoinDetailStatus.success => _CoinDetailBody(coin: state.coin!),
          },
        );
      },
    );
  }
}

class _CoinDetailBody extends StatelessWidget {
  final CoinDetailEntity coin;
  const _CoinDetailBody({required this.coin});

  @override
  Widget build(BuildContext context) {
    final isPositive = (coin.priceChangePercentage24h ?? 0) >= 0;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (coin.image != null)
                CachedNetworkImage(imageUrl: coin.image!, width: 48, height: 48)
              else
                const Icon(Icons.currency_bitcoin, size: 48),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    coin.name,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  Text(
                    '\$${coin.currentPrice?.toStringAsFixed(2) ?? '--'}',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 1,
                    ),
                    decoration: BoxDecoration(
                      color:
                          isPositive
                              ? AppColors.positiveGreen
                              : AppColors.negativeRed,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          isPositive
                              ? Icons.arrow_drop_up
                              : Icons.arrow_drop_down,
                          size: 24,
                          color: AppColors.white,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          '${isPositive ? '+' : ''}${coin.priceChangePercentage24h?.toStringAsFixed(2) ?? '--'}%',
                          style: const TextStyle(
                            color: AppColors.white,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Market Stats
          Text(
            'MARKET STATS',
            style: Theme.of(
              context,
            ).textTheme.labelSmall?.copyWith(color: AppColors.slateGray),
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 2.2,
            children: [
              StatCard(
                label: 'MARKET CAP',
                value: '\$${_formatLarge(coin.marketCap)}',
              ),
              StatCard(
                label: 'VOLUME 24H',
                value: '\$${_formatLarge(coin.totalVolume)}',
              ),
              StatCard(
                label: 'ALL-TIME HIGH',
                value: '\$${coin.ath?.toStringAsFixed(2) ?? '--'}',
              ),
              StatCard(
                label: 'ALL-TIME LOW',
                value: '\$${coin.atl?.toStringAsFixed(4) ?? '--'}',
              ),
              StatCard(
                label: 'CIRCULATING SUPPLY',
                value: _formatLarge(coin.circulatingSupply),
              ),
              StatCard(
                label: 'MAX SUPPLY',
                value:
                    coin.totalSupply != null
                        ? _formatLarge(coin.totalSupply)
                        : '∞ uncapped',
              ),
            ],
          ),

          // Description
          if (coin.description != null && coin.description!.isNotEmpty) ...[
            const SizedBox(height: 24),
            Text(
              'ABOUT ${coin.name.toUpperCase()}',
              style: Theme.of(
                context,
              ).textTheme.labelMedium?.copyWith(color: AppColors.slateGray),
            ),
            const SizedBox(height: 8),
            Text(
              coin.description!.replaceAll(RegExp(r'<[^>]*>'), ''),
              style: Theme.of(context).textTheme.bodyMedium,
              maxLines: 50,
              overflow: TextOverflow.ellipsis,
            ),
          ],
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
