import 'package:flutter/material.dart';
import 'package:voider/screens/home/home.dart';
import 'package:voider/screens/home/view/courses_screen.dart';
import 'package:voider/screens/home/view/profile_screen.dart';
import 'package:voider/screens/home/widget/custom_navigation_bar.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  List<Widget> get _screens => [
    RoadMapScreen(moveToCourses: _onItemTapped),
    ProfileScreen(),
    CoursesScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
    _pageController.jumpToPage(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(controller: _pageController, children: _screens),
      bottomNavigationBar: CustomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
