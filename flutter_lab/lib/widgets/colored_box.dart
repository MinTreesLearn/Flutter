import 'package:flutter/material.dart';

class ColoredBoxWidget extends StatelessWidget {
  final Color color;

  const ColoredBoxWidget({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8),
      width: 50,
      height: 50,
      color: color,
    );
  }
}