import 'package:project_task/data/models/shop/shop_banner.dart';
import 'package:project_task/data/models/shop/shop_category.dart';
import 'package:project_task/data/models/shop/shop_store.dart';

class ShopData {
  List<ShopBanner>? banners = [];
  List<ShopCategory> ?categories = [];
  List<ShopStore> ?topReated = [];
  List<ShopStore>? latestAdvertisers = [];

  ShopData({
     this.banners,
     this.categories,
     this.topReated,
     this.latestAdvertisers,
  });

  factory ShopData.fromJson(Map<String, dynamic> json) {
    print("banners ${json['banners']}");
    print("categories ${json['categories']}");

    return ShopData(
      banners: ShopBanner.fromJsonList(json['banners']??[]),
      categories: ShopCategory.fromJsonList(json['categories']??[]),
      topReated: ShopStore.fromJsonList(json['top_reated']??[]),
      latestAdvertisers: ShopStore.fromJsonList(json['latest_advertisers']??[]),
    );
  }
}
