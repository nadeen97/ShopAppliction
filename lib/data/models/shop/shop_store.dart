class ShopStore {
  num id;
  String name;
  String logo;
  num? rating;
  String location;
  var advertisement;

  ShopStore({
    required this.id,
    required this.name,
    required this.logo,
    this.rating,
   required this.location,
    this.advertisement,
  });

  factory ShopStore.fromJson(Map<String, dynamic> json) {
    return ShopStore(
      id: json['id'],
      name: json['name'],
      logo: json['logo'],
      rating: json['rating'],
      location: json['location'],
      advertisement: json['advertisement'],
    );
  }

  static List<ShopStore> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => ShopStore.fromJson(json as Map<String, dynamic>)).toList();
  }
}
