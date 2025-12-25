import 'package:flutter/material.dart';

class HomepageContentWidget extends StatefulWidget {
  const HomepageContentWidget({super.key});

  @override
  State<HomepageContentWidget> createState() => _HomepageContentWidgetState();
}

class _HomepageContentWidgetState extends State<HomepageContentWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: Text(
        'Home',
        style: TextStyle(
            color: Colors.blueGrey,
            fontSize: 18,
            fontWeight: FontWeight.w600
        ),
      ),
    );
  }
}
