// 3. Design a screen using Scaffold with an AppBar, a body Text, and a floating action button.
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: ScaffoldDemo()));

class ScaffoldDemo extends StatelessWidget {
  const ScaffoldDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scaffold Demo')),
      body: const Center(child: Text('This is the body text')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.star),
      ),
    );
  }
}
