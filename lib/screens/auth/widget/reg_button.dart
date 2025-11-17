import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:voider/core/shared_widgets/volume_button.dart';
import 'package:voider/screens/auth/bloc/auth_bloc.dart';

class RegButton extends StatelessWidget {
  RegButton({
    super.key,
    required GlobalKey<FormState> formKey,
    required nameCtrl,
    required emailCtrl,
    required passCtrl,
    required bloc,
  }) : _formKey = formKey,
       _emailCtrl = emailCtrl,
       _nameCtrl = nameCtrl,
       _passCtrl = passCtrl;

  final GlobalKey<FormState> _formKey;
  final TextEditingController _nameCtrl;
  final TextEditingController _emailCtrl;
  final TextEditingController _passCtrl;
  final _authBloc = GetIt.I<AuthBloc>();

  @override
  Widget build(BuildContext context) {
    void submit() async {
      if (_formKey.currentState!.validate()) {
        _authBloc.add(
          RegisterUserEvent(
            login: _nameCtrl.text,
            email: _emailCtrl.text,
            password: _passCtrl.text,
          ),
        );
      }
    }

    return VolumeButton(
      child: SizedBox(
        width: double.infinity,
        child: TextButton(onPressed: submit, child: Text("Register")),
      ),
    );
  }
}
