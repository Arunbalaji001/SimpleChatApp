import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_chat_app/bloc/navigation_cubit/navigation_cubit.dart';

class BottomNavigationWidget extends StatefulWidget {
  const BottomNavigationWidget({super.key});

  @override
  State<BottomNavigationWidget> createState() => _BottomNavigationWidgetState();
}

class _BottomNavigationWidgetState extends State<BottomNavigationWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 0.64,
          width: MediaQuery.of(context).size.width,
          color: Colors.grey.shade300,
        ),
        BlocBuilder<NavigationCubit, NavigationState>(
          builder: (context, navState) {
            return BottomNavigationBar(
              backgroundColor: Colors.white,
              currentIndex: navState.getStateIndex(),
              onTap: (value) => context.read<NavigationCubit>().changePage(index: value),
              showSelectedLabels: true,
              showUnselectedLabels: true,
              selectedFontSize: 12,
              unselectedFontSize: 12,
              selectedItemColor: Colors.blue,
              unselectedItemColor: Colors.blueGrey,
              elevation: 0,
              items: [
                BottomNavigationBarItem(
                    icon: Padding(
                      padding: const EdgeInsets.only(top: 12,bottom: 4),
                      child: Icon(Icons.message_outlined),
                    ),
                    label: 'Home',
                                  ),
                BottomNavigationBarItem(
                    icon: Padding(
                      padding: const EdgeInsets.only(top: 12,bottom: 4),
                      child: Icon(Icons.price_change_outlined),
                    ),
                    label: 'Offers'
                ),
                BottomNavigationBarItem(
                    icon: Padding(
                      padding: const EdgeInsets.only(top: 12,bottom: 4),
                      child: Icon(Icons.settings_outlined),
                    ),
                    label: 'Settings'
                )
              ],
            );
          },
        ),
        const SizedBox(height: 6,)
      ],
    );
  }
}
