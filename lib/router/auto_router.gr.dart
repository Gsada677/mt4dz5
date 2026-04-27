// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i4;
import 'package:dz_my_aplication/ui/search_citys/search_citys.dart' as _i1;
import 'package:dz_my_aplication/ui/settings/settings_page.dart' as _i2;
import 'package:dz_my_aplication/weather/weather_params.dart' as _i6;
import 'package:dz_my_aplication/weather_page.dart' as _i3;
import 'package:flutter/material.dart' as _i5;

/// generated route for
/// [_i1.SearchCityPage]
class SearchCityRoute extends _i4.PageRouteInfo<void> {
  const SearchCityRoute({List<_i4.PageRouteInfo>? children})
    : super(SearchCityRoute.name, initialChildren: children);

  static const String name = 'SearchCityRoute';

  static _i4.PageInfo page = _i4.PageInfo(
    name,
    builder: (data) {
      return const _i1.SearchCityPage();
    },
  );
}

/// generated route for
/// [_i2.SettingsPage]
class SettingsRoute extends _i4.PageRouteInfo<void> {
  const SettingsRoute({List<_i4.PageRouteInfo>? children})
    : super(SettingsRoute.name, initialChildren: children);

  static const String name = 'SettingsRoute';

  static _i4.PageInfo page = _i4.PageInfo(
    name,
    builder: (data) {
      return const _i2.SettingsPage();
    },
  );
}

/// generated route for
/// [_i3.WeatherPage]
class WeatherRoute extends _i4.PageRouteInfo<WeatherRouteArgs> {
  WeatherRoute({
    _i5.Key? key,
    required _i6.WeatherParams weatherParams,
    List<_i4.PageRouteInfo>? children,
  }) : super(
         WeatherRoute.name,
         args: WeatherRouteArgs(key: key, weatherParams: weatherParams),
         initialChildren: children,
       );

  static const String name = 'WeatherRoute';

  static _i4.PageInfo page = _i4.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WeatherRouteArgs>();
      return _i3.WeatherPage(key: args.key, weatherParams: args.weatherParams);
    },
  );
}

class WeatherRouteArgs {
  const WeatherRouteArgs({this.key, required this.weatherParams});

  final _i5.Key? key;

  final _i6.WeatherParams weatherParams;

  @override
  String toString() {
    return 'WeatherRouteArgs{key: $key, weatherParams: $weatherParams}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! WeatherRouteArgs) return false;
    return key == other.key && weatherParams == other.weatherParams;
  }

  @override
  int get hashCode => key.hashCode ^ weatherParams.hashCode;
}
