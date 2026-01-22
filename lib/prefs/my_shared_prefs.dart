import 'dart:async';
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class MySharedPrefs {
  late Future<SharedPreferences> _prefs;

  getStringVal(String _key) async {
    _prefs = SharedPreferences.getInstance();
    final SharedPreferences prefs = await _prefs;
    String stringValue = prefs.getString(_key) ?? '';

    return stringValue;
  }

  containKey(String key) async {
    _prefs = SharedPreferences.getInstance();

    final SharedPreferences prefs = await _prefs;
    bool haskey = prefs.containsKey(key) ? true : false;

    return haskey;
  }

  setStringVal(String _key, String _val) async {
    _prefs = SharedPreferences.getInstance();
    final SharedPreferences prefs = await _prefs;
    prefs.setString(_key, _val);
  }

  getIntVal(String _key) async {
    _prefs = SharedPreferences.getInstance();
    final SharedPreferences prefs = await _prefs;
    int? intValue = (prefs.get(_key) ?? 0) as int?;

    return intValue;
  }

  setIntVal(String _key, int _val) async {
    _prefs = SharedPreferences.getInstance();
    final SharedPreferences prefs = await _prefs;
    prefs.setInt(_key, _val);
    print(prefs.get(_key));
  }

  setMainCategoryList(String _key, String val) async {
    _prefs = SharedPreferences.getInstance();
    final SharedPreferences prefs = await _prefs;
    prefs.setString(_key, val);
  }

  getMainCategoryList(String _key) async {
    _prefs = SharedPreferences.getInstance();
    final SharedPreferences prefs = await _prefs;
    // dynamic stringValue = prefs.getString(_key) ?? '';
    return json.decode(prefs.getString(_key).toString());
  }

  getBoolVal(String _key) async {
    _prefs = SharedPreferences.getInstance();
    final SharedPreferences prefs = await _prefs;
    bool? intValue = (prefs.get(_key) ?? false) as bool?;

    return intValue;
  }

  getSettingBoolVal(String _key) async {
    _prefs = SharedPreferences.getInstance();
    final SharedPreferences prefs = await _prefs;
    bool? intValue = (prefs.get(_key) ?? true) as bool?;

    return intValue;
  }

  setBoolVal(String _key, bool _val) async {
    _prefs = SharedPreferences.getInstance();
    final SharedPreferences prefs = await _prefs;
    prefs.setBool(_key, _val);
    print(prefs.get(_key));
  }

  getDoubleVal(String _key) async {
    _prefs = SharedPreferences.getInstance();
    final SharedPreferences prefs = await _prefs;
    double? doubleValue = prefs.getDouble(_key);
    return doubleValue;
  }

  setDoubleVal(String _key, double _val) async {
    _prefs = SharedPreferences.getInstance();
    final SharedPreferences prefs = await _prefs;
    prefs.setDouble(_key, _val);
  }

  deleteKey(String key) async {
    _prefs = SharedPreferences.getInstance();
    final SharedPreferences prefs = await _prefs;
    prefs.remove(key);
  }
}
