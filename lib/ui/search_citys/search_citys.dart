import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:dz_my_aplication/Detail/detail_page.dart';
import 'package:dz_my_aplication/bloc/city_bloc.dart';
import 'package:dz_my_aplication/router/app_router.gr.dart';
import 'package:dz_my_aplication/weather/weather_params.dart';
import 'package:dz_my_aplication/weather_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
@RoutePage()
class SearchCityPage extends StatefulWidget {
  const SearchCityPage({super.key});

  @override
  State<SearchCityPage> createState() => _SearchCityPageState();
}

class _SearchCityPageState extends State<SearchCityPage> {
  final CityBloc _cityBloc =CityBloc();
@override
  void initState() {

    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(onPressed: (){
            context.router.push(SettingsRoute());
          }, icon: Icon(Icons.settings)),

        ],
      ),
        body: CustomScrollView(      slivers: [
      SliverToBoxAdapter(child: TextField(style: TextStyle(fontSize: 50),hintLocales: [],
          onChanged: (value){

    _cityBloc.add(SearchCityEvent(nameCountry: value));
    }
      ),),
        BlocBuilder(
          bloc: _cityBloc,
            builder: (context,state){
            if(state is LoadedCityState) {
              return SliverList.builder(itemCount: state.list.length,
                  itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: (){
                    final double lat= double.parse(state.list[index].lat);
                    final double lan= double.parse(state.list[index].lan);
                    final String desplay_name =
                        state.list[index].desplay_name;
                    final String name =
                        state.list[index].name;
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>DetailPage(desplay_name: desplay_name, name: name)));
                  },
                  child: Column(
                    children: [
                      Text('${state.list[index].name}',style:
                      TextStyle(fontSize: 50),),
                      SizedBox( height: 12),
                      Text('${state.list[index].desplay_name}',style:
                      TextStyle(fontSize: 40),),

                    ],
                  ),
                );
              }

              );
            }
            if (state is ErrorCityState) {
              return SliverToBoxAdapter(child: Text('ERROR',style:
              TextStyle(color: Colors.red,fontWeight: FontWeight.bold),),);
            }
            return SliverToBoxAdapter(child: CircularProgressIndicator(),);
        }
        ),
      ],
    )
    );
  }
}
