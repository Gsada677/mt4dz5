import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:dz_my_aplication/weather/bloc/weather_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dz_my_aplication/weather/weather_params.dart';
@RoutePage()
class WeatherPage extends StatefulWidget{
  const WeatherPage({super.key,required this.weatherParams});
final WeatherParams weatherParams;
  @override
  State<WeatherPage> createState() => _WeatherPageState();
}
class _WeatherPageState extends State<WeatherPage>{
  final WeatherBloc _weatherBloc = WeatherBloc();
  @override
  void initState() {
    super.initState();
    _weatherBloc.add(
      LoadedWeatherEvent(
        params: widget.weatherParams,),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Температура в Бишкеке",style: TextStyle(fontSize: 30,color: Colors.amber[800]),),
        ),
        body: Center(
          child: BlocBuilder<WeatherBloc , WeatherState>(
              bloc: _weatherBloc,
              builder: (context, state) {
                if(state is LoadingWeatherState){
                  return CircularProgressIndicator();
                }
                if (state is LoadedWeatherImageState){
                  return Text(
                    "${state.weatherModel.tem.temperature} ${state.weatherModel.temUnit.temperature}",
                    style: TextStyle(fontSize: 50),
                  );
                }
                if (state is ErrorWeaterState){
                  return Text("Ошибка",
                    style: TextStyle(fontSize: 10,color: Colors.green),
                  );
                }
                return Text("Nothin");
              }
          ),
        )
    );
  }

}