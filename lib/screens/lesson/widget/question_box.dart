import 'package:flutter/material.dart';
import 'package:voider/core/shared_widgets/border_box.dart';

class QuestionBox extends StatelessWidget {
  const QuestionBox({super.key, required this.question});

  final String question;

  @override
  Widget build(BuildContext context) {
    return BorderBox(
      children: [
        Padding(
          padding: EdgeInsetsGeometry.all(64),
          child: Column(
            children: [
              Text(
                '<( / )>\n',
                style: Theme.of(context).textTheme.displaySmall,
              ),
              Text('"$question"'),
            ],
          ),
        ),
      ],
    );
  }
}
