import 'package:dartz/dartz.dart';
import '../../entity/request/coin/get_coin_detail_request.dart';
import '../../entity/response/coin_detail_entity.dart';
import '../../repositories/coin_repository.dart';
import '../../utils/failure.dart';

class GetCoinDetailUseCase {
  final CoinRepository _repository;
  GetCoinDetailUseCase(this._repository);

  Future<Either<Failure, CoinDetailEntity>> call({
    required GetCoinDetailRequest request,
  }) => _repository.getCoinDetail(request: request);
}
