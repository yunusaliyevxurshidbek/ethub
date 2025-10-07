import 'package:shared_preferences/shared_preferences.dart';

class MySharedPreferences {
  static late SharedPreferences _preferences;

  static final MySharedPreferences _instance = MySharedPreferences._internal();

  factory MySharedPreferences() {
    return _instance;
  }

  MySharedPreferences._internal();

  static Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  static Future<void> setString(String key, String value) async {
    await _preferences.setString(key, value);
  }

  static Future<void> setBool(String key, bool value) async {
    await _preferences.setBool(key, value);
  }

  static Future<void> setInt(String key, int value) async {
    await _preferences.setInt(key, value);
  }

  static Future<void> setDouble(String key, double value) async {
    await _preferences.setDouble(key, value);
  }

  static Future<void> setStringList(String key, List<String> value) async {
    await _preferences.setStringList(key, value);
  }

  static String? getString(String key) {
    return _preferences.getString(key);
  }

  static bool? getBool(String key) {
    return _preferences.getBool(key);
  }

  static int? getInt(String key) {
    return _preferences.getInt(key);
  }

  static double? getDouble(String key) {
    return _preferences.getDouble(key);
  }

  static List<String>? getStringList(String key) {
    return _preferences.getStringList(key);
  }

  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  static const String _userPhoneNumberKey = 'userPhoneNumber';
  static const String _userNameKey = 'userName';
  static const String _userIdKey = "user_id";
  static const String _token = "token";
  static const String _refreshToken = "refreshToken";
  static const String _code = "code";
  static const String _gender = "gedner";
  static const String _themeMode = 'theme_mode';

  // phone_number:
  static Future<void> setUserPhoneNumber(String phoneNumber) async {
    await setString(_userPhoneNumberKey, phoneNumber);
  }

  static String? getUserPhoneNumber() {
    return getString(_userPhoneNumberKey);
  }

  // name:
  static Future<void> setUserName(String name) async {
    await setString(_userNameKey, name);
  }

  static String? getUserName() {
    return getString(_userNameKey);
  }

  // user_id
  static Future<void> setUserId(String user_id) async {
    await setString(_userIdKey, user_id);
  }

  static String? getUserId() {
    return getString(_userIdKey);
  }

  // user_token:
  static Future<void> setToken(String token) async {
    await setString(_token, token);
  }

  static String? getToken() {
    return getString(_token);
  }

  // user_refresh_token:
  static Future<void> setRefreshToken(String refreshToken) async {
    await setString(_refreshToken, refreshToken);
  }

  static String? getRefreshToken() {
    return getString(_refreshToken);
  }

  // reset_password_code:
  static Future<void> setCode(String code) async {
    await setString(_code, code);
  }

  static String? getCode() {
    return getString(_code);
  }

  // gender:
  static Future<void> setGender(String gender) async {
    await setString(_gender, gender);
  }

  static String? getGender() {
    return getString(_gender);
  }

  static Future<void> setThemeMode(String themeMode) async {
    await setString(_themeMode, themeMode);
  }

  static String? getThemeMode() {
    return getString(_themeMode);
  }
}
