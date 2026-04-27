
import 'package:auto_route/auto_route.dart';
import 'package:dz_my_aplication/router/app_router.gr.dart';
import 'package:flutter/material.dart';

import 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter{
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page:SearchCityRoute.page,initial: true ),
    AutoRoute(page:WeatherRoute.page,),
AutoRoute(page: SettingsRoute.page),
  ];

}