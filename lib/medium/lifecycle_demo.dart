// 1. Build a StatefulWidget lifecycle demo app that prints a message to the console at each lifecycle stage (initState, build, dispose, etc.).
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: LifecycleDemo()));

class LifecycleDemo extends StatefulWidget {
  const LifecycleDemo({super.key});

  @override
  State<LifecycleDemo> createState() {
    debugPrint('createState called');
    return _LifecycleDemoState();
  }
}

class _LifecycleDemoState extends State<LifecycleDemo> {
  @override
  void initState() {
    super.initState();
    debugPrint('initState called');
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    debugPrint('didChangeDependencies called');
  }

  @override
  void didUpdateWidget(covariant LifecycleDemo oldWidget) {
    super.didUpdateWidget(oldWidget);
    debugPrint('didUpdateWidget called');
  }

  @override
  void deactivate() {
    debugPrint('deactivate called');
    super.deactivate();
  }

  @override
  void dispose() {
    debugPrint('dispose called');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('build called');
    return Scaffold(
      appBar: AppBar(title: const Text('Lifecycle Demo')),
      body: const Center(child: Text('Check debug console for lifecycle logs')),
    );
  }
}
