import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:voider/core/shared_widgets/retry.dart';
import 'package:voider/core/shared_widgets/volume_button.dart';
import 'package:voider/screens/home/bloc/roadmap/roadmap_bloc.dart';
import 'package:voider/screens/home/widget/widgets.dart';

class RoadMapScreen extends StatefulWidget {
  const RoadMapScreen({super.key, required this.moveToCourses});
  final Function(int) moveToCourses;

  @override
  State<RoadMapScreen> createState() => _RoadMapScreenState();
}

class _RoadMapScreenState extends State<RoadMapScreen> {
  final int coursePage = 2;
  final roadmapBloc = GetIt.I<RoadmapBloc>();
  @override
  void initState() {
    super.initState();
    roadmapBloc.add(LoadRoadmapEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<RoadmapBloc, RoadmapState>(
        bloc: roadmapBloc,
        listener: (context, state) {
          if (state is RoadmapLoadingState) {
            roadmapBloc.add(LoadRoadmapEvent());
          }
          if (state is LessonStartedState) {
            Navigator.of(
              context,
            ).pushNamed('/lesson', arguments: state.lessonData);
          }
        },
        child: BlocBuilder<RoadmapBloc, RoadmapState>(
          bloc: roadmapBloc,
          builder: (context, state) {
            if (state is RoadmapLoadSuccessState) {
              return ListView.builder(
                itemCount: state.data.course.currentModule.lesson.length,
                padding: const EdgeInsets.all(64),
                itemBuilder: (context, i) {
                  final foo = state.data.course.currentModule.lesson[i];
                  return Align(
                    alignment: Alignment(sin(i), 0),
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      child: LessonButton(lessonData: foo),
                    ),
                  );
                },
              );
            }
            if (state is RoadmapLoadFailedState || state is LessonLoadError) {
              return SafeArea(
                child: SafeArea(
                  child: Align(
                    alignment: Alignment.center,
                    child: Column(
                      spacing: double.minPositive,
                      children: [
                        SizedBox(height: 256),
                        Text(
                          textAlign: TextAlign.center,
                          'Cannont load this module.\nMaybe course wasn\'t selecter',
                        ),
                        SizedBox(height: 16),
                        VolumeButton(
                          child: TextButton(
                            onPressed: () => widget.moveToCourses(coursePage),
                            child: Text('Select course'),
                          ),
                        ),
                        SizedBox(height: 32),
                        Retry(
                          callback: () => roadmapBloc.add(LoadRoadmapEvent()),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }
            return Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
