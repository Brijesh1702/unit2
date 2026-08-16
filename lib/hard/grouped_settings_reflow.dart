// 9. Design a settings screen with grouped sections using nested Column and Table widgets, where the layout gracefully reflows into two columns when width exceeds 700 dp.
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: SettingsScreen()));

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Grouped Settings')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          int crossAxisCount = constraints.maxWidth > 700 ? 2 : 1;
          return GridView.count(
            crossAxisCount: crossAxisCount,
            childAspectRatio: 2,
            padding: const EdgeInsets.all(16),
            children: [
              _buildSettingsGroup('Account', [
                {'Label': 'Profile', 'Value': 'Public'},
                {'Label': 'Email', 'Value': 'user@example.com'},
              ]),
              _buildSettingsGroup('Security', [
                {'Label': '2FA', 'Value': 'Enabled'},
                {'Label': 'Password', 'Value': '********'},
              ]),
              _buildSettingsGroup('Notifications', [
                {'Label': 'Push', 'Value': 'On'},
                {'Label': 'Email', 'Value': 'Weekly'},
              ]),
              _buildSettingsGroup('General', [
                {'Label': 'Language', 'Value': 'English'},
                {'Label': 'Region', 'Value': 'USA'},
              ]),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSettingsGroup(String title, List<Map<String, String>> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Table(
          border: TableBorder.all(color: Colors.grey.shade300),
          children: items.map((item) {
            return TableRow(
              children: [
                Padding(padding: const EdgeInsets.all(8.0), child: Text(item['Label']!)),
                Padding(padding: const EdgeInsets.all(8.0), child: Text(item['Value']!)),
              ],
            );
          }).toList(),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
