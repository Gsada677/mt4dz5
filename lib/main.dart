import 'package:dz_my_aplication/router/auto_router.dart';
import 'package:dz_my_aplication/ui/settings/bloc/theme_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talker/talker.dart';
void main() {
  runApp( MyApp());
}
final talker=Talker();
class MyApp extends StatelessWidget{
   MyApp({super.key});
final AppRouter _appRouter=AppRouter();
  @override
  Widget build(BuildContext context) {
    return
         BlocProvider(create: (context)=>ThemeBloc(),
             child: BlocBuilder<ThemeBloc, ThemeState>(
  builder: (context, state) {
     bool isDark=false;
    if (state is GetValueThemeState) {
     isDark= state.value;

    }
    return MaterialApp.router(routerConfig:_appRouter.config(),theme:isDark?ThemeData.dark():ThemeData.light(),);
  },
));
  }

}
