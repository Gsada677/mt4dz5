
part of 'city_bloc.dart';

sealed class CityEvent extends Equatable{
  const CityEvent();
}
final class SearchCityEvent extends CityEvent{
   final String nameCountry;

  SearchCityEvent({required this.nameCountry});
  @override
  // TODO: implement props
  List<Object?> get props => [nameCountry];

}
