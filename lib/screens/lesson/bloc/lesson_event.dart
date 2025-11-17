part of 'lesson_bloc.dart';

class LessonEvent {}

class LoadAllLessons extends LessonEvent {}

class LoadAllLessonsError extends LessonEvent {}

class LoadNextExercise extends LessonEvent {
  LoadNextExercise({
    required this.currentExerciseIndex,
    required this.exerciseAmount,
  });
  final int currentExerciseIndex;
  final int exerciseAmount;
}

class CheckAnswer extends LessonEvent {
  CheckAnswer({
    required this.currentExerciseIndex,
    required this.exerciseAmount,
    required this.answerId,
    required this.correctId,
    required this.exp,
  });
  final int currentExerciseIndex;
  final int exerciseAmount;
  final int answerId;
  final int correctId;
  final int exp;
}

class LessonComplete extends LessonEvent {
  LessonComplete({required this.lessonId, required this.exp});
  final int lessonId;
  final int exp;
}
