import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import '../../pages/splash_page/splash_page.dart' as _i1;
import '../../pages/coin_list_page/coin_list_page.dart' as _i2;
import '../../pages/coin_detail_page/coin_detail_page.dart' as _i3;

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  AppRouter({super.navigatorKey});

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: SplashRoute.page, initial: true),
    AutoRoute(page: CoinListRoute.page),
    AutoRoute(page: CoinDetailRoute.page),
  ];
}
