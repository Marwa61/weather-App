import 'package:flutter/material.dart';

class noWeather extends StatelessWidget {
  const noWeather({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'there is no weather 😔 start',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Text(
            'searching now 🔍',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
          )
        ],
      ),
    );
  }
}
