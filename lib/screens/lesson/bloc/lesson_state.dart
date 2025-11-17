part of 'lesson_bloc.dart';

class LessonState {}

class InitialLessonState extends LessonState {}

class LoadLessonState extends LessonState {}

class ExerciseState extends LessonState {
  ExerciseState({
    required this.currentExerciseIndex,
    required this.exerciseAmount,
  });
  final int currentExerciseIndex;
  final int exerciseAmount;
}

class LessonLoadSuccessful extends LessonState {
  int initialIndex = 0;
}

class AllExercisesEnded extends LessonState {
  AllExercisesEnded({required this.expPoints});
  int expPoints;
}

class EndLessonState extends LessonState {}

class ExerciseCompleteState extends LessonState {
  ExerciseCompleteState({
    required this.currentExerciseIndex,
    required this.exerciseAmount,
  });
  final int currentExerciseIndex;
  final int exerciseAmount;
}

class AnswerIsWrong extends LessonState {
  AnswerIsWrong({
    required this.currentExerciseIndex,
    required this.exerciseAmount,
  });
  final int currentExerciseIndex;
  final int exerciseAmount;
}

class LoadLessonError extends LessonState {}

class LoadExerciseError extends LessonState {}
