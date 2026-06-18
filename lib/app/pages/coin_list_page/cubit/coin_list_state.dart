import '../../../../domain/entity/response/coin_entity.dart';
import '../../../../domain/entity/response/global_market_entity.dart';
import '../../../../domain/entity/response/trending_coin_entity.dart';

enum CoinListStatus { initial, loading, success, failure }

class CoinListState {
  final CoinListStatus status;
  final List<CoinEntity> coins;
  final List<TrendingCoinEntity> trendingCoins;
  final GlobalMarketEntity? globalMarket;
  final String? errorMessage;
  final bool hasReachedMax;
  final int currentPage;
  final String searchQuery;

  const CoinListState({
    this.status = CoinListStatus.initial,
    this.coins = const [],
    this.trendingCoins = const [],
    this.globalMarket,
    this.errorMessage,
    this.hasReachedMax = false,
    this.currentPage = 1,
    this.searchQuery = '',
  });

  CoinListState copyWith({
    CoinListStatus? status,
    List<CoinEntity>? coins,
    List<TrendingCoinEntity>? trendingCoins,
    GlobalMarketEntity? globalMarket,
    String? errorMessage,
    bool? hasReachedMax,
    int? currentPage,
    String? searchQuery,
  }) => CoinListState(
    status: status ?? this.status,
    coins: coins ?? this.coins,
    trendingCoins: trendingCoins ?? this.trendingCoins,
    globalMarket: globalMarket ?? this.globalMarket,
    errorMessage: errorMessage ?? this.errorMessage,
    hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    currentPage: currentPage ?? this.currentPage,
    searchQuery: searchQuery ?? this.searchQuery,
  );

  List<CoinEntity> get filteredCoins =>
      searchQuery.isEmpty
          ? coins
          : coins
              .where(
                (c) =>
                    c.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
                    c.symbol.toLowerCase().contains(searchQuery.toLowerCase()),
              )
              .toList();
}
