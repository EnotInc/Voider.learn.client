import 'package:voider/screens/auth/view/login_screen.dart';
import 'package:voider/screens/auth/view/registration_screen.dart';
import 'package:voider/screens/home/view/main_screen.dart';

import '../screens/lesson/lesson.dart';

final routes = {
  '/main': (context) => const MainScreen(),
  '/lesson': (context) => const LessonScreen(),
  '/registration': (context) => const RegistrationScreen(),
  '/login': (context) => const LoginScreen(),
};
