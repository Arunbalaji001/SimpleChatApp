import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:simple_chat_app/bloc/chat_history_cubit/chat_history_cubit.dart';
import 'package:simple_chat_app/bloc/homecontent_tab_cubit/home_content_tab_cubit.dart';
import 'package:simple_chat_app/bloc/navigation_cubit/navigation_cubit.dart';
import 'package:simple_chat_app/bloc/users_cubit/users_cubit.dart';
import 'package:simple_chat_app/screens/homepage_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => NavigationCubit(),),
        BlocProvider(create: (context)=> UsersCubit()..getData()),
        BlocProvider(create: (context)=> HomeContentTabCubit()),
        BlocProvider(create: (context) => ChatHistoryCubit(),)
      ],
      child: MaterialApp(
        title: 'Simple Chat App',
        theme: ThemeData(
          colorScheme: .fromSeed(seedColor: Colors.orangeAccent),
          textTheme:   GoogleFonts.robotoTextTheme(textTheme)
        ),
        home: const HomepageWidget(),
      ),
    );
  }
}


