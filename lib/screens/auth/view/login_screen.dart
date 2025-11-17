import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:voider/core/shared_widgets/border_box.dart';
import 'package:voider/core/shared_widgets/volume_button.dart';
import 'package:voider/screens/auth/bloc/auth_bloc.dart';
import 'package:voider/screens/auth/widget/dialog.dart';
import '../widget/widgets.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final loginBloc = GetIt.I<AuthBloc>();
  final _formKey = GlobalKey<FormState>();

  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    loginBloc.add(SilentLoginEvent());
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(title: const Center(child: Text('Login'))),
      body: BlocListener<AuthBloc, AuthState>(
        bloc: loginBloc,
        listener: (context, state) {
          if (state is UserLoggedInState) {
            Navigator.of(context).popAndPushNamed('/main');
          }
          if (state is LoginErrorState) {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return ErrorDialog();
              },
            );
          }
        },
        child: BlocBuilder<AuthBloc, AuthState>(
          bloc: loginBloc,
          builder: (context, state) {
            if (state is SilentLoginEvent) {
              return Center(child: CircularProgressIndicator());
            }
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      Spacer(),
                      Text(
                        "<( / )>",
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      Spacer(),
                      const SizedBox(height: 64),
                      BorderBox(
                        children: [
                          const SizedBox(height: 12),
                          EmailTextField(emailCtrl: _emailCtrl),
                          const SizedBox(height: 12),
                          PasswordField(passCtrl: _passCtrl),
                          const SizedBox(height: 12),
                        ],
                      ),

                      const SizedBox(height: 20),

                      LoginButton(
                        formKey: _formKey,
                        emailCtrl: _emailCtrl,
                        passCtrl: _passCtrl,
                        bloc: loginBloc,
                      ),

                      const Spacer(),
                      VolumeButton(
                        child: SizedBox(
                          width: double.infinity,
                          child: TextButton(
                            onPressed: () => {
                              Navigator.of(
                                context,
                              ).popAndPushNamed('/registration'),
                            },
                            child: Text('Go to Registration'),
                          ),
                        ),
                      ),
                      const SizedBox(height: 64),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
