import 'package:flutter/material.dart';

class BuildHomepage extends StatelessWidget {
  const BuildHomepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Center(child: Text('Hello'))
      ],
    );
  }
}