import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'city_search_event.dart';
part 'city_search_state.dart';

class CitySearchBloc extends Bloc<CitySearchEvent, CitySearchState> {
  CitySearchBloc() : super(CitySearchInitial()) {
    on<CitySearchEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
