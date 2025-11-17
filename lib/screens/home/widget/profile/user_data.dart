import 'package:flutter/material.dart';

class UserData extends StatelessWidget {
  const UserData({
    super.key,
    required this.username,
    required this.email,
    required this.daysStreak,
    required this.expPoiints,
  });

  final String username;
  final String email;
  final int? daysStreak;
  final int? expPoiints;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 8,
      children: [
        Align(
          alignment: Alignment.topLeft,
          child: Text(
            username,
            style: Theme.of(context).textTheme.displaySmall,
          ),
        ),
        Align(
          alignment: Alignment.topLeft,
          child: Text(email, style: Theme.of(context).textTheme.bodyLarge),
        ),
        Padding(
          padding: const EdgeInsetsGeometry.only(left: 32, right: 32, top: 32),
          child: Row(
            children: [
              Expanded(child: Text('Days streak: $daysStreak')),
              Expanded(child: Text('Exp points: $expPoiints')),
            ],
          ),
        ),
      ],
    );
  }
}
