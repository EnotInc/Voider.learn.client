import 'package:flutter/material.dart';
import 'package:voider/core/shared_widgets/volume_button.dart';

class ErrorDialog extends StatelessWidget {
  const ErrorDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Error"),
      content: Text("Something went wrong"),
      actions: [
        VolumeButton(
          child: TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text('ok'),
          ),
        ),
      ],
    );
  }
}
