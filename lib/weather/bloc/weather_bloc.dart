
import 'package:dz_my_aplication/service/Api_service.dart';
import 'package:dz_my_aplication/weather/weather_model.dart';
import 'package:dz_my_aplication/weather/weather_params.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
part 'weather_state.dart';
part 'weather_event.dart';
class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final ApiService apiService=ApiService();

  WeatherBloc() : super(WeatherInitial()) {
    on<LoadedWeatherEvent>((event, emit) async {
      try {
        emit(LoadingWeatherState());
        final WeatherModel weather = await apiService.getWeather
          (event.params);
        emit(LoadedWeatherImageState(weatherModel: weather));
      } catch (e,s) {
        print('Error fetching dogs: $e');
        emit(const ErrorWeaterState());
      }


    });
  }
}
