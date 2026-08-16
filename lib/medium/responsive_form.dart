// 9. Build a form screen that adapts its field layout (single column vs two columns side by side) based on MediaQuery screen width.
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: ResponsiveFormApp()));

class ResponsiveFormApp extends StatelessWidget {
  const ResponsiveFormApp({super.key});

  @override
  Widget build(BuildContext context) {
    bool isWide = MediaQuery.of(context).size.width > 600;
    return Scaffold(
      appBar: AppBar(title: const Text('Responsive Form')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              if (isWide)
                const Row(
                  children: [
                    Expanded(child: TextField(decoration: InputDecoration(labelText: 'First Name'))),
                    SizedBox(width: 16),
                    Expanded(child: TextField(decoration: InputDecoration(labelText: 'Last Name'))),
                  ],
                )
              else ...[
                const TextField(decoration: InputDecoration(labelText: 'First Name')),
                const TextField(decoration: InputDecoration(labelText: 'Last Name')),
              ],
              const TextField(decoration: InputDecoration(labelText: 'Email')),
              const TextField(decoration: InputDecoration(labelText: 'Address')),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: () {}, child: const Text('Submit')),
            ],
          ),
        ),
      ),
    );
  }
}
