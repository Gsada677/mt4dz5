import 'package:bloc/bloc.dart';
import 'package:dz_my_aplication/main.dart';
import 'package:dz_my_aplication/model/country_model.dart';
import 'package:dz_my_aplication/service/Api_service.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'city_event.dart';
part 'city_state.dart';

class CityBloc extends Bloc<CityEvent, CityState> {
  final apiservice=ApiService();
  CityBloc() : super(CityInitial()) {
    on<SearchCityEvent>(_searchCountry);
  }
  Future<void>_searchCountry(SearchCityEvent event,Emitter<CityState>emit)async{
      try{
        emit(LoadingCityState());
        final cityModel=await apiservice.searchCountries(event.nameCountry);
        emit(LoadedCityState(cityModel));
      }catch(e,s){
        talker.handle(e,s);
        emit(ErrorCityState());
      }
    }
  }

