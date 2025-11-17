import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:voider/repositories/models/courses_list.dart';
import 'package:voider/repositories/servises/courses.dart';

part 'courses_event.dart';
part 'courses_state.dart';

class CoursesBloc extends Bloc<CoursesEvent, CoursesState> {
  CoursesBloc() : super(CoursesInitialState()) {
    on<LoadCourses>((event, emit) async {
      try {
        final coursesList = await GetIt.I<Courses>().getUserCourses();
        emit(CoursesLoadSuccessState(coursesList: coursesList));
      } catch (e) {
        emit(CoursesLoadFailedState());
      }
    });

    on<Startcourse>((event, emit) async {
      try {
        await GetIt.I<Courses>().startCourse(event.id);
        emit(StartingCourseSuccess());
      } catch (e) {
        emit(StartingCourseFailed());
      }
    });

    on<DeleteCourse>((event, emit) async {
      try {
        await GetIt.I<Courses>().deleteCourse(event.id);
        emit(StartingCourseSuccess());
      } catch (e) {
        emit(DeleteCourseFailed());
      }
    });
  }
}
