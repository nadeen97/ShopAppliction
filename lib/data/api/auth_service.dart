import 'package:project_task/prefs/my_shared_prefs.dart';
import 'package:project_task/prefs/prefs_constant.dart';

import '../models/auth/new_user.dart';
import 'api_client.dart';
import 'api_constants.dart';

class AuthService {
  final ApiClient _apiClient = ApiClient();
  final MySharedPrefs _prefs = MySharedPrefs();

  Future<Map<String, dynamic>> login(String phoneNumber, String fcmToken) async {
    try {
      final response = await _apiClient.post(
        ApiConstants.login,
        body: {
          'phone': phoneNumber,
          'fcm_token': fcmToken,
        },
      );

      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> verifyOtp({required String phoneNumber,required int otp}) async {
    try {
      final response = await _apiClient.post(
        ApiConstants.verifyOtp,
        body: {
          'phone': phoneNumber,
          'code': otp,
        },
      );

      // print("response ${response.toString()}");
    //   final String _token=response['data']['token'];
    // print("token$_token");
    //   if (_token != null) {
    //     await _prefs.setStringVal(PrefsConstant.userToken, _token);
    //   }

      return response['data'];
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> signup({
required NewUser newUser
  }) async {
    try {
      final response = await _apiClient.post(
        ApiConstants.signup,
        body:newUser.toJson(),
      );

      // if (response['token'] != null) {
      //   await _prefs.setStringVal(PrefsConstant.userToken, response['token']);
      // }

      return response;
    } catch (e) {
      rethrow;
    }
  }


  Future<List<dynamic>> getCities() async {
    try {
      final response = await _apiClient.get(
        ApiConstants.cities,
      );

      // print("response ${response.toString()}");
      //   final String _token=response['data']['token'];
      // print("token$_token");
      //   if (_token != null) {
      //     await _prefs.setStringVal(PrefsConstant.userToken, _token);
      //   }

      return response['data'];
    } catch (e) {
      rethrow;
    }
  }


}
