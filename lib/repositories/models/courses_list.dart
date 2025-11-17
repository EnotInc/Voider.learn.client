class Courseslist {
  const Courseslist({required this.allCourses, required this.userCourses});

  final List<AllCourses> allCourses;
  final List<UserCourses> userCourses;
}

class UserCourses {
  const UserCourses({
    required this.id,
    required this.courseId,
    required this.currentModule,
    required this.startedAt,
    required this.progress,
  });
  final int id;
  final int courseId;
  final String? startedAt;
  final int? currentModule;
  final double progress;
}

class AllCourses {
  const AllCourses({required this.id, required this.title});
  final int id;
  final String title;
}
