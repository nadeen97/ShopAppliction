class ShopCategory {
  num id;
  String name;
  String icon;
  var parentId;

  ShopCategory({required this.id,required this.name,required this.icon, this.parentId});

  factory ShopCategory.fromJson(Map<String, dynamic> json) {
    return ShopCategory(
      id: json['id'],
      name: json['name'],
      icon: json['icon'],
      parentId: json['parent_id'],
    );
  }

  static List<ShopCategory> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => ShopCategory.fromJson(json as Map<String, dynamic>)).toList();
  }
}
