class UserModel {
  const UserModel({
    required this.id,
    required this.username,
    required this.email,
    required this.createdAt,
    required this.expPoints,
    required this.daysStreak,
    required this.avatarUrl,
  });

  final int id;
  final String username;
  final String email;
  final String? createdAt;
  final int? expPoints;
  final int? daysStreak;
  final String? avatarUrl;
}
