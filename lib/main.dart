import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_chat_app/bloc/navigation_cubit/navigation_cubit.dart';
import 'package:simple_chat_app/screens/homepage_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => NavigationCubit(),)
      ],
      child: MaterialApp(
        title: 'Simple Chat App',
        theme: ThemeData(
          colorScheme: .fromSeed(seedColor: Colors.orangeAccent),
        ),
        home: const HomepageWidget(),
      ),
    );
  }
}


