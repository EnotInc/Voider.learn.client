import 'dart:math';

import 'package:flutter/material.dart';

const List<String> eyes = [
  '^',
  '*',
  '-',
  '~',
  '.',
  'x',
  "'",
  'T',
  'u',
  'U',
  'Q',
  '?',
];
const List<String> mouths = ['—', '_', 'w', 'v'];

class Voidy extends StatelessWidget {
  const Voidy({super.key, required this.userId});

  final int userId;

  String create(int seed) {
    final rnd = Random(seed);
    final int e = rnd.nextInt(eyes.length);
    final int m = rnd.nextInt(mouths.length);

    final face = '${eyes[e]}${mouths[m]}${eyes[e]}';

    return '<($face)>';
  }

  @override
  Widget build(BuildContext context) {
    final magicNumberModifyer = 1234;
    final voidy = create(userId + magicNumberModifyer);
    return Container(
      height: 256,
      color: Colors.white,
      child: Center(
        child: Text(voidy, style: Theme.of(context).textTheme.displayLarge),
      ),
    );
  }
}
