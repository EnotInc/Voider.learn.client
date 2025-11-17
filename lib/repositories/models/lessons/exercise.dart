import 'package:voider/repositories/models/lessons/answer.dart';

class ExerciseModel {
  const ExerciseModel({
    required this.id,
    required this.exerciseType,
    required this.expPoints,
    required this.description,
    required this.answers,
    required this.correctAnswerId,
  });

  final int id;
  final String exerciseType;
  final int expPoints;
  final String description;
  final List<AnswerModel> answers;
  final int correctAnswerId;
}
