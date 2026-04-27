class DatailPageModel {

  final int placeId;
  final String lat;
  final String lan;
  final String name;
  final String desplay_name;

  DatailPageModel({required this.placeId, required this.lat, required this.lan, required this.name, required this.desplay_name});
  Map<String, dynamic> toJson() {
    return {
      "lat": lat,
      "lon": lan,
      'name':name,
      'display_name':desplay_name,
      'place_id':placeId,

    };
  }
    }
