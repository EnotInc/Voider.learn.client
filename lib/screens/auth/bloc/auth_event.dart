part of 'auth_bloc.dart';

class AuthEvent {}

class SilentLoginEvent extends AuthEvent {}

class LoginUserEvent extends AuthEvent {
  LoginUserEvent({required this.email, required this.password});
  final String email;
  final String password;
}

class RegisterUserEvent extends AuthEvent {
  RegisterUserEvent({
    required this.login,
    required this.email,
    required this.password,
  });

  final String login;
  final String email;
  final String password;
}
