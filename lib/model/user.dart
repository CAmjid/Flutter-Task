class User {
  final int? id;
  final String name;
  final int? hight;
  final String image;

  User({this.id, required this.name, this.hight, required this.image});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(name: json['author'], image: json['download_url']);
  }
}
