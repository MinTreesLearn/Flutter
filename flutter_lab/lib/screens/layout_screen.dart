import 'package:flutter/material.dart';
import '../widgets/colored_box.dart';

class LayoutScreen extends StatelessWidget {
  const LayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Layout")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Flutter Layout"),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                ColoredBoxWidget(color: Colors.red),
                ColoredBoxWidget(color: Colors.green),
                ColoredBoxWidget(color: Colors.blue),
              ],
            ),

            const SizedBox(height: 20),

            Stack(
              alignment: Alignment.center,
              children: [
                Container(width: 150, height: 100, color: Colors.yellow),
                const Text("Stack Text"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}