// 4. Build a custom `ProfileCard` widget accepting name, role, image URL and an onTap callback as constructor parameters, and use it three times with different data.
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: ProfileCardDemo()));

class ProfileCard extends StatelessWidget {
  final String name;
  final String role;
  final String imageUrl;
  final VoidCallback onTap;

  const ProfileCard({
    super.key,
    required this.name,
    required this.role,
    required this.imageUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(backgroundImage: NetworkImage(imageUrl)),
        title: Text(name),
        subtitle: Text(role),
        onTap: onTap,
      ),
    );
  }
}

class ProfileCardDemo extends StatelessWidget {
  const ProfileCardDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile Cards')),
      body: Column(
        children: [
          ProfileCard(
            name: 'Alice',
            role: 'Developer',
            imageUrl: 'https://i.pravatar.cc/150?u=alice',
            onTap: () {},
          ),
          ProfileCard(
            name: 'Bob',
            role: 'Designer',
            imageUrl: 'https://i.pravatar.cc/150?u=bob',
            onTap: () {},
          ),
          ProfileCard(
            name: 'Charlie',
            role: 'Manager',
            imageUrl: 'https://i.pravatar.cc/150?u=charlie',
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
