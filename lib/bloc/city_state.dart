part of 'city_bloc.dart';


sealed class CityState extends Equatable{
  const CityState();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

final class CityInitial extends CityState {}

final class LoadingCityState extends CityState {}
final class LoadedCityState extends CityState {
  const LoadedCityState(this.list);
  final List<CountryModel>list;
  @override
  // TODO: implement props
  List<Object> get props => [list];
}
final class ErrorCityState extends CityState {}
