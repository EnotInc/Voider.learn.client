import 'package:dio/dio.dart';
import 'package:voider/core/storage.dart';
import 'package:voider/repositories/models/auth.dart';
import 'package:voider/repositories/models/user.dart';

class Auth {
  const Auth({required this.dio, required this.api, required this.storage});
  final Dio dio;
  final Storage storage;
  final String api;

  Future<AuthModel> login(String email, String password) async {
    try {
      final response = await dio.post(
        '$api/auth/login',
        data: {"email": email, "password": password},
      );

      final data = response.data as Map<String, dynamic>;

      final loginData = AuthModel(
        message: data['message'] ?? 'error',
        token: data['token'] ?? '',
        user: UserModel(
          id: data['user']['id'] ?? '',
          username: data['user']['username'] ?? '',
          email: data['user']['email'] ?? '',
          createdAt: '',
          expPoints: null,
          daysStreak: null,
          avatarUrl: '',
        ),
      );

      await storage.saveToken(loginData.token);

      return loginData;
    } catch (e) {
      return throw Exception(e);
    }
  }

  Future<AuthModel> registration(
    String username,
    String email,
    String password,
    String? fcmToken,
  ) async {
    try {
      final response = await dio.post(
        '$api/auth/register',
        data: {
          "username": username,
          "email": email,
          "password": password,
          'fcmToken': fcmToken,
        },
      );
      final data = response.data as Map<String, dynamic>;

      final AuthModel regData = AuthModel(
        message: data['message'] ?? 'error',
        token: data['token'] ?? '',
        user: UserModel(
          id: data['user']['id'] ?? '',
          username: data['user']['username'] ?? '',
          email: data['user']['email'] ?? '',
          createdAt: '',
          expPoints: null,
          daysStreak: null,
          avatarUrl: '',
        ),
      );

      await storage.saveToken(regData.token);

      return regData;
    } catch (e) {
      return throw Exception(e);
    }
  }

  Future<String> updateDevice(String fcmToken) async {
    final token = await storage.getToken();
    try {
      final response = await dio.put(
        '$api/users/device',
        data: {'fcmToken': fcmToken},
        options: Options(headers: {'Authorization': ' Bearer $token'}),
      );
      return response.data.toString();
    } catch (e) {
      throw Exception(e);
    }
  }
}
