import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:voider/core/shared_widgets/retry.dart';
import 'package:voider/screens/home/bloc/courses/courses_bloc.dart';
import 'package:voider/screens/home/bloc/roadmap/roadmap_bloc.dart';
import 'package:voider/screens/home/widget/course/courses_button.dart';

class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  final coursesBloc = GetIt.I<CoursesBloc>();

  @override
  void initState() {
    super.initState();
    coursesBloc.add(LoadCourses());
  }

  bool isUsers(int courseId, userCourseId) {
    return courseId == userCourseId;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<CoursesBloc, CoursesState>(
        bloc: coursesBloc,
        listener: (context, state) {
          if (state is StartingCourseSuccess || state is DeleteCourseSuccess) {
            GetIt.I<RoadmapBloc>().add(LoadRoadmapEvent());
            coursesBloc.add(LoadCourses());
          }
        },
        child: BlocBuilder<CoursesBloc, CoursesState>(
          bloc: coursesBloc,
          builder: (context, state) {
            if (state is CoursesLoadSuccessState) {
              return SafeArea(
                child: ListView.builder(
                  itemCount: state.coursesList.allCourses.length,
                  padding: const EdgeInsets.all(16),
                  itemBuilder: (context, index) {
                    return Align(
                      alignment: Alignment.center,
                      child: Column(
                        spacing: 10,
                        children: [
                          SizedBox(height: 64),
                          CourseButton(
                            title: state.coursesList.allCourses[index].title,
                            courseId: state.coursesList.allCourses[index].id,
                            bloc: coursesBloc,
                            isUsers: (state.coursesList.userCourses.isEmpty)
                                ? false
                                : isUsers(
                                    state.coursesList.allCourses[index].id,
                                    state
                                        .coursesList
                                        .userCourses[index]
                                        .courseId,
                                  ),
                          ),
                          SizedBox(width: double.infinity, height: 16),
                        ],
                      ),
                    );
                  },
                ),
              );
            }
            if (state is CoursesLoadFailedState) {
              return Retry(callback: () => coursesBloc.add(LoadCourses()));
            }
            return Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
