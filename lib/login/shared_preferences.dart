import 'package:shared_preferences/shared_preferences.dart';

Future<void> saveToken(String mytoken) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('login_token', mytoken);
}

Future<String?> getToken() async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('login_token');
  return token;
}

Future<void> clearToken() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.remove('login_token');
}
