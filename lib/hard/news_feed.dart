// 7. Build a card-based news feed screen where each Card uses IntrinsicHeight to align an image and text side by side with matching heights, and the whole feed loads through ListView.builder.
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: NewsFeedApp()));

class NewsFeedApp extends StatelessWidget {
  const NewsFeedApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Intrinsic News Feed')),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(8.0),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: 100,
                    color: Colors.blueGrey[200],
                    child: const Icon(Icons.image, size: 40),
                  ),
                  const Expanded(
                    child: Padding(
                      padding: EdgeInsets.all(12.0),
                      child: Text(
                        'This is a news headline that might be very long and take up multiple lines. The image on the left will match this height thanks to IntrinsicHeight.',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
