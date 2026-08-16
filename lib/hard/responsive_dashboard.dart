// 1. Build a complete responsive dashboard screen that displays a single-column list on mobile, a two-column grid on tablets, and a three-panel Row layout (sidebar, content, details) on desktop width, using LayoutBuilder and MediaQuery together.
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: ResponsiveDashboard()));

class ResponsiveDashboard extends StatelessWidget {
  const ResponsiveDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Responsive Dashboard')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 600) {
            // Mobile: Single-column list
            return ListView.builder(
              itemCount: 20,
              itemBuilder: (context, index) => ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person)),
                title: Text('Mobile Item $index'),
                subtitle: const Text('Subtitle info'),
              ),
            );
          } else if (constraints.maxWidth < 900) {
            // Tablet: Two-column grid
            return GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: 20,
              itemBuilder: (context, index) => Card(
                child: Center(child: Text('Tablet Grid Item $index')),
              ),
            );
          } else {
            // Desktop: Three-panel Row layout
            return Row(
              children: [
                // Sidebar
                Container(
                  width: 200,
                  color: Colors.blueGrey[50],
                  child: const Column(
                    children: [
                      ListTile(leading: Icon(Icons.dashboard), title: Text('Dashboard')),
                      ListTile(leading: Icon(Icons.analytics), title: Text('Analytics')),
                    ],
                  ),
                ),
                // Main Content
                Expanded(
                  flex: 2,
                  child: GridView.builder(
                    padding: const EdgeInsets.all(10),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemCount: 20,
                    itemBuilder: (context, index) => Card(
                      child: Center(child: Text('Content $index')),
                    ),
                  ),
                ),
                // Details Panel
                Container(
                  width: 250,
                  color: Colors.grey[200],
                  child: const Center(child: Text('Details Panel')),
                ),
              ],
            );
          }
        },
      ),
    );
  }
}
