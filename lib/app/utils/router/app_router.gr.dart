part of 'app_router.dart';

class SplashRoute extends PageRouteInfo<void> {
  const SplashRoute({List<PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);
  static const String name = 'SplashRoute';
  static PageInfo page = PageInfo(name, builder: _buildSplash);
  static Widget _buildSplash(RouteData data) => const _i1.SplashPage();
}

class CoinListRoute extends PageRouteInfo<void> {
  const CoinListRoute({List<PageRouteInfo>? children})
    : super(CoinListRoute.name, initialChildren: children);
  static const String name = 'CoinListRoute';
  static const PageInfo page = PageInfo(name, builder: _buildCoinList);
  static Widget _buildCoinList(RouteData data) => const _i2.CoinListPage();
}

class CoinDetailRouteArgs {
  final String coinId;
  final Key? key;
  const CoinDetailRouteArgs({required this.coinId, this.key});
}

class CoinDetailRoute extends PageRouteInfo<CoinDetailRouteArgs> {
  CoinDetailRoute({
    required String coinId,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         CoinDetailRoute.name,
         args: CoinDetailRouteArgs(coinId: coinId, key: key),
         rawPathParams: {'coinId': coinId},
         initialChildren: children,
       );
  static const String name = 'CoinDetailRoute';
  static const PageInfo page = PageInfo(name, builder: _buildCoinDetail);
  static Widget _buildCoinDetail(RouteData data) {
    final args = data.argsAs<CoinDetailRouteArgs>();
    return _i3.CoinDetailPage(coinId: args.coinId);
  }
}
