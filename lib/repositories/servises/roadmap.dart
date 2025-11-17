import 'package:dio/dio.dart';
import 'package:voider/core/storage.dart';
import 'package:voider/repositories/models/roadmap/module.dart';

import '../models/user.dart';
import '../models/roadmap/roadmap.dart';
import '../models/roadmap/course.dart';
import '../models/roadmap/lesson.dart';

class Roadmap {
  const Roadmap({required this.dio, required this.api, required this.storage});
  final Dio dio;
  final Storage storage;
  final String api;

  Future<RoadmapModel> getUserRoadmap() async {
    final token = await storage.getToken();
    try {
      final response = await dio.get(
        '$api/home/roadmap',
        options: Options(headers: {'Authorization': ' Bearer $token'}),
      );

      final data = response.data;

      final user = data['userinfo'] ?? '';
      final currentCourse = data['current_course'] ?? '';
      final currentModule = currentCourse['current_module'] ?? '';
      final lessons = currentModule['lessons'] as List<dynamic>;

      final lessonsList = lessons.map((e) {
        final m = e as Map<String, dynamic>;
        return LessonModel(
          id: m['id'] ?? '',
          orderIndex: m['order_index'] ?? '',
          repetitionRequired: m['repetition_required'] ?? '',
          repetitionDone: m['repetition_done'] ?? '',
          isComplete: m['is_complete'] ?? false,
          isAvailavle: m['is_available'] ?? false,
        );
      }).toList();

      final roadmapData = RoadmapModel(
        userInfo: UserModel(
          id: user['id'] ?? '',
          username: user['username'] ?? '',
          email: '',
          createdAt: user['created_at'] ?? '',
          expPoints: user['exp_points'] ?? '',
          daysStreak: user['days_streak'] ?? '',
          avatarUrl: user['avatar_url'] ?? '',
        ),
        course: CourseModel(
          id: currentCourse['id'] ?? '',
          title: '',
          progressPersentage:
              (currentCourse['progress_percentage']).toDouble() ?? '',
          currentModule: ModuleModel(
            id: currentModule['id'] ?? '',
            title: currentModule['title'] ?? '',
            orderIndex: currentModule['order_index'] ?? '',
            lesson: lessonsList,
          ),
        ),
      );

      return roadmapData;
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<void> endLesson(int lessonId, int exp) async {
    final token = await storage.getToken();
    try {
      await dio.put(
        '$api/home/lesson/done',
        data: {'lesson_id': lessonId, 'exp_earned': exp},
        options: Options(headers: {'Authorization': ' Bearer $token'}),
      );
    } catch (e) {
      throw Exception(e);
    }
  }
}
