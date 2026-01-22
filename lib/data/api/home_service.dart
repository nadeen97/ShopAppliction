import 'package:project_task/data/api/api_client.dart';
import 'package:project_task/data/api/api_constants.dart';
import 'package:project_task/prefs/my_shared_prefs.dart';

class HomeService {
  final ApiClient _apiClient = ApiClient();
  
  Future<Map<String, dynamic>> getHomeData() async {
    try {
      final response = await _apiClient.get(ApiConstants.home);
      return response['data'];
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> searchProviders({
    required String query,
    int? sortBy,
  }) async {
    try {
      String endpoint = '${ApiConstants.search}?q=$query';
      
      if (sortBy != null) {
        endpoint += '&sort_by=$sortBy';
      }
      print("endpoint $endpoint");

      final response = await _apiClient.get(endpoint);
      print("search result ${response['data']['data']}");
      return response['data'];
    } catch (e) {
      rethrow;
    }
  }
}
