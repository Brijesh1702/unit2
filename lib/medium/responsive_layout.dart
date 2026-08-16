// 2. Create a responsive layout that shows a Column on mobile width and a Row on tablet/desktop width, using LayoutBuilder.
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: ResponsiveLayoutApp()));

class ResponsiveLayoutApp extends StatelessWidget {
  const ResponsiveLayoutApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Responsive Layout')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 600) {
            return const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.device_hub, size: 100),
                Text('Mobile Layout (Column)'),
              ],
            );
          } else {
            return const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.desktop_windows, size: 100),
                Text('Desktop Layout (Row)'),
              ],
            );
          }
        },
      ),
    );
  }
}
