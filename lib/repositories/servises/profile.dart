import 'package:dio/dio.dart';
import 'package:voider/core/storage.dart';
import 'package:voider/repositories/models/user.dart';

class Profile {
  const Profile({required this.dio, required this.storage, required this.api});
  final Dio dio;
  final Storage storage;
  final String api;

  Future<UserModel> getUserInfo() async {
    final token = await storage.getToken();
    try {
      final response = await dio.get(
        '$api/profile',
        options: Options(headers: {'Authorization': ' Bearer $token'}),
      );

      final data = response.data['user'];
      final userData = UserModel(
        id: data['id'],
        username: data['username'],
        email: data['email'],
        createdAt: data['created_at'],
        expPoints: data['exp_points'],
        daysStreak: data['days_streak'],
        avatarUrl: data['avatar_url'],
      );

      return userData;
    } catch (e) {
      throw Exception(e);
    }
  }
}
