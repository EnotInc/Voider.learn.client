import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voider/core/storage.dart';
import 'package:voider/repositories/servises/device.dart';

import '../../../repositories/servises/auth.dart';
import 'package:get_it/get_it.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    final auth = GetIt.I<Auth>();
    final device = GetIt.I<Device>();

    on<SilentLoginEvent>((event, emit) async {
      try {
        if (await Storage().isLoggedIn()) {
          final fcmToken = await device.getToken();
          auth.updateDevice(fcmToken);
          emit(UserLoggedInState());
        } else {
          emit(AuthInitial());
        }
      } catch (e) {
        emit(LoginErrorState(exeption: e));
      }
    });

    on<LoginUserEvent>((event, emit) async {
      try {
        final fcmToken = await device.getToken();
        auth.updateDevice(fcmToken);
        await auth.login(event.email.toString(), event.password.toString());
        emit(UserLoggedInState());
      } catch (e) {
        emit(LoginErrorState(exeption: "Something went wrong"));
      }
    });

    on<RegisterUserEvent>((event, emit) async {
      try {
        final fcmToken = await device.getToken();
        await auth.registration(
          event.login,
          event.email,
          event.password,
          fcmToken,
        );
        emit(UserLoggedInState());
      } catch (e) {
        emit(LoginErrorState(exeption: "Something went wrong"));
      }
    });
  }
}
