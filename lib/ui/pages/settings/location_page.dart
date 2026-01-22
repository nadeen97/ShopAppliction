import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:project_task/prefs/my_shared_prefs.dart';
import 'package:project_task/ui/pages/home/home_page.dart';
import 'package:project_task/utils/app_strings.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocationPage extends StatefulWidget {
  const LocationPage({super.key});

  @override
  State<LocationPage> createState() => _LocationPageState();
}

class _LocationPageState extends State<LocationPage> {
  late GoogleMapController mapController;

  LatLng selectedLocation = const LatLng(21.4225, 39.8262);
  String address = '';
  MySharedPrefs _prefs=MySharedPrefs();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Stack(
          children: [
            GoogleMap(
              initialCameraPosition: CameraPosition(
                target: selectedLocation,
                zoom: 12,
              ),
              onMapCreated: (controller) {
                mapController = controller;
              },
              onCameraMove: (position) {
                selectedLocation = position.target;
              },
              onCameraIdle: () async {
                await _getAddress();
              },
              myLocationEnabled: true,
              myLocationButtonEnabled: false,
            ),

            Center(
              child: Icon(Icons.location_pin, size: 50, color: Colors.black),
            ),

            Positioned(
              bottom: 20,
              left: 16,
              right: 16,
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.location_on_outlined),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            address.isEmpty ? 'جاري تحديد الموقع...' : address,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: () {
                        // Navigator.pop(context);
                        _prefs.setDoubleVal(AppStrings.sharedLocationLat, selectedLocation.latitude );
                        _prefs.setDoubleVal(AppStrings.sharedLocationLang, selectedLocation.longitude );
                        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>HomePage()), (route) => false);
                      },
                      child: const Text(
                        'تأكيد الموقع',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _getAddress() async {
    final placemarks = await placemarkFromCoordinates(
      selectedLocation.latitude,
      selectedLocation.longitude,
    );

    final place = placemarks.first;

    setState(() {
      address =
          '${place.country}, ${place.administrativeArea}, ${place.locality}';
    });
  }
}
