import 'package:dio/dio.dart';
import 'package:voider/core/storage.dart';
import 'package:voider/repositories/models/lessons/answer.dart';
import 'package:voider/repositories/models/lessons/exercise.dart';
import 'package:voider/repositories/models/lessons/lesson.dart';

class Lesson {
  const Lesson({required this.dio, required this.api, required this.storage});
  final Dio dio;
  final Storage storage;
  final String api;

  Future<LessonModel> startLesson(int lessonId) async {
    final token = await storage.getToken();
    try {
      final response = await dio.put(
        '$api/home/lesson/begin',
        data: {"lesson_id": lessonId},
        options: Options(headers: {'Authorization': ' Bearer $token'}),
      );

      final data = response.data;

      final exercises = data['exercises'] as List<dynamic>;

      final exercisesList = exercises.map((e) {
        final m = e as Map<String, dynamic>;
        final answers = (m['answers'] as List<dynamic>).map((a) {
          final am = a as Map<String, dynamic>;
          return AnswerModel(id: am['id'], description: am['answer']);
        }).toList();

        return ExerciseModel(
          id: m['id'],
          exerciseType: m['exercise_type'] ?? '',
          expPoints: m['exp_points'] ?? 10,
          description: m['description'] ?? 'some description',
          answers: answers,
          correctAnswerId: m['correct_answer'],
        );
      }).toList();

      final lessonData = LessonModel(
        lessonId: data['id'],
        exerciseAmount: data['exercises_amount'],
        exercises: exercisesList,
      );

      return lessonData;
    } catch (e) {
      throw Exception(e);
    }
  }
}
