// 9. Use a Stack widget to place a text label on top of a coloured Container.
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: StackLabelApp()));

class StackLabelApp extends StatelessWidget {
  const StackLabelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stack Label')),
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 200,
              height: 200,
              color: Colors.blueAccent,
            ),
            const Text(
              'Hello Flutter',
              style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
