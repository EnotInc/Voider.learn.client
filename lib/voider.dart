import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'core/router.dart';

class Voider extends StatelessWidget {
  const Voider({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Voider.learn',
      theme: defaulTheme,
      routes: routes,
      initialRoute: "/login",
    );
  }
}
