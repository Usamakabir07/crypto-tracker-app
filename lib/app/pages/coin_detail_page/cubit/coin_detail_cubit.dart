import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../domain/entity/request/coin/get_coin_detail_request.dart';
import '../../../../domain/use_case/coin/get_coin_detail_use_case.dart';
import '../../../../domain/use_case/favorites/toggle_favorite_use_case.dart';
import 'coin_detail_state.dart';

class CoinDetailCubit extends Cubit<CoinDetailState> {
  final GetCoinDetailUseCase _getCoinDetail;
  final ToggleFavoriteUseCase _toggleFavorite;

  CoinDetailCubit({
    required GetCoinDetailUseCase getCoinDetail,
    required ToggleFavoriteUseCase toggleFavorite,
  }) : _getCoinDetail = getCoinDetail,
       _toggleFavorite = toggleFavorite,
       super(const CoinDetailState());

  Future<void> load({required String coinId}) async {
    emit(state.copyWith(status: CoinDetailStatus.loading));
    final result = await _getCoinDetail(
      request: GetCoinDetailRequest(id: coinId),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: CoinDetailStatus.failure,
          errorMessage: failure.content ?? 'Failed to load coin',
        ),
      ),
      (coin) =>
          emit(state.copyWith(status: CoinDetailStatus.success, coin: coin)),
    );
  }

  Future<void> toggleFavorite() async {
    if (state.coin == null) return;
    await _toggleFavorite(coinId: state.coin!.id);
    final updated = state.coin!..isFavorite = !state.coin!.isFavorite;
    emit(state.copyWith(coin: updated));
  }
}
