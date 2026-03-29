import 'package:dio/dio.dart';
import 'token_storage.dart';

class ApiClient {

  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: "http://192.168.174.197:8080",
      headers: {
        "Content-Type": "application/json",
      },
    ),
  );

  static Future init() async {

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {

          final token = await TokenStorage.getToken();

          if (token != null) {
            options.headers["Authorization"] = "Bearer $token";
          }

          return handler.next(options);
        },
      ),
    );
  }
}