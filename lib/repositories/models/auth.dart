import 'package:voider/repositories/models/user.dart';

class AuthModel {
  const AuthModel({
    required this.message,
    required this.token,
    required this.user,
  });

  final String message;
  final String token;
  final UserModel? user;
}
