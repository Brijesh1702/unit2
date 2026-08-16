// 1. Create a StatelessWidget that displays your name, college name, and course in three separate Text widgets arranged in a Column.
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: PersonalInfoApp()));

class PersonalInfoApp extends StatelessWidget {
  const PersonalInfoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Personal Info')),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Name: brijesh akbari'),
            Text('College: atmiya University'),
            Text('Course: Flutter Development'),
          ],
        ),
      ),
    );
  }
}
