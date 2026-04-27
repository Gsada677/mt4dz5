import 'package:dio/dio.dart';
import 'package:dz_my_aplication/Detail/Post.dart';
import 'package:dz_my_aplication/bloc/city_bloc.dart';
import 'package:dz_my_aplication/model/country_model.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

class DetailPage extends StatefulWidget {

final CountryModel? model;
final String desplay_name;
final String name;
  const DetailPage({super.key,  this.model, required this.desplay_name, required this.name});



  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final List<CountryModel>_list=[];
final CityBloc _cityBloc=CityBloc();

@override
void initState(){
  super.initState();
  _titleController=TextEditingController(text: widget.name);
  _descriptionController=TextEditingController(text: widget.desplay_name);
}

  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;



  Future<void> _confirmDelete() async {
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Удалить заметку?'),
        content: const Text('Действие нельзя отменить'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Нет'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Да'),
          ),
        ],
      ),
    );
    if (result == true) {
      deletePost(1);
      }
    }

  @override
  Widget build(BuildContext context) {
return Scaffold(
  appBar: AppBar(
    title: Text('Details'),
    actions: [
      IconButton(onPressed: _confirmDelete, icon: Icon(Icons.delete_outline))
    ],
  ),
      body:




          );
  }
              }
  Future<void>deletePost(int id) async{
    final  response = await http.delete(        Uri.parse('https://nominatim.openstreetmap.org/search$id',)
    );


  }
