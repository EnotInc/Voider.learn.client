import 'package:voider/repositories/models/lessons/exercise.dart';

class LessonModel {
  const LessonModel({
    required this.lessonId,
    required this.exerciseAmount,
    required this.exercises,
  });
  final int lessonId;
  final int exerciseAmount;
  final List<ExerciseModel> exercises;
}
