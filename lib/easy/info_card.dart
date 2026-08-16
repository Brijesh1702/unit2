// 6. Create a Card widget containing an image, a title, and a short description.
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: InfoCardScreen()));

class InfoCardScreen extends StatelessWidget {
  const InfoCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Info Card')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Card(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.network('https://picsum.photos/400/200', height: 150, width: double.infinity, fit: BoxFit.cover),
                const ListTile(
                  title: Text('Card Title'),
                  subtitle: Text('This is a short description for the card widget.'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
