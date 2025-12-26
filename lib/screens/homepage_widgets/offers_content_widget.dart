import 'package:flutter/material.dart';

class OffersContentWidget extends StatelessWidget {

  const OffersContentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: Text(
        'Offers',
        style: TextStyle(
            color: Colors.blueGrey,
            fontSize: 18,
            fontWeight: FontWeight.w600
        ),
      ),
    );
  }
}
