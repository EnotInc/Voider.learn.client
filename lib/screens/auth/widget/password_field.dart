import 'package:flutter/material.dart';

class PasswordField extends StatefulWidget {
  const PasswordField({super.key, required TextEditingController passCtrl})
    : _passCtrl = passCtrl;

  final TextEditingController _passCtrl;

  @override
  State<PasswordField> createState() => _MyWidgetState();

  String get passwordField => _passCtrl.text;
}

class _MyWidgetState extends State<PasswordField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: Theme.of(context).textTheme.bodyMedium,
      controller: widget._passCtrl,
      obscureText: _obscure,
      decoration: InputDecoration(
        labelText: 'Password',
        suffixIcon: IconButton(
          onPressed: () => setState(() => _obscure = !_obscure),
          icon: Icon(_obscure ? Icons.visibility : Icons.visibility_off),
        ),
      ),
      validator: (value) {
        final v = value?.trim() ?? '';
        if (v.length < 6) return 'Must have 6 letters or more';
        return null;
      },
    );
  }
}
