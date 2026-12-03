import 'package:auth/models/auth_model.dart';
import 'package:auth/services/auth_service.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? auth;
  Future<bool> login({required String email, required String pass}) async {
    auth = await AuthService.login(email: email, pass: pass);
    return auth!.status;
  }

  Future<bool> signUp({
    required String email,
    required String pass,
    required String phone,
    required String username,
  }) async {
    auth = await AuthService.signUp(
      email: email,
      pass: pass,
      phone: phone,
      username: username,
    );
    return auth!.status;
  }
}
