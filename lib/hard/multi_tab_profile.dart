// 6. Design a custom multi-tab profile screen combining TabBar, GridView (for a photo grid tab), and ListView (for an activity feed tab) inside a single Scaffold.
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: MultiTabProfile()));

class MultiTabProfile extends StatelessWidget {
  const MultiTabProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Profile'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.grid_on), text: 'Photos'),
              Tab(icon: Icon(Icons.list), text: 'Activity'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            GridView.builder(
              padding: const EdgeInsets.all(2),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 2,
                mainAxisSpacing: 2,
              ),
              itemCount: 30,
              itemBuilder: (context, index) => Container(color: Colors.blue[100 * (index % 9 + 1)]),
            ),
            ListView.builder(
              itemCount: 20,
              itemBuilder: (context, index) => ListTile(
                leading: const Icon(Icons.notifications_none),
                title: Text('Activity Item $index'),
                subtitle: Text('Time ago: ${index + 1}h'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
