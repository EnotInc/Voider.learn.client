import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:voider/core/shared_widgets/volume_button.dart';
import 'package:voider/screens/lesson/bloc/lesson_bloc.dart';

class LessonEndScreen extends StatelessWidget {
  const LessonEndScreen({super.key, required this.lessonId, required this.exp});
  final int lessonId;
  final int exp;

  @override
  Widget build(BuildContext context) {
    final lessonBloc = GetIt.I<LessonBloc>();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.only(
            left: 16,
            right: 16,
            top: 128,
            bottom: 64,
          ),
          child: Column(
            spacing: 64,
            children: [
              Text('<( / )>', style: Theme.of(context).textTheme.displaySmall),
              Text(
                'Nice one!',
                style: Theme.of(context).textTheme.displaySmall,
              ),
              Expanded(child: SizedBox()),
              VolumeButton(
                child: SizedBox(
                  width: double.infinity,
                  child: TextButton(
                    onPressed: () {
                      lessonBloc.add(
                        LessonComplete(lessonId: lessonId, exp: exp),
                      );
                      Navigator.of(context).pop();
                    },
                    child: Text('Continue'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
