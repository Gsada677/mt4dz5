import 'package:dz_my_aplication/ui/search_citys/search_citys.dart';
import 'package:flutter/material.dart';
import 'package:talker/talker.dart';
void main() {
  runApp(const MyApp());
}
final talker=Talker();
class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return
        MaterialApp(home: SearchCityPage(),);
  }

}
