part of 'roadmap_bloc.dart';

class RoadmapEvent {}

class LoadRoadmapEvent extends RoadmapEvent {}

class StartLesson extends RoadmapEvent {
  StartLesson({required this.lessonId});
  final int lessonId;
}

class EndLesson extends RoadmapEvent {
  EndLesson({required this.lessonId, required this.exp});
  final int lessonId;
  final int exp;
}

class QuitLesson extends RoadmapEvent {}
