// 10. Design a media card using AspectRatio to maintain a 16:9 image/video placeholder inside a scrollable ListView.
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: AspectRatioMediaApp()));

class AspectRatioMediaApp extends StatelessWidget {
  const AspectRatioMediaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Aspect Ratio Media')),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Card(
              child: Column(
                children: [
                  AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Container(
                      color: Colors.black12,
                      child: const Icon(Icons.play_circle_fill, size: 64, color: Colors.white),
                    ),
                  ),
                  const ListTile(
                    title: Text('Media Title'),
                    subtitle: Text('16:9 Aspect Ratio Placeholder'),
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
