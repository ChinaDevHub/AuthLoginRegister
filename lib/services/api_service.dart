import 'package:company/services/app_token.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://flutter-task.burncode.org/api/',
      headers: {
        "Accept": "application/json",
        "Authorization":
            "Bearer 6|o5aEM01ZCBJE0jVRW5NtTbLocRL9UfLtKDVy9kDGd245ba01",
      },
    ),
  );

  Future<String?> login(String email, String password) async {
    try {
      final response = await dio.post(
        '/auth/login',
        data: {"email": email, "password": password},
      );
      if (response.statusCode == 200) {
        final token = response.data['token'];
        debugPrint('Token from API: $token');
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(AppToken.authToken, token);
        return token;
      } else {
        return null;
      }
    } catch (e) {
      debugPrint('Login error: $e');
      return null;
    }
    /*
    email : admin@burncode12.org
    password : myaccess
     */
  }

  Future<bool> register(String name, String email, String password) async {
    try {
      final response = await dio.post(
        'auth/register',
        data: {"name": name, "email": email, "password": password},
      );
      debugPrint("register response : ${response.data}");
      debugPrint("register status code : ${response.statusCode}");
      if (response.statusCode == 200 || response.statusCode == 201) {
        // final token = response.data['token'];
        // final prefs = await SharedPreferences.getInstance();
        // await prefs.setString(AppToken.registerToken, token);
        return true;
      }
    } on DioException catch (e) {
      debugPrint('Register error : ${e.response?.data}');
      debugPrint('Status code: ${e.response?.statusCode}');
    }
    return false;
  }

  Future<String> sendMessage(String message) async {
    final response = await dio.post('/chatSend', data: {'message': message});
    debugPrint('response : ${response.data.toString()}');
    return response.data['message'];
  }
}
