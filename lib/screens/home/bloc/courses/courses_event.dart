part of 'courses_bloc.dart';

class CoursesEvent {}

class LoadCourses extends CoursesEvent {}

class Startcourse extends CoursesEvent {
  Startcourse({required this.id});
  final int id;
}

class DeleteCourse extends CoursesEvent {
  DeleteCourse({required this.id});
  final int id;
}
