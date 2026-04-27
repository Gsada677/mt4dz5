import 'package:dz_my_aplication/ui/settings/bloc/theme_bloc.dart';
import 'package:flutter/material.dart';
import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class SettingsPage extends StatelessWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeBloc =
    context.read<ThemeBloc>();
    return Scaffold(
      appBar: AppBar(title: Text('Theme Settings'),),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('theme'),
                  BlocBuilder<ThemeBloc,ThemeState>(builder: (context,state) {
                    bool isDark = false;
                    if (state is GetValueThemeState) {
                      isDark = state.value;
                    }
                    return
                      Switch(value: isDark, onChanged: (value) {
                        themeBloc.add(ChangeTheneEvent(value: value));
                      }
          
                      );
                  }     
              )
                  
            ],
          ),
          ]
              ),
        ),
      )
    );
  }
}
