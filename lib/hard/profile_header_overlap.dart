// 8. Create a custom layout using Stack and Positioned to build a profile header where a circular avatar overlaps the bottom edge of a banner image, similar to popular social media app headers.
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: ProfileHeaderOverlap()));

class ProfileHeaderOverlap extends StatelessWidget {
  const ProfileHeaderOverlap({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.bottomCenter,
            children: [
              Container(
                height: 200,
                width: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage('https://picsum.photos/800/400'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const Positioned(
                bottom: -50,
                child: CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.white,
                  child: CircleAvatar(
                    radius: 55,
                    backgroundImage: NetworkImage('https://i.pravatar.cc/150'),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 60),
          const Text(
            'John Doe',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const Text('Software Engineer', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
