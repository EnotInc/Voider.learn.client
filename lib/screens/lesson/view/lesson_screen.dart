import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:voider/core/shared_widgets/retry.dart';
import 'package:voider/repositories/models/lessons/answer.dart';
import 'package:voider/repositories/models/lessons/lesson.dart';
import 'package:voider/screens/home/bloc/roadmap/roadmap_bloc.dart';
import 'package:voider/screens/lesson/bloc/lesson_bloc.dart';
import 'package:voider/screens/lesson/view/lesson_end.dart';
import 'package:voider/screens/lesson/widget/buttons_list.dart';
import 'package:voider/screens/lesson/widget/question_box.dart';
import 'package:voider/screens/lesson/widget/wrong_answer_dialog.dart';

class LessonScreen extends StatefulWidget {
  const LessonScreen({super.key});

  @override
  State<LessonScreen> createState() => _LessonScreen();
}

class _LessonScreen extends State<LessonScreen> {
  final lessonBloc = GetIt.I<LessonBloc>();
  final roadmapBloc = GetIt.I<RoadmapBloc>();
  int? indexPressed;
  LessonModel? lessonData;

  @override
  void initState() {
    super.initState();
    lessonBloc.add(LoadAllLessons());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args == null || args is! LessonModel) {
      lessonBloc.add(LoadAllLessonsError());
    }
    lessonData = args as LessonModel;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        roadmapBloc.add(QuitLesson());
      },
      child: Scaffold(
        body: BlocListener<LessonBloc, LessonState>(
          bloc: lessonBloc,
          listener: (context, state) {
            if (state is LessonLoadSuccessful) {
              final exerciseAmount = lessonData!.exerciseAmount;
              lessonBloc.add(
                LoadNextExercise(
                  currentExerciseIndex: state.initialIndex,
                  exerciseAmount: exerciseAmount,
                ),
              );
            }
            if (state is EndLessonState) {
              Navigator.of(context).pop();
            }
            if (state is ExerciseCompleteState) {
              final exerciseAmount = lessonData!.exerciseAmount;
              lessonBloc.add(
                LoadNextExercise(
                  currentExerciseIndex: state.currentExerciseIndex,
                  exerciseAmount: exerciseAmount,
                ),
              );
            }
            if (state is AnswerIsWrong) {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return WrongAnswerDialog(
                    currentIndex: state.currentExerciseIndex,
                    amount: state.exerciseAmount,
                  );
                },
              );
            }
          },
          child: BlocBuilder<LessonBloc, LessonState>(
            bloc: lessonBloc,
            builder: (context, state) {
              if (state is AllExercisesEnded) {
                return LessonEndScreen(
                  lessonId: lessonData!.lessonId,
                  exp: state.expPoints,
                );
              }
              if (state is ExerciseState) {
                final exerciseIndex = state.currentExerciseIndex;
                final String question =
                    lessonData!.exercises[exerciseIndex].description;
                final answerAmount =
                    lessonData!.exercises[exerciseIndex].answers.length;
                final List<AnswerModel> answersList =
                    lessonData!.exercises[exerciseIndex].answers;
                final exerciseAmount = state.exerciseAmount;
                answersList.shuffle();

                return SafeArea(
                  child: Padding(
                    padding: EdgeInsetsGeometry.only(
                      left: 32,
                      right: 32,
                      top: 128,
                      bottom: 64,
                    ),
                    child: Column(
                      children: [
                        QuestionBox(question: question),

                        Spacer(),
                        SizedBox(
                          height: 1,
                          width: double.infinity,
                          child: Container(color: Colors.blueGrey),
                        ),
                        Spacer(),

                        ButtonsList(
                          answerAmount: answerAmount,
                          answersList: answersList,
                          exerciseAmount: exerciseAmount,
                          exerciseIndex: exerciseIndex,
                          correctId: lessonData!
                              .exercises[exerciseIndex]
                              .correctAnswerId,
                          exp: lessonData!.exercises[exerciseIndex].expPoints,
                        ),
                      ],
                    ),
                  ),
                );
              }
              if (state is LoadExerciseError || state is LoadLessonError) {
                return Retry(
                  callback: () => roadmapBloc.add(QuitLesson()),
                  text: 'Quit',
                );
              }
              return const Center(child: CircularProgressIndicator());
            },
          ),
        ),
      ),
    );
  }
}
