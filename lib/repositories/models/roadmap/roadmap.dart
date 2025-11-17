import '../user.dart';
import 'course.dart';

class RoadmapModel {
  const RoadmapModel({required this.userInfo, required this.course});

  final UserModel userInfo;
  final CourseModel course;
}
