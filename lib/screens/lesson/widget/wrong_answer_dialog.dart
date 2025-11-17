import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:voider/screens/lesson/bloc/lesson_bloc.dart';

class WrongAnswerDialog extends StatelessWidget {
  const WrongAnswerDialog({
    super.key,
    required this.currentIndex,
    required this.amount,
  });
  final int currentIndex;
  final int amount;

  @override
  Widget build(BuildContext context) {
    final lessonBloc = GetIt.I<LessonBloc>();
    return AlertDialog(
      title: Text('Na ah'),
      content: Text('Answer is wrong'),
      actions: [
        TextButton(
          onPressed: () {
            lessonBloc.add(
              LoadNextExercise(
                currentExerciseIndex: currentIndex,
                exerciseAmount: amount,
              ),
            );
            Navigator.of(context).pop();
          },
          child: Text('OK'),
        ),
      ],
    );
  }
}
