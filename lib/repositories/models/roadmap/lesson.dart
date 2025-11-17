class LessonModel {
  const LessonModel({
    required this.id,
    required this.orderIndex,
    required this.repetitionRequired,
    required this.repetitionDone,
    required this.isComplete,
    required this.isAvailavle,
  });

  final int id;
  final int orderIndex;
  final int repetitionRequired;
  final int repetitionDone;
  final bool isComplete;
  final bool isAvailavle;
}
