import 'package:flutter/material.dart';
import 'package:voider/repositories/models/lessons/answer.dart';
import 'package:voider/screens/lesson/widget/answer_button.dart';
import 'package:voider/screens/lesson/widget/submit_button.dart';

class ButtonsList extends StatefulWidget {
  const ButtonsList({
    super.key,
    required this.answerAmount,
    required this.answersList,

    required this.correctId,
    required this.exerciseAmount,
    required this.exerciseIndex,
    required this.exp,
  });

  final int answerAmount;
  final List<AnswerModel> answersList;

  final int exerciseIndex;
  final int exerciseAmount;
  final int correctId;
  final int exp;

  @override
  State<ButtonsList> createState() => _ButtonsListState();
}

class _ButtonsListState extends State<ButtonsList> {
  int? selectedId;

  @override
  void didUpdateWidget(covariant ButtonsList oldWidget) {
    super.didUpdateWidget(oldWidget);
    selectedId = null;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 192,
      children: [
        Center(
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: List.generate(
              widget.answerAmount,
              (index) => AnswerButton(
                answer: widget.answersList[index].description,
                index: index,
                answerId: widget.answersList[index].id,
                onChanged: (value) => setState(() {
                  if (selectedId != null && selectedId == value) {
                    selectedId = null;
                  } else {
                    selectedId = value;
                  }
                }),
                value: widget.answersList[index].id,
                groupValue: selectedId,
              ),
            ),
          ),
        ),
        SubmitButton(
          exerciseIndex: widget.exerciseIndex,
          exerciseAmount: widget.exerciseAmount,
          correctId: widget.correctId,
          selectedId: selectedId,
          exp: widget.exp,
        ),
      ],
    );
  }
}
