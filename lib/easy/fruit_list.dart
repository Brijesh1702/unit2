// 4. Create a ListView.builder that displays a list of at least 10 fruit names.
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: FruitList()));

class FruitList extends StatelessWidget {
  const FruitList({super.key});

  final List<String> fruits = const [
    'Apple', 'Banana', 'Cherry', 'Date', 'Elderberry',
    'Fig', 'Grape', 'Honeydew', 'Kiwi', 'Lemon'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fruit List')),
      body: ListView.builder(
        itemCount: fruits.length,
        itemBuilder: (context, index) {
          return ListTile(title: Text(fruits[index]));
        },
      ),
    );
  }
}
