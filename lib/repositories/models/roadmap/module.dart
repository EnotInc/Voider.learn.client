import 'lesson.dart';

class ModuleModel {
  const ModuleModel({
    required this.id,
    required this.title,
    required this.orderIndex,
    required this.lesson,
  });

  final int id;
  final String title;
  final int orderIndex;
  final List<LessonModel> lesson;
}
