import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper {
  final SharedPreferences _sharedPreferences;
  CacheHelper({required this._sharedPreferences});

  Future<bool> setData({required String key, required dynamic value}) async {
    if (value is String) return await _sharedPreferences.setString(key, value);
    if (value is int) return await _sharedPreferences.setInt(key, value);
    if (value is bool) return await _sharedPreferences.setBool(key, value);
    if (value is double) return await _sharedPreferences.setDouble(key, value);
    return false;
  }

  // read data
  dynamic getData({required String key}) {
    return _sharedPreferences.get(key);
  }

  // remove data dependency key
  Future<bool> removeData({required String key}) async {
    return await _sharedPreferences.remove(key);
  }

  // Remove All Data from cach
  Future<bool> clearAllData() async {
    return await _sharedPreferences.clear();
  }

  // Are the key exist ?
  bool containsKey({required String key}) {
    return _sharedPreferences.containsKey(key);
  }
}
