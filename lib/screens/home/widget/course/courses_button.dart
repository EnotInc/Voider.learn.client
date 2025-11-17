import 'package:flutter/material.dart';
import 'package:voider/core/shared_widgets/volume_button.dart';
import 'package:voider/screens/home/bloc/courses/courses_bloc.dart';

class CourseButton extends StatefulWidget {
  const CourseButton({
    super.key,
    required this.title,
    required this.courseId,
    required this.bloc,
    required this.isUsers,
  });
  final String title;
  final int courseId;
  final bool isUsers;
  final CoursesBloc bloc;

  @override
  State<CourseButton> createState() => _CourseButtonState();
}

class _CourseButtonState extends State<CourseButton> {
  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 16,
      children: [
        Expanded(
          child: VolumeButton(
            color: Colors.blueGrey,
            disableColor: Colors.green,
            active: !widget.isUsers,
            child: TextButton(
              onPressed: () {
                widget.isUsers
                    ? null
                    : widget.bloc.add(Startcourse(id: widget.courseId));
              },
              child: Text(widget.title),
            ),
          ),
        ),
        widget.isUsers
            ? VolumeButton(
                color: Colors.red,
                child: TextButton(
                  child: Padding(
                    padding: EdgeInsetsGeometry.only(left: 8, right: 8),
                    child: Text('Delete'),
                  ),
                  onPressed: () {
                    widget.bloc.add(DeleteCourse(id: widget.courseId));
                  },
                ),
              )
            : Text(''),
      ],
    );
  }
}
