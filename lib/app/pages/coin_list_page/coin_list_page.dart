import 'package:auto_route/auto_route.dart';
import 'package:crypto_tracker_app/app/common_widgets/app_language_drop_down/language_switcher.dart';
import 'package:crypto_tracker_app/app/common_widgets/app_theme_switcher/theme_switcher.dart';
import 'package:crypto_tracker_app/app/theme/app_colors.dart';
import 'package:crypto_tracker_app/app/utils/router/app_router.dart';
import 'package:crypto_tracker_app/domain/use_case/coin/get_coins_use_case.dart';
import 'package:crypto_tracker_app/domain/use_case/coin/get_global_market_use_case.dart';
import 'package:crypto_tracker_app/domain/use_case/coin/get_trending_coins_use_case.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import '../../../injectable/injectable.dart';
import '../../../domain/use_case/favorites/toggle_favorite_use_case.dart';
import 'cubit/coin_list_cubit.dart';
import 'cubit/coin_list_state.dart';
import 'widget/coin_list_item.dart';
import 'widget/global_market_header.dart';
import 'widget/trending_coins_row.dart';

class CoinListPage extends StatelessWidget {
  const CoinListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (_) => CoinListCubit(
            getCoins: getIt<GetCoinsUseCase>(),
            getGlobalMarket: getIt<GetGlobalMarketUseCase>(),
            getTrendingCoins: getIt<GetTrendingCoinsUseCase>(),
            toggleFavorite: getIt<ToggleFavoriteUseCase>(),
          )..init(),
      child: const _CoinListView(),
    );
  }
}

class _CoinListView extends StatefulWidget {
  const _CoinListView();

  @override
  State<_CoinListView> createState() => _CoinListViewState();
}

class _CoinListViewState extends State<_CoinListView> {
  final _scrollController = ScrollController();
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<CoinListCubit>().fetchNextPage();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<CoinListCubit, CoinListState>(
          builder: (context, state) {
            return RefreshIndicator(
              onRefresh: () => context.read<CoinListCubit>().refresh(),
              child: CustomScrollView(
                controller: _scrollController,
                slivers: [
                  SliverAppBar(
                    floating: true,
                    actions: const [LanguageSwitcher(), ThemeSwitcher()],
                    title: const Text(
                      'Markets',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    bottom: PreferredSize(
                      preferredSize: const Size.fromHeight(56),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                        child: TextField(
                          controller: _searchController,
                          onChanged: context.read<CoinListCubit>().search,
                          decoration: InputDecoration(
                            hintText: 'Search coins...',
                            prefixIcon: const Icon(Icons.search),
                            filled: true,
                            fillColor: Theme.of(context).highlightColor,
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 0,
                              horizontal: 16,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Global Market
                  if (state.globalMarket != null)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                        child: GlobalMarketHeader(market: state.globalMarket!),
                      ),
                    ),

                  // Trending
                  if (state.trendingCoins.isNotEmpty)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 16),
                        child: TrendingCoinsRow(coins: state.trendingCoins),
                      ),
                    ),

                  // Coin list header
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              '#  ASSET',
                              style: Theme.of(context).textTheme.labelSmall
                                  ?.copyWith(color: AppColors.slateGray),
                            ),
                          ),
                          Text(
                            'PRICE · 24H',
                            style: Theme.of(context).textTheme.labelSmall
                                ?.copyWith(color: AppColors.slateGray),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // States
                  if (state.status == CoinListStatus.loading &&
                      state.coins.isEmpty)
                    SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (_, __) => _ShimmerItem(),
                        childCount: 10,
                      ),
                    )
                  else if (state.status == CoinListStatus.failure &&
                      state.coins.isEmpty)
                    SliverFillRemaining(
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.error_outline,
                              size: 48,
                              color: Colors.red,
                            ),
                            const SizedBox(height: 8),
                            Text(state.errorMessage ?? 'Something went wrong'),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed:
                                  () => context.read<CoinListCubit>().refresh(),
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      ),
                    )
                  else if (state.filteredCoins.isEmpty)
                    const SliverFillRemaining(
                      child: Center(child: Text('No coins found')),
                    )
                  else
                    SliverList(
                      delegate: SliverChildBuilderDelegate((context, i) {
                        if (i == state.filteredCoins.length) {
                          return state.hasReachedMax
                              ? const SizedBox()
                              : const Padding(
                                padding: EdgeInsets.all(16),
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              );
                        }
                        final coin = state.filteredCoins[i];
                        return CoinListItem(
                          coin: coin,
                          onTap:
                              () => context.pushRoute(
                                CoinDetailRoute(coinId: coin.id),
                              ),
                          onFavoriteTap:
                              () => context
                                  .read<CoinListCubit>()
                                  .toggleFavorite(coin.id),
                        );
                      }, childCount: state.filteredCoins.length + 1),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ShimmerItem extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor:
          Theme.of(context).brightness == Brightness.dark
              ? Colors.grey[800]!
              : Colors.grey[300]!,
      highlightColor:
          Theme.of(context).brightness == Brightness.dark
              ? Colors.grey[700]!
              : Colors.grey[100]!,
      child: ListTile(
        leading: Container(
          width: 36,
          height: 36,
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
        ),
        title: Container(height: 14, width: 100, color: Colors.white),
        subtitle: Container(height: 10, width: 60, color: Colors.white),
        trailing: Container(height: 14, width: 60, color: Colors.white),
      ),
    );
  }
}
