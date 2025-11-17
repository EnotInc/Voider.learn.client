import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:voider/repositories/servises/courses.dart';
import 'package:voider/repositories/servises/device.dart';
import 'package:voider/repositories/servises/lesson.dart';
import 'package:voider/repositories/servises/profile.dart';
import 'package:voider/screens/auth/bloc/auth_bloc.dart';
import 'package:voider/screens/home/bloc/courses/courses_bloc.dart';
import 'package:voider/screens/home/bloc/profile/profile_bloc.dart';
import 'package:voider/screens/home/bloc/roadmap/roadmap_bloc.dart';
import 'package:voider/screens/lesson/bloc/lesson_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:voider/firebase_options.dart';

import 'voider.dart';
import 'package:voider/core/storage.dart';
import 'repositories/servises/auth.dart';
import 'repositories/servises/roadmap.dart';

Future main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load();
  final dio = Dio();
  final api = dotenv.env['API'].toString();
  final storage = Storage();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await FirebaseMessaging.instance.requestPermission(provisional: true);

  GetIt.I.registerSingleton(Auth(dio: dio, api: api, storage: storage));
  GetIt.I.registerSingleton(Roadmap(dio: dio, api: api, storage: storage));
  GetIt.I.registerSingleton(Courses(dio: dio, storage: storage, api: api));
  GetIt.I.registerSingleton(Profile(dio: dio, storage: storage, api: api));
  GetIt.I.registerSingleton(Lesson(dio: dio, storage: storage, api: api));

  GetIt.I.registerSingleton(Device());

  GetIt.I.registerSingleton(AuthBloc());
  GetIt.I.registerSingleton(RoadmapBloc());
  GetIt.I.registerSingleton(CoursesBloc());
  GetIt.I.registerSingleton(ProfileBloc());
  GetIt.I.registerSingleton(LessonBloc());

  runApp(const Voider());
}
