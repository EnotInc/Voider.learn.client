part of 'auth_bloc.dart';

class AuthState {}

class AuthInitial extends AuthState {}

class RegisterUserState extends AuthState {}

class UserLoggedInState extends AuthState {}

class LoginErrorState extends AuthState {
  LoginErrorState({this.exeption});

  final Object? exeption;
}
