import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:voider/screens/home/bloc/roadmap/roadmap_bloc.dart';

part 'lesson_event.dart';
part 'lesson_state.dart';

class LessonBloc extends Bloc<LessonEvent, LessonState> {
  LessonBloc() : super(InitialLessonState()) {
    final roadmapBloc = GetIt.I<RoadmapBloc>();
    int foo = 0;

    on<LoadAllLessons>((event, emit) {
      try {
        foo = 0;
        emit(LessonLoadSuccessful());
      } catch (e) {
        emit(LoadLessonError());
      }
    });

    on<LoadNextExercise>((event, emit) {
      try {
        final amount = event.exerciseAmount;
        final next = event.currentExerciseIndex;
        emit(ExerciseState(currentExerciseIndex: next, exerciseAmount: amount));
      } catch (e) {
        emit(LoadExerciseError());
      }
    });

    on<CheckAnswer>((event, emit) {
      try {
        final amount = event.exerciseAmount;
        final next = event.currentExerciseIndex + 1;
        final int answerId = event.answerId;
        final int correctId = event.correctId;

        if (amount != next) {
          if (answerId == correctId) {
            foo += event.exp;
            emit(
              ExerciseState(currentExerciseIndex: next, exerciseAmount: amount),
            );
          } else {
            emit(
              AnswerIsWrong(
                currentExerciseIndex: event.currentExerciseIndex,
                exerciseAmount: amount,
              ),
            );
          }
        } else {
          emit(AllExercisesEnded(expPoints: foo));
        }
      } catch (e) {
        emit(LoadExerciseError());
      }
    });

    on<LessonComplete>((event, emit) {
      roadmapBloc.add(EndLesson(lessonId: event.lessonId, exp: event.exp));
    });
  }
}
