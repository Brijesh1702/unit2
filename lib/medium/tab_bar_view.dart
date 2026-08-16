// 7. Build a TabBar with three tabs (Photos, Videos, Files), each showing different placeholder content in a TabBarView.
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: TabBarViewApp()));

class TabBarViewApp extends StatelessWidget {
  const TabBarViewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Tab Bar View'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.photo), text: 'Photos'),
              Tab(icon: Icon(Icons.videocam), text: 'Videos'),
              Tab(icon: Icon(Icons.file_copy), text: 'Files'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            Center(child: Text('Photos Content')),
            Center(child: Text('Videos Content')),
            Center(child: Text('Files Content')),
          ],
        ),
      ),
    );
  }
}
