import 'package:auth/models/auth_model.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static Dio dio = Dio();
  static Future<AuthModel> login({
    required String email,
    required String pass,
  }) async {
    Response response = await dio.post(
      "https://e-shoppingapi.runasp.net/api/auth/login",
      data: {"email": email, "password": pass},
    );
    final model = AuthModel.fromJson(response.data);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString("token", model.data!["token"]);
    return model;
  }

  static Future<AuthModel> signUp({
    required String email,
    required String pass,
    required String username,
    required String phone,
  }) async {
    Response response = await dio.post(
      "https://e-shoppingapi.runasp.net/api/auth/register",
      data: {
        "email": email,
        "password": pass,
        "phone": phone,
        "name": username,
      },
    );
    return AuthModel.fromJson(response.data);
  }
}
