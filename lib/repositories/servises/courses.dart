import 'package:dio/dio.dart';
import 'package:voider/core/storage.dart';
import 'package:voider/repositories/models/courses_list.dart';

class Courses {
  const Courses({required this.dio, required this.storage, required this.api});
  final Dio dio;
  final Storage storage;
  final String api;

  Future<Courseslist> getUserCourses() async {
    final token = await storage.getToken();
    try {
      final response = await dio.get(
        '$api/home/courses',
        options: Options(headers: {'Authorization': ' Bearer $token'}),
      );

      final data = response.data;

      final allCurses = data['courses_available'] as List<dynamic>;
      final userCourses = data['user_courses'] as List<dynamic>;

      final allCoursesList = allCurses.map((e) {
        final m = e as Map<String, dynamic>;
        return AllCourses(id: m['id'], title: m['title']);
      }).toList();

      final userCoursesList = userCourses.map((e) {
        final m = e as Map<String, dynamic>;
        return UserCourses(
          id: m['id'],
          courseId: m['course_id'],
          startedAt: m['started_at'] ?? '',
          progress: m['course_progress'] ?? 0,
          currentModule: m['current_module'],
        );
      }).toList();

      final coursesList = Courseslist(
        allCourses: allCoursesList,
        userCourses: userCoursesList,
      );

      return coursesList;
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<String> startCourse(int courseId) async {
    final token = await storage.getToken();
    try {
      final response = await dio.post(
        '$api/home/courses',
        data: {"course_id": courseId},
        options: Options(headers: {'Authorization': ' Bearer $token'}),
      );
      return response.data['message'];
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<String> deleteCourse(int courseId) async {
    final token = await storage.getToken();
    try {
      final response = await dio.delete(
        '$api/home/courses',
        data: {"course_id": courseId},
        options: Options(headers: {'Authorization': ' Bearer $token'}),
      );
      return response.data['message'];
    } catch (e) {
      throw Exception(e);
    }
  }
}
