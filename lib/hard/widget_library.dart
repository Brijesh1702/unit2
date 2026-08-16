// 2. Create a reusable custom widget library containing at least three custom widgets (e.g. CustomButton, CustomCard, CustomAppBar) and combine them into one complete demo screen.
import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  const CustomAppBar({super.key, required this.title});
  @override
  Widget build(BuildContext context) => AppBar(title: Text(title), backgroundColor: Colors.deepPurple, foregroundColor: Colors.white);
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class CustomButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const CustomButton({super.key, required this.label, required this.onPressed});
  @override
  Widget build(BuildContext context) => ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple, foregroundColor: Colors.white), onPressed: onPressed, child: Text(label));
}

class CustomCard extends StatelessWidget {
  final Widget child;
  const CustomCard({super.key, required this.child});
  @override
  Widget build(BuildContext context) => Card(elevation: 4, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), child: Padding(padding: const EdgeInsets.all(16.0), child: child));
}

void main() => runApp(const MaterialApp(home: WidgetLibraryDemo()));

class WidgetLibraryDemo extends StatelessWidget {
  const WidgetLibraryDemo({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Custom Widget Library'),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomCard(child: Column(children: const [Text('This is a custom card'), SizedBox(height: 10), Text('It contains multiple widgets')])),
            const SizedBox(height: 20),
            CustomButton(label: 'Custom Button', onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
