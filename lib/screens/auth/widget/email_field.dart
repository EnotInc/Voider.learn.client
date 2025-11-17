import 'package:flutter/material.dart';

class EmailTextField extends StatelessWidget {
  const EmailTextField({super.key, required TextEditingController emailCtrl})
    : _emailCtrl = emailCtrl;

  final TextEditingController _emailCtrl;
  String get emailField => _emailCtrl.text;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: Colors.white,
      controller: _emailCtrl,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      decoration: InputDecoration(labelText: 'Email'),
      validator: (value) {
        final v = value?.trim() ?? '';
        if (v.isEmpty) return 'Enter email';
        if (!v.contains('@')) return 'Incorrect email adress';
        return null;
      },
    );
  }
}
