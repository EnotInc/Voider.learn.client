import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class Storage {
  final FlutterSecureStorage storage = const FlutterSecureStorage();

  static const _token = 'token';

  Future<void> saveToken(String token) async {
    return await storage.write(key: _token, value: token);
  }

  Future<String?> getToken() async {
    return await storage.read(key: _token);
  }

  Future<void> delToken() async {
    await storage.delete(key: _token);
  }

  Future<bool> isLoggedIn() async {
    final checkToken = await getToken();
    return checkToken != null && checkToken.isNotEmpty;
  }
}
