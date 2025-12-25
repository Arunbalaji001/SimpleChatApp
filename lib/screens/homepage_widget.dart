import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_chat_app/bloc/navigation_cubit/navigation_cubit.dart';
import 'package:simple_chat_app/widgets/home/bottom_navigation_widget.dart';
import 'package:simple_chat_app/widgets/home/homepage_content_widget.dart';
import 'package:simple_chat_app/widgets/home/offers_content_widget.dart';
import 'package:simple_chat_app/widgets/home/settings_content_widget.dart';

class HomepageWidget extends StatefulWidget {
  const HomepageWidget({super.key});

  @override
  State<HomepageWidget> createState() => _HomepageWidgetState();
}

class _HomepageWidgetState extends State<HomepageWidget> {

  List<Widget> pages = [
    const HomepageContentWidget(),
    const OffersContentWidget(),
    const SettingsContentWidget()
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocBuilder<NavigationCubit,NavigationState>(
          builder: (context,navState)=> pages[navState.getStateIndex()]
          ),
      bottomNavigationBar: BottomNavigationWidget(),
    );
  }
}
