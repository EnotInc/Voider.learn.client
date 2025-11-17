import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:voider/repositories/models/user.dart';
import 'package:voider/repositories/servises/profile.dart';

part 'courses_state.dart';
part 'profile_event.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc() : super(InitialProfileState()) {
    on<LoadProfile>((event, emit) async {
      try {
        final userData = await GetIt.I<Profile>().getUserInfo();
        emit(LoadProfileSuccess(userData: userData));
      } catch (e) {
        emit(LoadProfileFailure());
      }
    });
  }
}
