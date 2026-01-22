import 'package:bloc/bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:meta/meta.dart';
import 'package:project_task/data/api/home_service.dart';
import 'package:project_task/data/models/shop/shop_store.dart';
import 'package:project_task/prefs/my_shared_prefs.dart';
import 'package:project_task/utils/app_strings.dart';

import '../../data/models/shop/shop_data.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeService _homeService=HomeService();
  late ShopData shopData;
  late List<ShopStore>searchResults;
  LatLng?address;
  String?addressTitle;
  MySharedPrefs _prefs=MySharedPrefs();
  HomeBloc() : super(HomeInitial()) {
    on<HomeScreenOpend>(_onHomeScreenOpened);
    on<SearchProviders>(_onSearchProviders);
    add(HomeScreenOpend());
  }
  
  _onHomeScreenOpened(HomeEvent event,Emitter<HomeState>emit) async {
    final lat = await _prefs.getDoubleVal(AppStrings.sharedLocationLat);
    final lng = await _prefs.getDoubleVal(AppStrings.sharedLocationLang);
    if (lat != null && lng != null) {
      address = LatLng(lat, lng);
      await _getAddressFromLatLng(lat, lng);
    }
    print("address $address");
    print("addressTitle $addressTitle");
    emit(HomeLoading());
    try {
   shopData=ShopData.fromJson( await  _homeService.getHomeData());
   print("shopData${shopData}");
      emit(HomeLoaded());
    }
    catch(e){
      print("eeee${e.toString()}");
      emit(HomeError(e.toString()));
    }
  }

  Future<void> _getAddressFromLatLng(double lat, double lng) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(lat, lng);
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        addressTitle = "${place.locality ?? ''}, ${place.country ?? ''}".trim();
        if (addressTitle!.startsWith(',')) {
          addressTitle = addressTitle!.substring(1).trim();
        }
        if (addressTitle!.endsWith(',')) {
          addressTitle = addressTitle!.substring(0, addressTitle!.length - 1).trim();
        }
      }
    } catch (e) {
      print("Error getting address: $e");
      addressTitle = "${lat.toStringAsFixed(4)}, ${lng.toStringAsFixed(4)}";
    }
  }

  _onSearchProviders(SearchProviders event, Emitter<HomeState> emit) async {
    emit(SearchLoading());
    try {
      final response = await _homeService.searchProviders(
        query: event.query,
        sortBy: event.sortBy,
      );
      searchResults = ShopStore.fromJsonList(response['data']);
      print("searchResults: $searchResults");
      emit(SearchLoaded());
    } catch (e) {
      print("Search error: ${e.toString()}");
      emit(HomeError(e.toString()));
    }
  }
}
