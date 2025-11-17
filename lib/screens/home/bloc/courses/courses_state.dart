part of 'courses_bloc.dart';

class CoursesState {}

class CoursesInitialState extends CoursesState {}

class CousesLoadingState extends CoursesState {}

class CoursesLoadSuccessState extends CoursesState {
  CoursesLoadSuccessState({required this.coursesList});
  final Courseslist coursesList;
}

class CoursesLoadFailedState extends CoursesState {}

class StartingCourseState extends CoursesState {}

class StartingCourseSuccess extends CoursesState {}

class StartingCourseFailed extends CoursesState {}

class DeleteCourseState extends CoursesState {}

class DeleteCourseSuccess extends CoursesState {}

class DeleteCourseFailed extends CoursesState {}
