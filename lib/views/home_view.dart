import 'package:dharmik_task_ftfl/custom_widgets/main_app_bar.dart';
import 'package:dharmik_task_ftfl/custom_widgets/main_bottom_bar.dart';
import 'package:dharmik_task_ftfl/custom_widgets/main_profile_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';

import '../blocs/user_bloc.dart';
import '../blocs/user_event.dart';
import '../blocs/user_state.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF7F8),
      appBar: const MainAppBar(),
      body: BlocBuilder<UserBloc, UserState>(
        builder: (context, state) {
          if (state is UserLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is UserError) {
            return Center(child: Text(state.message));
          }

          if (state is UserLoaded) {
            final users = state.userModel.results ?? [];
            if (users.isEmpty) return const SizedBox();

            return SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      bottom: 16.0,
                      left: 8.0,
                      right: 8.0,
                      top: 8.0,
                    ),
                    child: SizedBox(
                      height: MediaQuery.of(context).size.height * 0.65,
                      child: CardSwiper(
                        cardsCount: users.length,
                        isLoop: true,
                        allowedSwipeDirection:
                            const AllowedSwipeDirection.symmetric(
                              horizontal: true,
                            ),
                        padding: const EdgeInsets.all(0),
                        onSwipe: (previousIndex, currentIndex, direction) {
                          context.read<UserBloc>().add(
                            ChangeUserIndex(currentIndex ?? 0),
                          );
                          return true;
                        },
                        cardBuilder:
                            (
                              context,
                              index,
                              percentThresholdX,
                              percentThresholdY,
                            ) {
                              return MainProfileImageCard(user: users[index]);
                            },
                      ),
                    ),
                  ),

                  MainProfileDetails(user: users[state.currentIndex]),
                ],
              ),
            );
          }

          return const SizedBox();
        },
      ),
      bottomNavigationBar: const MainBottomBar(),
    );
  }
}
