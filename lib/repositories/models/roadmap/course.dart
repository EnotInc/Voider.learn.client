import 'module.dart';

class CourseModel {
  const CourseModel({
    required this.id,
    required this.title,
    required this.progressPersentage,
    required this.currentModule,
  });

  final int id;
  final String title;
  final double progressPersentage;
  final ModuleModel currentModule;
}
