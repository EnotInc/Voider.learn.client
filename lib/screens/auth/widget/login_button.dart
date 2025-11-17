import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:voider/screens/auth/bloc/auth_bloc.dart';
import '../../../core/shared_widgets/volume_button.dart';

class LoginButton extends StatelessWidget {
  LoginButton({
    super.key,
    required GlobalKey<FormState> formKey,
    required emailCtrl,
    required passCtrl,
    required bloc,
  }) : _formKey = formKey,
       _emailCtrl = emailCtrl,
       _passCtrl = passCtrl;

  final GlobalKey<FormState> _formKey;
  final TextEditingController _emailCtrl;
  final TextEditingController _passCtrl;
  final _authBloc = GetIt.I<AuthBloc>();

  @override
  Widget build(BuildContext context) {
    Future<void> submit() async {
      if (_formKey.currentState!.validate()) {
        _authBloc.add(
          LoginUserEvent(email: _emailCtrl.text, password: _passCtrl.text),
        );
      }
    }

    return VolumeButton(
      child: SizedBox(
        width: double.infinity,
        child: TextButton(onPressed: submit, child: Text("login")),
      ),
    );
  }
}
