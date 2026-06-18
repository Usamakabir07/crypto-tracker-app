import 'package:dartz/dartz.dart';
import '../../entity/request/coin/get_coins_request.dart';
import '../../entity/response/coin_entity.dart';
import '../../repositories/coin_repository.dart';
import '../../utils/failure.dart';

class GetCoinsUseCase {
  final CoinRepository _repository;
  GetCoinsUseCase(this._repository);

  Future<Either<Failure, List<CoinEntity>>> call({
    required GetCoinsRequest request,
  }) => _repository.getCoins(request: request);
}
