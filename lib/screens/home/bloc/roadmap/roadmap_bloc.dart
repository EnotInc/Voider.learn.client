import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:voider/repositories/models/lessons/lesson.dart';
import 'package:voider/repositories/models/roadmap/roadmap.dart';
import 'package:voider/repositories/servises/lesson.dart';
import 'package:voider/repositories/servises/roadmap.dart';

part 'roadmap_event.dart';
part 'roadmap_state.dart';

class RoadmapBloc extends Bloc<RoadmapEvent, RoadmapState> {
  RoadmapBloc() : super(RoadmapInitialState()) {
    final roadmapRepo = GetIt.I<Roadmap>();

    on<LoadRoadmapEvent>((event, emit) async {
      try {
        final roadmapData = await roadmapRepo.getUserRoadmap();
        emit(RoadmapLoadSuccessState(data: roadmapData));
      } catch (e) {
        emit(RoadmapLoadFailedState(exeprion: e));
      }
    });

    on<StartLesson>((event, emit) async {
      try {
        final lessonData = await GetIt.I<Lesson>().startLesson(event.lessonId);
        emit(LessonStartedState(lessonData: lessonData));
      } catch (e) {
        emit(LessonLoadError());
      }
    });

    on<QuitLesson>((event, emit) async {
      try {
        emit(RoadmapLoadingState());
      } catch (e) {
        emit(RoadmapLoadFailedState(exeprion: e));
      }
    });

    on<EndLesson>((event, emit) async {
      try {
        await roadmapRepo.endLesson(event.lessonId, event.exp);
        emit(RoadmapLoadingState());
      } catch (e) {
        emit(RoadmapLoadFailedState(exeprion: e));
      }
    });
  }
}
