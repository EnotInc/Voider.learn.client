import 'package:flutter/material.dart';
import 'package:voider/core/shared_widgets/volume_button.dart';

class Retry extends StatelessWidget {
  const Retry({super.key, required this.callback, this.text = "Retry"});
  final Function callback;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: VolumeButton(
        child: TextButton(onPressed: () => callback, child: Text(text)),
      ),
    );
  }
}
