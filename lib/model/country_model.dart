import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
class CountryModel extends Equatable {

  final int placeId;
  final String lat;
  final String lan;
  final String name;
  final String desplay_name;
  CountryModel({required this.placeId, required this.lat, required this.lan,
    required this.name, required this.desplay_name});
factory CountryModel.fromJson(Map<String,dynamic>json){
  return CountryModel(desplay_name: (json['display_name']??'').toString(),
      placeId: int.tryParse(json['place_id']?.toString()??'')??0,
      name: (json['name']??'').toString(),
      lan: (json['lon']??'').toString(),
      lat: (json['lat']??'').toString(),
  );

}
@override
  List<Object?> get props => [desplay_name,placeId,lat,lan,name];
}
