part of 'theme_bloc.dart';

@immutable
sealed class ThemeEvent extends Equatable{}
final class ChangeTheneEvent extends ThemeEvent{
  ChangeTheneEvent({required this.value});
  final bool value;


  @override
  // TODO: implement props
  List<Object?> get props => [value];
}
