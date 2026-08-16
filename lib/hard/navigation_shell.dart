// 5. Create a fully responsive navigation shell: a Drawer for mobile width and a permanent side NavigationRail-style Column for desktop width, switching automatically using LayoutBuilder.
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: ResponsiveNavShell()));

class ResponsiveNavShell extends StatefulWidget {
  const ResponsiveNavShell({super.key});

  @override
  State<ResponsiveNavShell> createState() => _ResponsiveNavShellState();
}

class _ResponsiveNavShellState extends State<ResponsiveNavShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 600;

        return Scaffold(
          appBar: isMobile ? AppBar(title: const Text('Responsive Shell')) : null,
          drawer: isMobile
              ? Drawer(
                  child: ListView(
                    children: [
                      const DrawerHeader(child: Text('Navigation')),
                      ListTile(
                        leading: const Icon(Icons.home),
                        title: const Text('Home'),
                        onTap: () => setState(() => _selectedIndex = 0),
                      ),
                      ListTile(
                        leading: const Icon(Icons.settings),
                        title: const Text('Settings'),
                        onTap: () => setState(() => _selectedIndex = 1),
                      ),
                    ],
                  ),
                )
              : null,
          body: Row(
            children: [
              if (!isMobile)
                NavigationRail(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (index) => setState(() => _selectedIndex = index),
                  labelType: NavigationRailLabelType.all,
                  destinations: const [
                    NavigationRailDestination(icon: Icon(Icons.home), label: Text('Home')),
                    NavigationRailDestination(icon: Icon(Icons.settings), label: Text('Settings')),
                  ],
                ),
              Expanded(
                child: Center(
                  child: Text('Selected Page: $_selectedIndex'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
