import 'package:dio/dio.dart';

import '../core/api_client.dart';

class AuthService {

static Future register(String id,String name, String email, String password) async {
  try {
    final res = await ApiClient.dio.post(
      "/register",
      data: {
        "id": id,
        "name": name,
        "email": email,
        "password": password,
      },
    );

    return res.data;
  } on DioException catch (e) {
    if (e.response != null) {
      // Server responded with error
      throw Exception(e.response?.data["message"] ?? "Server error");
    } else {
      // Network error / timeout
      throw Exception("Network error: ${e.message}");
    }
  } catch (e) {
    throw Exception("Unexpected error: $e");
  }
}

  static Future login(String id, String password) async {

    final res = await ApiClient.dio.post(
      "/login",
      data: {
        "id": id,
        "password": password
      },
    );

    return res.data;
  }
}