import 'package:flutter/material.dart';

class CustomNavigationBar extends StatelessWidget {
  const CustomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final Function(int) onTap;

  final double iconWidth = 32;
  final double iconHeight = 32;

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      items: <BottomNavigationBarItem>[
        BottomNavigationBarItem(
          icon: Image.asset(
            'assets/roadmap_button.png',
            width: iconWidth,
            height: iconHeight,
          ),
          label: 'Home',
        ),

        BottomNavigationBarItem(
          icon: Image.asset(
            'assets/profile_button.png',
            width: iconWidth,
            height: iconHeight,
          ),
          label: 'Profile',
        ),

        BottomNavigationBarItem(
          icon: Image.asset(
            'assets/courses_button.png',
            width: iconWidth,
            height: iconHeight,
          ),
          label: 'Courses',
        ),
      ],
    );
  }
}
