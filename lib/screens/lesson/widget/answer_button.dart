import 'package:flutter/material.dart';
import 'package:voider/core/shared_widgets/volume_button.dart';

class AnswerButton<T> extends StatelessWidget {
  final T value;
  final T? groupValue;
  final String answer;
  final int index;
  final int answerId;
  final ValueChanged<T> onChanged;

  const AnswerButton({
    super.key,
    required this.answer,
    required this.index,
    required this.answerId,
    required this.onChanged,
    required this.value,
    required this.groupValue,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSelected = (value == groupValue);
    return VolumeButton(
      color: isSelected ? Colors.green : Colors.blueGrey,
      child: TextButton(
        onPressed: () {
          onChanged(value);
        },
        child: Text(answer),
      ),
    );
  }
}
