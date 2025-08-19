import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String FullName = "fullName";
  static const String Email = "email";
  static const String Password = "password";


  static Future<void> signup(String fullName, String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(FullName, fullName);
    await prefs.setString(Email, email);
    await prefs.setString(Password, password);
  }


  static Future<bool> login(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final savedEmail = prefs.getString(Email);
    final savedPassword = prefs.getString(Password);

    return (email == savedEmail && password == savedPassword);
  }


  static Future<Map<String, String?>> getUserDetails() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      "fullName": prefs.getString(FullName),
      "email": prefs.getString(Email),
    };
  }


  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
