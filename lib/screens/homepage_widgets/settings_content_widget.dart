import 'package:flutter/material.dart';

class SettingsContentWidget extends StatelessWidget {
  const SettingsContentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: Text(
        'Settings',
        style: TextStyle(
            color: Colors.blueGrey,
            fontSize: 18,
            fontWeight: FontWeight.w600
        ),
      ),
    );
  }
}
