import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:voider/core/shared_widgets/volume_round_button.dart';
import 'package:voider/repositories/models/roadmap/lesson.dart';
import 'package:voider/screens/home/bloc/roadmap/roadmap_bloc.dart';

class LessonButton extends StatefulWidget {
  const LessonButton({super.key, required this.lessonData});

  final LessonModel lessonData;

  @override
  State<LessonButton> createState() => _LessonButtonState();
}

class _LessonButtonState extends State<LessonButton> {
  final roadmapBloc = GetIt.I<RoadmapBloc>();

  Color paint() {
    final data = widget.lessonData;
    if (data.isComplete) {
      return Colors.green;
    }
    if (data.isAvailavle) {
      return Colors.white;
    }
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.lessonData;
    return Column(
      children: [
        VolumeRoundButton(
          radius: 88,
          active: data.isAvailavle && !data.isComplete,
          color: paint(),
          child: ElevatedButton(
            child: null,
            onPressed: () {
              (data.isAvailavle && !data.isComplete)
                  ? roadmapBloc.add(StartLesson(lessonId: data.id))
                  : ();
            },
          ),
        ),
        Text(
          data.isAvailavle && !data.isComplete
              ? '${data.repetitionDone} / ${data.repetitionRequired}'
              : '',
        ),
      ],
    );
  }
}
