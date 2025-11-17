import 'package:firebase_messaging/firebase_messaging.dart';

class Device {
  Future<String> getToken() async {
    final token = await FirebaseMessaging.instance.getToken();
    return token ?? '';
  }
}
