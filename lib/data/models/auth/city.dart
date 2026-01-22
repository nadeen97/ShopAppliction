class City {
  int id;
  String name;

  City({required this.id,required this.name});

  factory City.fromJson(Map<String, dynamic> json) {
    return City(id: json['id'], name: json['name']);}

  static List<City> fromJsonList(List<dynamic> jsonList) {
    return jsonList
        .map((json) => City.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}