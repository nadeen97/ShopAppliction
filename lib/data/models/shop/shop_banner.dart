class ShopBanner {
  num id;
  String image;
  String url;

  ShopBanner({required this.id,required this.image,required this.url});

  factory ShopBanner.fromJson(Map<String, dynamic> json) {
    return ShopBanner(id: json['id'], image: json['image'], url: json['url']);
  }

  static List<ShopBanner> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => ShopBanner.fromJson(json as Map<String, dynamic>)).toList();
  }
}