import 'package:flutter/material.dart';
import 'package:voider/core/shared_widgets/volume_button.dart';
import 'package:voider/core/storage.dart';

class LogoutButton extends StatefulWidget {
  const LogoutButton({super.key});

  @override
  State<LogoutButton> createState() => _LogoutButtonState();
}

class _LogoutButtonState extends State<LogoutButton> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: VolumeButton(
        child: TextButton(
          onPressed: () {
            Storage().delToken();
            Navigator.of(
              context,
            ).pushNamedAndRemoveUntil('/login', (router) => false);
          },
          child: Text("Logout"),
        ),
      ),
    );
  }
}
