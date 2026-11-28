import 'package:flutter/material.dart';

class ProfileView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color.fromARGB(255, 255, 255, 255),
      body: Center(child: Text(
        "ProfileView",
        style: TextStyle(fontSize: 24, color: Color.fromARGB(255, 118, 65, 169)),
        ),
      ),
    );
  }
}