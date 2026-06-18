import 'package:dartz/dartz.dart';
import '../../entity/response/global_market_entity.dart';
import '../../repositories/coin_repository.dart';
import '../../utils/failure.dart';

class GetGlobalMarketUseCase {
  final CoinRepository _repository;
  GetGlobalMarketUseCase(this._repository);

  Future<Either<Failure, GlobalMarketEntity>> call() =>
      _repository.getGlobalMarket();
}
