class Post {
  final String name;
  final String display_name;

  Post({required this.name, required this.display_name});
  Post copyWith({String?name,String?display_name}){
    return Post(name: name??this.name,display_name: display_name?? this.display_name);
  }
}