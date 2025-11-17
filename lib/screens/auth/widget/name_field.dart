import 'package:flutter/material.dart';

class NameField extends StatelessWidget {
  const NameField({super.key, required TextEditingController nameCtrl})
    : _nameCtrl = nameCtrl;

  final TextEditingController _nameCtrl;
  String get nameField => _nameCtrl.text;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: Theme.of(context).textTheme.bodyMedium,
      controller: _nameCtrl,
      textInputAction: TextInputAction.next,
      decoration: const InputDecoration(labelText: 'Username'),
      validator: (value) {
        final v = value?.trim() ?? '';
        if (v.isEmpty) return 'Enter name';
        if (v.contains(RegExp('[^A-Za-z0-9]'))) return 'Incorrect username';
        if (v.length < 6) return 'Must have 6 letters or more';
        return null;
      },
    );
  }
}
