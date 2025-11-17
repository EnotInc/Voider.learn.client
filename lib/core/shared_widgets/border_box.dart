import 'package:flutter/material.dart';

class BorderBox extends StatelessWidget {
  const BorderBox({
    super.key,
    required List<Widget> children,
    this.color = Colors.blueGrey,
  }) : current = children;
  final List<Widget> current;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border(
          top: BorderSide(color: color, width: 1),
          left: BorderSide(color: color, width: 1),
          right: BorderSide(color: color, width: 1),
          bottom: BorderSide(color: color, width: 1),
        ),
      ),
      child: Column(children: current),
    );
  }
}
