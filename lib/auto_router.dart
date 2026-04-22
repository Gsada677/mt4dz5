
import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
part 'auto_router.gr.dart';
@AutoRouterConfig()
class AppRouter extends RootStackRouter{
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: SearchCi)
  ]

}