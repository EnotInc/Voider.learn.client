part of 'roadmap_bloc.dart';

class RoadmapState {}

class RoadmapInitialState extends RoadmapState {}

class RoadmapLoadingState extends RoadmapState {}

class RoadmapLoadFailedState extends RoadmapState {
  RoadmapLoadFailedState({this.exeprion});

  final Object? exeprion;
}

class RoadmapLoadSuccessState extends RoadmapState {
  RoadmapLoadSuccessState({required this.data});
  final RoadmapModel data;
}

class LessonStartedState extends RoadmapState {
  LessonStartedState({required this.lessonData});
  final LessonModel lessonData;
}

class LessonEndedState extends RoadmapState {}

class LessonLoadError extends RoadmapState {}
