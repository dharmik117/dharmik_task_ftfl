import 'package:dharmik_task_ftfl/repos/user_repo.dart';
import 'package:dharmik_task_ftfl/views/home_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'blocs/user_bloc.dart';
import 'blocs/user_event.dart';

void main() {
  runApp(SafeArea(top: false, bottom: true, child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => UserBloc(UserRepo())..add(const LoadUsers()),
      child: MaterialApp(
        title: 'Dharmik Task FTFL',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.pinkAccent),
          useMaterial3: true,
          scaffoldBackgroundColor: Colors.grey.shade50,
        ),
        home: const HomeView(),
      ),
    );
  }
}
