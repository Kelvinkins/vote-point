import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../core/token_storage.dart';

class AuthProvider extends ChangeNotifier {

  bool _isLoggedIn = false;

  bool get isLoggedIn => _isLoggedIn;

  Future login(String id, String password) async {

    final res = await AuthService.login(id, password);

    final token = res["token"];

    await TokenStorage.saveToken(token);

    _isLoggedIn = true;

    notifyListeners();
  }

  Future logout() async {

    await TokenStorage.deleteToken();

    _isLoggedIn = false;

    notifyListeners();
  }

  Future checkLogin() async {

    final token = await TokenStorage.getToken();

    _isLoggedIn = token != null;

    notifyListeners();
  }
}