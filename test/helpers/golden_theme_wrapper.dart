import 'package:flutter/material.dart';

class GoldenThemeWrapper extends StatelessWidget {
  const GoldenThemeWrapper({
    required this.child,
    super.key,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      child: child,
    );
  }
}
