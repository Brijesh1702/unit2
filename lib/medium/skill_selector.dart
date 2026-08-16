// 5. Create a tag/skill selector screen using the Wrap widget where tapped Chips toggle a selected state.
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: SkillSelectorApp()));

class SkillSelectorApp extends StatefulWidget {
  const SkillSelectorApp({super.key});

  @override
  State<SkillSelectorApp> createState() => _SkillSelectorAppState();
}

class _SkillSelectorAppState extends State<SkillSelectorApp> {
  final List<String> _skills = ['Flutter', 'Dart', 'Java', 'Kotlin', 'Python', 'React', 'Swift', 'C++'];
  final Set<String> _selectedSkills = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Skill Selector')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Wrap(
          spacing: 8.0,
          runSpacing: 4.0,
          children: _skills.map((skill) {
            final isSelected = _selectedSkills.contains(skill);
            return FilterChip(
              label: Text(skill),
              selected: isSelected,
              onSelected: (bool selected) {
                setState(() {
                  if (selected) {
                    _selectedSkills.add(skill);
                  } else {
                    _selectedSkills.remove(skill);
                  }
                });
              },
            );
          }).toList(),
        ),
      ),
    );
  }
}
