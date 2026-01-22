import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:project_task/prefs/my_shared_prefs.dart';
import 'package:project_task/prefs/prefs_constant.dart';

import 'api_constants.dart';

class ApiClient {
  final http.Client _client = http.Client();
  final MySharedPrefs _prefs = MySharedPrefs();

  Future<Map<String, String>> _getHeaders() async {
    Map<String, String> headers = {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      ///TODO get language
      'Accept-Language':'ar'
    };


    return headers;
  }

  Future<dynamic> get(String endpoint) async {
    try {
      final headers = await _getHeaders();
      final url = Uri.parse('${ApiConstants.baseUrl}$endpoint');

      final response = await _client.get(url, headers: headers).timeout(
        Duration(milliseconds: ApiConstants.connectionTimeout),
      );

      return _handleResponse(response);
    } on SocketException {
      throw Exception('No internet connection');
    } on HttpException {
      throw Exception('HTTP error occurred');
    } on FormatException {
      throw Exception('Bad response format');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  Future<dynamic> post(
    String endpoint, {
    Map<String, dynamic>? body,
    bool requiresAuth = false,
  }) async {
    try {
      final headers = await _getHeaders();
      final url = Uri.parse('${ApiConstants.baseUrl}$endpoint');

      final response = await _client
          .post(
            url,
            headers: headers,
            body: body != null ? jsonEncode(body) : null,
          )
          .timeout(
            Duration(milliseconds: ApiConstants.connectionTimeout),
          );
      return _handleResponse(response);
    } on SocketException {
      throw Exception('No internet connection');
    } on HttpException {
      throw Exception('HTTP error occurred');
    } on FormatException {
      throw Exception('Bad response format');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  dynamic _handleResponse(http.Response response) {
    print("response ${response.body}");
    switch (response.statusCode) {
      case 200:
      case 201:
        if (response.body.isEmpty) {
          return {'success': true};
        }
        return jsonDecode(response.body);
      case 400:
        throw Exception('Bad request: ${response.body}');
      case 401:
        throw Exception('Unauthorized');
      case 403:
        throw Exception('Forbidden');
      case 404:
        throw Exception('Not found');
      case 500:
        throw Exception('Server error');
      default:
        throw Exception('Error occurred: ${response.statusCode}');
    }
  }

  void dispose() {
    _client.close();
  }
}
