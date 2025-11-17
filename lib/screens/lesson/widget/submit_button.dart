import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:voider/core/shared_widgets/volume_button.dart';
import 'package:voider/screens/lesson/bloc/lesson_bloc.dart';

class SubmitButton extends StatelessWidget {
  const SubmitButton({
    super.key,
    required this.exerciseIndex,
    required this.exerciseAmount,
    required this.correctId,
    required this.selectedId,
    required this.exp,
  });

  final int exerciseIndex;
  final int exerciseAmount;
  final int correctId;
  final int? selectedId;
  final int exp;

  @override
  Widget build(BuildContext context) {
    final lessonBloc = GetIt.I<LessonBloc>();

    return VolumeButton(
      color: Colors.green,
      disableColor: Colors.grey,
      active: selectedId != null,
      child: SizedBox(
        width: double.infinity,
        child: TextButton(
          style: ButtonStyle(
            foregroundColor: WidgetStatePropertyAll(
              selectedId == null ? Colors.grey : Colors.white,
            ),
          ),
          onPressed: () {
            selectedId == null
                ? ()
                : lessonBloc.add(
                    CheckAnswer(
                      currentExerciseIndex: exerciseIndex,
                      exerciseAmount: exerciseAmount,
                      answerId: selectedId ?? -1,
                      correctId: correctId,
                      exp: exp,
                    ),
                  );
          },
          child: Text('Submit'),
        ),
      ),
    );
  }
}
