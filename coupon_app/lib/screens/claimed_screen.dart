import 'package:flutter/material.dart';

class ClaimedScreen extends StatelessWidget {
  const ClaimedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          "Claimed coupons feature can be added with state management",
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
