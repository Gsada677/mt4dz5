part of 'theme_bloc.dart';

@immutable
sealed class ThemeState extends Equatable{}

final class ThemeInitial extends ThemeState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
final class GetValueThemeState extends ThemeState{

  GetValueThemeState({required this.value});
  final bool value;


  @override
  // TODO: implement props
  List<Object?> get props => [value];
}
