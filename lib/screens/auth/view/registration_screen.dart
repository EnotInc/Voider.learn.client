import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:voider/core/shared_widgets/border_box.dart';
import 'package:voider/core/shared_widgets/volume_button.dart';
import 'package:voider/screens/auth/bloc/auth_bloc.dart';
import 'package:voider/screens/auth/widget/dialog.dart';
import '../widget/widgets.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final regBloc = GetIt.I<AuthBloc>();
  final _formKey = GlobalKey<FormState>();

  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    regBloc.add(SilentLoginEvent());
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _nameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(title: const Center(child: Text('Registration'))),
      body: BlocListener<AuthBloc, AuthState>(
        bloc: regBloc,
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
          bloc: regBloc,
          builder: (context, state) {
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
                      BorderBox(
                        children: [
                          const SizedBox(height: 12),
                          NameField(nameCtrl: _nameCtrl),
                          const SizedBox(height: 12),
                          EmailTextField(emailCtrl: _emailCtrl),
                          const SizedBox(height: 12),
                          PasswordField(passCtrl: _passCtrl),
                          const SizedBox(height: 12),
                        ],
                      ),

                      const SizedBox(height: 20),

                      RegButton(
                        formKey: _formKey,
                        nameCtrl: _nameCtrl,
                        emailCtrl: _emailCtrl,
                        passCtrl: _passCtrl,
                        bloc: regBloc,
                      ),
                      const Spacer(),
                      VolumeButton(
                        child: SizedBox(
                          width: double.infinity,
                          child: TextButton(
                            onPressed: () => {
                              Navigator.of(context).popAndPushNamed('/login'),
                            },
                            child: Text('Go to login'),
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
