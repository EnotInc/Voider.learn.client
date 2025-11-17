import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:voider/screens/home/bloc/profile/profile_bloc.dart';
import 'package:voider/screens/home/widget/profile/logout_button.dart';
import 'package:voider/screens/home/widget/profile/user_data.dart';
import 'package:voider/screens/home/widget/profile/voidy_icon.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileState();
}

class _ProfileState extends State<ProfileScreen> {
  final profileBloc = GetIt.I<ProfileBloc>();

  @override
  void initState() {
    super.initState();
    profileBloc.add(LoadProfile());
  }

  void retry() {
    profileBloc.add(LoadProfile());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<ProfileBloc, ProfileState>(
        bloc: profileBloc,
        listener: (context, state) {
          if (state is LoadProfileSuccess) {}
        },
        child: BlocBuilder<ProfileBloc, ProfileState>(
          bloc: profileBloc,
          builder: (context, state) {
            if (state is LoadProfileSuccess) {
              final int userId = state.userData.id;
              final String username = state.userData.username;
              final String email = state.userData.email;
              final int daysStreak = state.userData.daysStreak ?? 0;
              final int expPoiints = state.userData.expPoints ?? 0;

              return Column(
                spacing: 32,
                children: [
                  Voidy(userId: userId),
                  Padding(
                    padding: EdgeInsetsGeometry.only(left: 16, right: 16),
                    child: UserData(
                      username: username,
                      email: email,
                      daysStreak: daysStreak,
                      expPoiints: expPoiints,
                    ),
                  ),
                  Spacer(),
                  Padding(
                    padding: EdgeInsetsGeometry.all(32),
                    child: LogoutButton(),
                  ),
                ],
              );
            } else {
              return Center(child: CircularProgressIndicator());
            }
          },
        ),
      ),
    );
  }
}
