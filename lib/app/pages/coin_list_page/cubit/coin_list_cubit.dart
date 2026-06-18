import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../domain/entity/request/coin/get_coins_request.dart';
import '../../../../domain/use_case/coin/get_coins_use_case.dart';
import '../../../../domain/use_case/coin/get_global_market_use_case.dart';
import '../../../../domain/use_case/coin/get_trending_coins_use_case.dart';
import '../../../../domain/use_case/favorites/toggle_favorite_use_case.dart';
import 'coin_list_state.dart';

class CoinListCubit extends Cubit<CoinListState> {
  final GetCoinsUseCase _getCoins;
  final GetGlobalMarketUseCase _getGlobalMarket;
  final GetTrendingCoinsUseCase _getTrendingCoins;
  final ToggleFavoriteUseCase _toggleFavorite;

  CoinListCubit({
    required GetCoinsUseCase getCoins,
    required GetGlobalMarketUseCase getGlobalMarket,
    required GetTrendingCoinsUseCase getTrendingCoins,
    required ToggleFavoriteUseCase toggleFavorite,
  }) : _getCoins = getCoins,
       _getGlobalMarket = getGlobalMarket,
       _getTrendingCoins = getTrendingCoins,
       _toggleFavorite = toggleFavorite,
       super(const CoinListState());

  Future<void> init() async {
    emit(state.copyWith(status: CoinListStatus.loading));
    await Future.wait([
      _fetchGlobalMarket(),
      _fetchTrending(),
      _fetchCoins(page: 1, reset: true),
    ]);
  }

  Future<void> refresh() async {
    emit(
      state.copyWith(
        status: CoinListStatus.loading,
        currentPage: 1,
        hasReachedMax: false,
      ),
    );
    await Future.wait([
      _fetchGlobalMarket(),
      _fetchTrending(),
      _fetchCoins(page: 1, reset: true),
    ]);
  }

  Future<void> fetchNextPage() async {
    if (state.hasReachedMax || state.status == CoinListStatus.loading) return;
    final nextPage = state.currentPage + 1;
    await _fetchCoins(page: nextPage, reset: false);
  }

  Future<void> _fetchCoins({required int page, required bool reset}) async {
    final result = await _getCoins(request: GetCoinsRequest(page: page));
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: CoinListStatus.failure,
          errorMessage: failure.content ?? 'Failed to load coins',
        ),
      ),
      (coins) {
        final updated = reset ? coins : [...state.coins, ...coins];
        emit(
          state.copyWith(
            status: CoinListStatus.success,
            coins: updated,
            currentPage: page,
            hasReachedMax: coins.isEmpty,
          ),
        );
      },
    );
  }

  Future<void> _fetchGlobalMarket() async {
    final result = await _getGlobalMarket();
    result.fold((_) {}, (market) => emit(state.copyWith(globalMarket: market)));
  }

  Future<void> _fetchTrending() async {
    final result = await _getTrendingCoins();
    result.fold((_) {}, (coins) => emit(state.copyWith(trendingCoins: coins)));
  }

  void search(String query) => emit(state.copyWith(searchQuery: query));

  Future<void> toggleFavorite(String coinId) async {
    await _toggleFavorite(coinId: coinId);
    final updated =
        state.coins.map((c) {
          if (c.id == coinId) c.isFavorite = !c.isFavorite;
          return c;
        }).toList();
    emit(state.copyWith(coins: updated));
  }
}
