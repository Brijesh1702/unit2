// 5. Build a GridView.count that displays 6 coloured boxes with 2 items per row.
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: ColoredGridApp()));

class ColoredGridApp extends StatelessWidget {
  const ColoredGridApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Colored Grid')),
      body: GridView.count(
        crossAxisCount: 2,
        children: [
          Container(color: Colors.red),
          Container(color: Colors.blue),
          Container(color: Colors.green),
          Container(color: Colors.yellow),
          Container(color: Colors.purple),
          Container(color: Colors.orange),
        ],
      ),
    );
  }
}
