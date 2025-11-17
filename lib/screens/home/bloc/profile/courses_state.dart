part of 'profile_bloc.dart';

class ProfileState {}

class InitialProfileState extends ProfileState {}

class LoadProfileState extends ProfileState {}

class LoadProfileSuccess extends ProfileState {
  LoadProfileSuccess({required this.userData});
  final UserModel userData;
}

class LoadProfileFailure extends ProfileState {}
